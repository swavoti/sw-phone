# Call recording plan (website APK only)

## Built: the companion app

**The accessibility (microphone) tier was removed on 14 November 2026.** On the vivo with Android 17 the audio system silenced it during calls (`dumpsys audio`: `silenced:true` for every source, voice recognition included, even with the accessibility service on and the recording service in the foreground). One Recorder now records only both sides, through the shell helper below; the bullets in this section that describe the microphone, the accessibility service and `MediaRecorder` are history.

Instead of a second One Dialer build (the `web` flavor in sections 3 and 6, now dropped), recording lives in a small sideloaded companion, **One Recorder** (`companion/`, `com.syedarhamraza.onedialer.recorder`, plain Kotlin). The Play app stays the only dialer and keeps its Play updates; it carries no mic permission and no accessibility service, only a `<queries>` entry and `RecorderCompanion.kt`.

- The companion holds `RECORD_AUDIO`, an empty `RecorderAccessibilityService` (the Android 10+ in-call mic exception) and `RecordingService` (microphone foreground service, `MediaRecorder` AAC, sources `VOICE_RECOGNITION` → `VOICE_COMMUNICATION` → `MIC`, the working one saved). Its one screen (`SetupActivity`) sets up the mic, the accessibility service (with Android 13+ "Allow restricted settings") and notifications.
- One Dialer drives it through the companion's exported `RecordingsProvider.call()` (`status`, `start`, `stop`, `list`, `delete`, `deleteAll`, `open`, `share`). Every call checks the caller is `com.syedarhamraza.onedialer` signed with a pinned certificate (`TrustedDialer.CERTS`: upload and debug keys; **add the Play app-signing key before a Play build can use it**). Play re-signs One Dialer, so a signature permission can't work.
- Status changes are a `notifyChange` on the provider's `status` URI; `RecorderCompanion` observes it while calls exist and puts it in `CallManager.snapshot()["recording"]`.
- Start: the call screen's ⋮ › Record, or auto-record (Settings › Call recording › Record all calls, `CallPrefs.autoRecord`) when a call turns active. Nothing records until the consent notice there is accepted (`CallPrefs.recordingConsent`). Stops when no call is active or held, or by the companion itself once the audio mode leaves the call (if One Dialer dies).
- Recordings: `filesDir/recordings/<startMillis>_<number>.m4a` inside the companion (the file name is the index). Play and share go through a `PendingIntent` the companion returns with a FileProvider grant, sent by One Dialer while it's in front.
- Audio: the microphone method records with `MediaRecorder` (16 kHz AAC), trying voice recognition, voice communication, then the plain microphone until one starts (Microphone source picks one). v2's `AudioRecord` pipeline with Volume boost and source testing recorded only silence during calls on the vivo, so it was dropped; `AudioPipeline` now only encodes the both-sides helper's PCM.
- Organisation (v2): `recordings/index.json` in the companion holds direction, SIM, star and title per file. One Dialer's Recordings page (Calls ⋮ › Recordings, or Settings › Call recording) shows contact names, day groups, search, filters (All / Starred / Contacts / Unknown) and per-item or selected Share / Save to phone (MediaStore `Recordings/One Dialer`) / Delete, plus Star and Rename.
- Rules (v2): Auto-record Off / All / Unknown numbers / Selected contacts, and a Never record list (`RecordRules.kt`, contact ids in `CallPrefs`). Auto-delete after 30 or 90 days keeps starred recordings.
- Verified on the vivo: recording works (v1); on the earpiece the caller is much quieter than you. Not yet verified: whether Android 14+ ever refuses the companion's microphone service.

## Built: both sides through a shell helper (Android 12+)

The same idea as Shizuku, built into One Recorder (no separate app): the shell user may record `AudioSource.VOICE_CALL`, both sides straight from the call (scrcpy's `voice-call` source and ACR's helper rely on it).

- Setup (One Recorder › Record both sides): Developer options, then pair with Wireless debugging. The pairing code is typed into One Recorder's notification while Settings' pairing dialog stays open; `shell/Adb.kt` (libadb-android, Conscrypt, SPAKE2) finds the pairing port over mDNS and pairs. Its RSA key and certificate stay in `filesDir/adb/`.
- Start: over that connection, `CLASSPATH=<base.apk> setsid app_process /system/bin ...shell.ShellMain <port> <token> <apk> & sleep 1` (adbd kills a plain `shell:` command's process group when it returns, so `nohup ... &` alone never starts). `ShellMain` (uid 2000) listens on the loopback address (`::1` on the vivo) and answers only `<token> ping|pcm|quit` (`BothSidesTest`); `pcm` streams 48 kHz mono 16-bit PCM from `AudioRecord(VOICE_CALL)` until One Recorder hangs up. It exits when One Recorder's APK goes away (uninstall or update). A loopback TCP port with a random token, not a Unix socket: SELinux may block an app connecting to shell's socket.
- The same start runs `pm grant ... WRITE_SECURE_SETTINGS`, so after a reboot or an update (`ShellReceiver`) One Recorder switches Wireless debugging on itself, reconnects with the saved key, starts the helper and switches it back off (left on if the phone ends the helper with it). Away from Wi-Fi it waits for a Wi-Fi network callback.
- Away from Wi-Fi with a computer: `adb tcpip 5555` over USB opens adbd's legacy TCP port, which needs no Wi-Fi. `Adb.connectNow` tries `127.0.0.1:5555` before mDNS (RSA key auth, so Android's Allow debugging dialog instead of pairing), and a start that gets through that way counts as paired (`pairedUsb`: Setup's pairing step then reads **Pair with a computer over USB**, and reports add `(computer, adb tcpip)`). Setup shows **Start from a computer** while the helper isn't running. The port stays open until the next reboot: shell can't change `service.adb.tcp.port` (`adbd_config_prop`), and closing it needs adbd to restart, which ends the helper on phones that keep USB debugging on (the Galaxy S25). Setup warns with **Port 5555 is open** while it is, and the site's trouble tip says to allow debugging only when you started it. Android 17 won't run Wireless debugging offline (`NoWifiStart`), so this is the only offline start there. Verified on the Galaxy S25 (Android 17), started with Wi-Fi on.
- Source fallback (`ShellMain.SOURCES`): a source that gives nothing but exact zeros for the first 3 s is blocked, not a quiet line (recording starts once the call is answered), so the helper switches mid-stream to the next: voice call, then uplink+downlink mixed, then mic+playback (Android 14+), then mic+downlink, which at worst keeps your voice. Playback is the far side as the phone plays it, caught in Android's mixer by a loopback-render audio policy registered through hidden AudioPolicy APIs (shell's MODIFY_AUDIO_ROUTING and CAPTURE_VOICE_COMMUNICATION_OUTPUT, the shell context); privileged capture is capped at 16 kHz, so it's recorded there and stretched to 48 kHz. It reaches calls the modem doesn't carry (Wi-Fi calling on some phones, internet calls), and a call already in an internet call's audio mode (`MODE_IN_COMMUNICATION`) starts there. The policy is unregistered when the recording ends. The AudioPolicy steps follow [scrcpy](https://github.com/Genymobile/scrcpy)'s `AudioPlaybackCapture` (Apache-2.0); aiming them at voice-communication playback, and the fallback sources themselves, follow [ShizuCallRecorder](https://github.com/kitsumed/ShizuCallRecorder) by kitsumed (GPL-3.0). Checked on the vivo (Android 17) with no call: the policy registers, records, and is gone after the recording while the helper keeps running. Once a source gives real audio it's kept, so a call put on hold later doesn't switch. The stream to One Recorder doesn't change. Checked on the Galaxy S25 with no call (all call sources are zeros then): it stepped through to mic+downlink without a gap. Not yet checked on a phone that blocks the call capture during a real call.
- The helper's PCM goes into `AudioPipeline` (AAC, `.m4a`), in a `specialUse` foreground service on Android 14+. Without a running helper One Recorder can't record (`canRecord` false, error `helper`).
- One Dialer reads `canRecord`, `method`, `helperPaired` and `helperRunning` from the status.
- The helper ends whenever Wi-Fi goes: Android switches Wireless debugging off, and adbd stops unless USB debugging is on. So while paired, One Recorder always waits for Wi-Fi (a network callback to `ShellReceiver`) and starts it again; where it can't by itself (no WRITE_SECURE_SETTINGS and Wireless debugging off) it posts a notification at once, which opens Wireless debugging over Setup, and Setup starts the helper when the user comes back with it on. Setup's **Keep recording away from Wi-Fi** leaves USB debugging on so the helper outlives Wi-Fi, at the cost of banking apps that check it: off by default, but on where the grant was refused (ColorOS: Disable system optimization, before Android 17 Disable permission monitoring), where the running helper switches USB debugging itself (`usb`/`nousb`), since nothing could start it again after Wi-Fi goes. A failed start says why in Setup (no Wi-Fi, Wireless debugging off, connection refused), and **Pair again** goes back to the pairing steps, keeping the key, so clearing One Recorder's data is never needed.
- Version: One Recorder ships with each One Dialer release, so `companion/app/build.gradle.kts` takes pubspec.yaml's version: the code as `versionCode`, the name plus the short commit as `versionName` (`1.0.1-beta.1 (5b2133f)`, `-debug` on debug builds). Setup shows it at the bottom, the provider's status has `versionName`, and the GitHub release notes name it. Nothing to bump by hand.
- Verified on the vivo (Android 17): both sides records you and the other person. Not yet verified: Samsung, that the helper survives Wireless debugging going off, the reboot restart, and Wi-Fi calling (some phones lose one side).

## Built: working with Developer options off (ideas from Shizuku Next)

Banking apps refuse to open while Developer options, USB or Wireless debugging is on. These pieces copy what the Shizuku Next fork does, without Shizuku:

- **The helper leaves adbd's cgroup.** `ShellMain.leaveAdbdCgroup()` writes its pid to the root `cgroup.procs` of `/acct`, `/sys/fs/cgroup`, `/dev/cg2_bpf` and `/dev/memcg/apps`, as Shizuku's starter does. When debugging goes off, init stops adbd and kills everything in its cgroup, and `setsid` doesn't change the cgroup.
- **Turn off Developer options (on by default).** This is a Setup row. After every start, `ShellHelper.hideNow` writes `adb_wifi_enabled`, `adb_enabled` and `development_settings_enabled` to 0 with WRITE_SECURE_SETTINGS.
  - If the helper dies with them, `hideNow` puts them back and sets `hideUnsupported`, so that phone keeps them on.
  - Without the grant the helper turns Developer options off itself, and nothing can put them back. If it dies with them, `hideUnsupported` is still set. ColorOS seems to forget Wireless debugging's paired keys along with them (Android 15 OPPO report): that phone needs pairing again once, and Setup's Start goes back to the pairing steps when the key is refused.
  - A restart (reboot, update, Wi-Fi) switches Developer options and Wireless debugging on just long enough to start the helper, then hides them again.
  - A failed start hides them again too.
  - Turning the row off shows Developer options again.
- **Pair automatically (optional).** `PairingAccessibilityService` is a pairing-only accessibility service, not the removed microphone tier.
  - It reads the 6-digit code out of Settings' pairing dialog (`pairingCode`, unit-tested), pairs, and then calls `disableSelf()`. It also switches itself off after 5 minutes, because banking apps flag enabled accessibility services too.
  - It only reads Settings and never taps, so it doesn't depend on the phone's language.
  - On Android 13+, a sideloaded install needs "Allow restricted settings" before the service can be turned on.
  - Once One Recorder holds WRITE_SECURE_SETTINGS, it turns the service on itself.
- **Start without Wi-Fi (experimental, off by default, Android 12–16).** Implemented in `NoWifiStart`, after thedjchi/Shizuku issue 165.
  - After a boot or update away from Wi-Fi, a `specialUse` foreground service writes `adb_wifi_enabled=1` every 20 ms for up to 2 minutes. The framework turns it back off without Wi-Fi, and sometimes a write lands in the gap.
  - Meanwhile a local-only hotspot gives mDNS a network. That hotspot needs `NEARBY_WIFI_DEVICES` (13+) or fine location (12), asked for only when the switch is turned on, and Location must be on.
  - Android 17's adbd won't run its wireless server offline, so the row is hidden there.
- **Setup order:** notifications come first, since pairing's code is typed into a notification.
- **Found on the Galaxy S25 (SM-S931U1, Android 17, running an OPPO Find X9 port ROM):**
  - The helper moves out of adbd's cgroup v1 groups but not cgroup v2. `/sys/fs/cgroup/**/cgroup.procs` are `system:system 0775`, so it stays in `/system/uid_0/pid_<adbd>` and dies whenever adbd stops.
  - Turning off only `development_settings_enabled` keeps adbd and the helper running. adbd keeps running on Wireless debugging alone, so `hideNow` turns off Developer options and USB debugging first, and turns off Wireless debugging only if the helper survives that. Otherwise it sets `keepWirelessDebugging`.
  - That phone's Wireless debugging rejects every paired client with `CERTIFICATE_VERIFY_FAILED`, including Google's `adb` right after a fresh `adb pair`. `/data/misc/adb/adb_keys` is missing. This is a ROM fault: One Recorder can't start its helper there.
- Not yet verified: all of it. Check on the vivo that the helper survives debugging going off, and that `adb_wifi_enabled=1` starts adbd while Developer options are off. Test Start without Wi-Fi on an Android 12–16 phone.

## Built: updates and checks you can trust

- **Software update** (Setup › About), from `Updates.kt`:
  - Every 6 hours when Setup opens, and on a tap, it reads GitHub's `releases/latest` and its `one-dialer-recorder.apk` asset.
  - The helper installs the update with no prompt: `install <bytes>` streams the APK into `pm install -S` as shell. Android only accepts an APK signed with the same key.
  - Without the helper running, it opens the download in the browser.
  - Debug builds don't check, because they can't update to a release-signed APK.
- **Check now** (Setup, once paired) runs `ShellHelper.check`:
  - If the helper is down, it starts it, which proves pairing. A TLS refusal (`Adb.refused`) means the key is no longer trusted, so it goes back to the pair step.
  - It then has the helper open the call audio for half a second.
- **Proof from real calls:** `AudioPipeline` keeps the loudest sample read before the Leveler. Setup's Ready hero shows the last call's result (recorded with sound, silent, or not recorded). A silent or failed last call turns the hero red.
- **Watchdog** (`shell/Watchdog.kt`): a persisted JobScheduler job runs every 6 hours while paired. It calls `ShellHelper.restart`, which starts a stopped helper or posts the "tap to start" notification.
- **Logs and report:** One Recorder writes its log to two rolling 256 KB files in its own storage (`RecLog`, with a crash catcher), and the helper writes its stderr to `/data/local/tmp/one-recorder.log`, which One Recorder copies over Wireless debugging before each start and from the running helper (`log` request) when a report is made. Setup › Logs and report shows the newest lines and sends the report (versions, phone, setup flags, last check and last call, both logs) by email, the share sheet or a GitHub issue (log copied to paste in). Lines carry no numbers or names, and `RecLog.mask` hides any run of 6+ digits. Nothing leaves the phone unless the user sends it.

Goal (original): a second build of One Dialer, downloaded from the website, that records calls. The Google Play build never contains any recording code or permissions.

## 1. What Android allows

- The clean source, `AudioSource.VOICE_CALL` (both sides, straight from the modem), needs `CAPTURE_AUDIO_OUTPUT`. That permission is `signature|privileged`: only system apps get it. Being the default dialer doesn't grant it, and `adb pm grant` can't either.
- What a sideloaded app can do (how Cube ACR and similar apps work on Android 10+):
  - Record with `VOICE_RECOGNITION` / `VOICE_COMMUNICATION` / `MIC`. Since Android 10, a normal app gets **silence** from the mic while a call is active. Exception: an app with an **enabled accessibility service** is allowed to capture during a call.
  - Your voice is always clear. The other person is clear on speaker; on the earpiece it depends on the phone (some OEMs feed the call downlink into these sources, some don't).
- **Root**, when the device has it (Magisk, or any temp-root the user set up — the app neither performs nor cares how): run the recorder as uid 0, which definitely holds `CAPTURE_AUDIO_OUTPUT`, and use `VOICE_CALL`. The app only asks "is there a usable `su` right now?" — run `su -c id` and look for `uid=0` (presence of a `su` binary is not enough; it can be denied or faked). Never cache it: temp root dies on reboot, so re-check right before each recording. Gate the first probe behind an explicit Settings action (it pops the superuser grant dialog), not app launch.
- **Shizuku** (no root; the user installs the Shizuku app and starts it over Wireless debugging) lets our code run as the `shell` user (uid 2000). Two uses:
  - **Sure:** turn our accessibility service on ourselves (`settings put secure enabled_accessibility_services …`), skipping the manual toggle and Android 13+'s "Allow restricted settings" step.
  - **Unverified, the real win:** a Shizuku *user service* (`Shizuku.bindUserService`) runs our recorder class in a process with shell's identity. If the Shell package holds `CAPTURE_AUDIO_OUTPUT` (believed, not checked on Android 15/16), `AudioRecord` with `VOICE_CALL` records both sides cleanly, like a root recorder.
  - Limits: without root Shizuku stops on every reboot until the user starts it again, so recording must detect that and fall back to the accessibility path. Power-user only; web build only.

So the plan is **default dialer + an accessibility service + `MediaRecorder` with a source fallback list**, with Shizuku `VOICE_CALL` as the preferred source if the spike proves it, and a device spike before building any UI.

## 2. Spike first (1–2 days, throwaway branch)

On the vivo and the Galaxy S25, in a debug build:

1. Add a do-nothing `AccessibilityService` (no event types, `canRetrieveWindowContent=false`).
2. When a call goes `active` in `CallManager`, start a `MediaRecorder` (AAC in `.m4a`, 16 kHz mono is enough), stop on `disconnected`.
3. Try each source in order: `VOICE_CALL` (expect a failure), `VOICE_RECOGNITION`, `VOICE_COMMUNICATION`, `MIC`. Note per phone: does it start, is your voice there, is the caller there on earpiece / on speaker.
4. Check starting it with the call screen hidden (Home pressed) on Android 14+: microphone access is "while-in-use", so a microphone foreground service may refuse to start from the background. Find out whether the bound `InCallService` is enough or recording must start while `InCallActivity` is visible.

5. **Root (2a):** if either phone has root available, confirm `su -c id` returns `uid=0` and the same `VOICE_CALL` recorder started as root captures both sides on the earpiece. This is the surest tier and needs no permission bet.
6. **Shizuku (2b):** check `adb shell dumpsys package com.android.shell | grep CAPTURE_AUDIO_OUTPUT` on both phones. Then add the Shizuku API, bind a user service that runs `AudioRecord(VOICE_CALL)` for 10 s during a call and writes to a file our app can read. Note: does it start (no `SecurityException`, non-silent), are both sides clear on earpiece, does vivo/Samsung block it. Also check the `settings put secure enabled_accessibility_services` route turns our service on.

Write the results in this file. If no source records the caller on the earpiece on either phone, decide before going on whether "records on speaker only" is worth shipping.

## 3. Two build flavors

`android/app/build.gradle`: add a `distribution` flavor dimension.

| | `play` | `web` |
|---|---|---|
| applicationId | `com.syedarhamraza.onedialer` | `com.syedarhamraza.onedialer.web` |
| Recording | no | yes |
| Updates | Play in-app update (today's `update_service.dart`) | site JSON + `PackageInstaller` |
| Extra permissions | none | `RECORD_AUDIO`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MICROPHONE`, `REQUEST_INSTALL_PACKAGES` |

- Why a different applicationId: Play re-signs the Play build with Google's app-signing key, the website APK is signed with the upload key, so one can never update over the other. Different ids make that explicit (both can be installed; only one is the default dialer at a time).
- Code and manifest additions live in `android/app/src/web/` (Kotlin + a `AndroidManifest.xml` that merges in the service, the accessibility service and the permissions). `src/main` stays exactly what Play reviews.
- Flutter: `flutter build apk --flavor web --release` / `--flavor play`. `tool/release.ps1` builds both. Debug flavors: `flutter run --flavor web`.
- Firebase: register the `.web` package in the same Firebase project and re-download `google-services.json` (it holds both clients).
- Dart knows what it can do by asking Kotlin: a `getCapabilities` method on `com.syedarhamraza.dialer/telecom` returns `{recording: BuildConfig.FLAVOR == "web"}`. All recording UI hides behind it, so the Play build carries no recording UI either. Keep the method and key names in sync in `CallBridge.kt` and `telecom_bridge.dart`.

## 4. Recording (Kotlin, `src/web`)

- `CallRecorder` (object): listens to `CallManager` (`notifyChanged`). When a call becomes `active` and the auto-record rule matches → start; on `disconnected` (or held, if you want to pause) → stop and save. One recording per call; a conference / swap keeps one file going.
- `RecordingService`: foreground service, `foregroundServiceType="microphone"`, shows "Recording" in the ongoing call notification (reuse `CallNotifications`' channel rather than adding a second notification).
- `RecorderAccessibilityService`: empty; its only job is the Android 10+ capture exception. Settings shows whether it's on and opens `Settings.ACTION_ACCESSIBILITY_SETTINGS` (the user must turn it on; Android 13+ also needs "Allow restricted settings" for sideloaded apps, so the setup screen must explain that step).
- Pick a **capability, not a tool**, at the moment a recording starts, highest tier first:

  ```
  usable root      → VOICE_CALL in a root process      (surest; permission guaranteed)
  Shizuku ready    → VOICE_CALL in the shell user svc  (if spike proves shell holds the perm)
  accessibility on → MediaRecorder from the mic         (your side + caller on speaker)
  none             → recording disabled, setup prompt   (app is still a normal dialer)
  ```

  Write the `VOICE_CALL` recorder class **once**; root and Shizuku launch the same class in different privileged processes (uid 0 vs shell uid 2000). Don't fork it.
- `ShizukuRecorder` (if the spike works): the user service that records `VOICE_CALL`; used when there's no root but Shizuku is running and granted, else the `MediaRecorder` path. Settings shows Shizuku status (not installed / not running / not granted / ready). Adds the Shizuku API dependency to the `web` flavor only.
- Settings shows one "Recording quality" row that resolves to the active tier (Full (root) / Full (Shizuku) / Your side + speaker / Not set up), with a Fix button routing to the next tier down's setup. Same pattern as the call-health check. `none` is a real state (button hidden/disabled), never a crash.
- Source fallback list from the spike, the working source saved per device in prefs so later calls start right away.
- Files: app storage, `filesDir/recordings/<timestamp>_<number>.m4a`. Not shared storage (no extra permission, deleted with the app). Export through a share intent.
- Index: a small JSON or `SharedPreferences` list (`{file, number, startMillis, durationMs, simId}`). Match a call-log row by number + start time within a few seconds; don't write into the call log.
- In-call screen control: a Record / Stop button in the call controls (call engine reads `snapshot().audio.recording` added to `CallManager.snapshot()` — keep that key in sync with `call_info.dart`).

## 5. Flutter UI (shown only when `recording` is true)

- Settings › Call recording: Off / All calls / Unknown numbers / Selected contacts, accessibility status with a Fix button (same pattern as the call health check), storage used, Delete all.
- Call details page: the call's recording row with play / share / delete. Playback: start with the system player via a `FileProvider` content URI (no new dependency). Add an in-app player later only if wanted.
- In-call: the Record toggle above, with the recording time.

## 6. Website updates for the web build

- `tool/release.ps1` writes `one-dialer/web.json` (`versionCode`, `versionName`, `apkUrl`, `sha256`) to `site/public/` next to `changelog.json`, and copies the APK there (or uploads it to a GitHub release and links that, to keep the site repo small).
- `update_service.dart` gets a second implementation for the web flavor: fetch `web.json`, compare `versionCode`, download the APK, verify its SHA-256, hand it to Android's installer (`PackageInstaller` session, or `ACTION_VIEW` with a content URI). Android checks the signature matches the installed app.
- Never put the signing password anywhere but `android/key.properties`.

## 7. Legal and privacy

- Recording laws differ by country (some need everyone's consent). First enable shows a one-time notice that the user is responsible for consent; optional "Announce recording" beep is a later item.
- `docs/privacy-policy.md`: add a section for the web build (recordings stay on the phone, never uploaded, deleted with the app). Crashlytics must never log file names or numbers from recordings.
- The website download page states it's the same app plus recording, and that it can't be updated from Play.

## 8. Order of work

1. Spike (section 2, including Shizuku 2b) → decide go / speaker-only / no-go, and whether Shizuku `VOICE_CALL` is the preferred source.
2. Flavors + `getCapabilities` (Play build unchanged; check `flutter build apk --flavor play` merged manifest has no new permissions).
3. Recorder + service + accessibility service, manual Record button in the call screen.
4. Settings page and auto-record rules.
5. Recordings on the call details page.
6. Web update channel and `release.ps1`.
7. Privacy policy, website page.
8. Optional: root/privileged `VOICE_CALL` path.

## Tests

- Kotlin JVM test for the auto-record rule (number, contact, unknown) like `BlockRules`.
- Dart test that recording UI is hidden when `recording` is false.
- Release check: `aapt dump permissions` on the Play APK shows no `RECORD_AUDIO` / accessibility service / Shizuku provider.

# Lag diagnostics

Beta 5 adds bounded technical diagnostics to answer: which screen/engine stalled, whether completed frames were slow in Dart or raster work, and which operation preceded it. It does not fix or establish the cause of the beta 4 vivo report.

## Signals and limits

- `SevereFrameDelay`: a completed frame with build or raster duration >=700 ms. The last 600 frames provide count, p50/p95/p99/max; normal idle time creates no frames and is not a stall.
- `NativeMainStall`: Android's main-thread heartbeat is >=3 seconds old. A dedicated worker captures up to 64 stack frames.
- `DartStall`: the engine heartbeat is >=3 seconds old while the main heartbeat is healthy. No Dart stack is claimed. Engines that share Android's main thread may instead produce `NativeMainStall`.
- `RenderStall`: Dart is running but a requested frame has not been drawn for >=3 seconds (`hasScheduledFrame` with no new `FrameTiming`): a stuck raster thread or missing vsync, which the other signals miss. Reports include the SoC (`soc`), since the beta 4 vivo freeze was on a MediaTek/Mali phone. Native refuses it while the screen is off (`PowerManager.isInteractive` and the default display's `STATE_ON`): no vsync comes then, and on 1.0.0 most RenderStalls were ColorOS phones whose activity stayed resumed with the screen off, with healthy frame times. Every report carries `interactive`.
- `InputStall` (beta 6): Android delivered finger-downs to the activity (`dispatchTouchEvent`) for >=3 seconds that Dart's pointer router never counted, while Dart's heartbeat is healthy: touches lost between Android and Flutter (window focus, an OEM overlay). Only counts cross the channel, never positions.
- `UserReportedLag`: Help & feedback's report action. The ID can be copied and sent with feedback.

Each category is recorded from its own function (`LagDiagnostics.incidentTrace`), so Crashlytics files it as its own issue; the functions' bodies differ on purpose, since release AOT folded identical ones and 1.0.0 filed every category under `_severeFrameDelay`. `context.effectsSaved` says whether the effects level was picked by the user or is the chip's default. `history` also has `call_log_query` and `contacts_query`: the provider's own time for each read, next to `call_log_load`/`contacts_load`'s whole round trip; `NativeMainStall`'s Java stack stays in the event's JSON. The main engine's reports also carry `startup`: the last launch of the main screen (`kind` `cold`, `warm` or `warm_engine_kept`), each step in ms after the process started (after the activity for warm starts): `activity_create`, `engine_start`/`engine_ready`, Dart's `main_start`/`main_ready`, `first_frame_built`/`first_frame_rastered`, `first_frame_shown` (on screen), and on Android 12+ `splash_exit` (Android asked to drop the launch screen) and `splash_removed`. Report lag right after opening the app shows where a slow launch went. Each tap in `history` (keypad, backspace, tab switches) carries `frames`, `buildMaxMs` and `rasterMaxMs` for the frames drawn in the second after it. While a page is open over the tabs, `context.shellFrames` keeps the tabs' frame summary from when that page opened, since walking to Report lag otherwise pushes them out of the 600-frame window.

Automatic checks require a resumed activity, five seconds of startup/resume grace, and no attached native debugger. The watcher stops when no monitored activity is resumed. Reports are suspected stalls, not Android-confirmed ANRs. A process killed before detection or persistence, a raster stall while Dart is also blocked, or a diagnostics worker blocked on disk can leave gaps. Native ANR reporting remains enabled through Crashlytics.

Automatic limits are process-wide, per category: once per ten minutes, at most three per process session. Manual reports have a separate one-minute cooldown. Engine registration and context are separate for `main` and `in_call`; reports retain the originating engine even when replayed by the other engine.

The native worker stores at most 20 incidents / 256 KB of encoded queue data in `noBackupFilesDir/lag-diagnostics/queue`. Records expire after 24 hours and are pruned on reads, startup, and foreground maintenance. Read leases last 60 seconds; acknowledgements happen only after Crashlytics accepts the event locally. Restart after an interrupted acknowledgement may replay an event: use its report ID to identify duplicates. Firebase handles later network upload and its own retention. There is no server-delivery guarantee in the UI.

## Privacy and operation

Only allowlisted screen/action names, timing numbers, effects settings, random report/session IDs, device/app versions and technical stacks are collected. No raw channel arguments, digits, phone numbers, contact IDs/names, messages, or call history. Native sanitization rejects unknown fields and invalid numeric values. Breadcrumbs are bounded to 40 entries per engine. Each report's complete immutable JSON is in Crashlytics Logs; engine-prefixed Keys aid filtering. Reporting failures are contained and do not fail call operations.

Debug builds are off unless `TELEMETRY_IN_DEBUG=true`. Without Firebase initialization, diagnostics do not start and the report action explains unavailability. Offline Firebase SDK acceptance still permits queueing for later delivery. Ordinary production crashes retain their existing classification.

## Verification

Unit checks: `flutter analyze`, `flutter test`, and `android/gradlew.bat :app:testDebugUnitTest`.

Development-only device test (sends synthetic non-fatal reports to Firebase): run `flutter drive --debug -d <serial> --driver=test_driver/lag_diagnostics_driver.dart --target=integration_test/lag_diagnostics_test.dart --dart-define=LAG_DIAGNOSTICS_TEST_HOOKS=true --dart-define=TELEMETRY_IN_DEBUG=true`. Gate the entire command on every SIM being idle, just like any install. It briefly blocks Android and Dart execution; never run during a call. The test uses a dedicated screen and no contacts/call-log content. It writes IDs to `build/lag-diagnostics-results.json`. Restore a normal debug APK afterward, again only when idle.

The `simulate` hooks cannot run in release; native blocking additionally requires a debuggable APK. The synthetic frame hook tests threshold/report delivery; it is not a GPU stress benchmark.

Verify Firebase ingestion separately: in Crashlytics select non-fatal issues and find the generated IDs in Keys/Logs. SDK acceptance alone is not proof of dashboard ingestion. The existing `integration_test/perf_test.dart` measures app scenarios; use profile mode for overhead comparisons, not debug timings. A small diagnostics-only profile benchmark is in `integration_test/lag_overhead_test.dart`.

Release checklist: publish the privacy policy update with beta 5, reconcile Data safety diagnostics declarations, preserve Dart symbols, and inspect both non-fatal issues and Android vitals ANRs. Do not publish test builds.

// The site's English text: the reference every other language in this folder follows, key for key.
// In the recorder guide, **bold** and `code` mark up words (components/Rich.tsx); {name} is filled in.

export type Block = { p: string } | { ul: string[] } | { ol: string[] } | { prompt: string };

export const en = {
  meta: {
    title: "One Dialer · Phone & call blocker for Android",
    description: "Fast T9 dialer with call blocking, dual SIM and a frosted glass design.",
    released: "Free on Google Play.",
    beta: "Now in closed beta on Google Play.",
    recorderTitle: "One Recorder · One Dialer",
    recorderDescription: "Record your calls in One Dialer with One Recorder, a small companion app you install from this website. How to set it up, and what to expect.",
    safetyTitle: "Is One Dialer safe? · One Dialer",
    safetyDescription: "What One Dialer can and can't do on your phone, what it sends, and how to check it all yourself.",
  },
  nav: {
    label: "Site",
    whatsNew: "What's new",
    recorder: "Recorder",
    privacy: "Privacy",
    getApp: "Get the app",
    joinBeta: "Join the beta",
    beta: "Beta",
    // The header's menu button on phones, for screen readers.
    menu: "Menu",
    closeMenu: "Close menu",
  },
  stage: {
    // The three words of the first screen's headline; the last one is green.
    headline: ["Calls,", "in", "glass."],
    intro: "A fast, private phone app for Android. Smart T9, call blocking and dual SIM, on true black.",
    small: "Free · No ads · Android 10 and newer",
    screens: "Screens",
    alt: "{title} screen in One Dialer",
  },
  // The slab turns through these in order; each title is also the giant word behind it, so keep them short.
  screens: [
    { title: "Keypad", body: "Frosted keys over your calls, with a Call key for each SIM." },
    { title: "Calls", body: "Missed calls in red, repeat calls grouped, blocked ones marked. The keypad is one tap away." },
    { title: "Contacts", body: "Favourites first, then an A–Z index under your thumb." },
    { title: "Incoming", body: "Full screen, tinted by the caller, right on the lock screen." },
    { title: "In call", body: "Big glass controls for mute, hold, speaker and the dial pad." },
  ],
  does: {
    h: "What it does.",
    h2: "And what it doesn't.",
    items: [
      { title: "Blocks before it rings", text: "Private numbers, unknown callers, or anyone not in your contacts. Plus your phone's own block list." },
      { title: "Dual SIM, done right", text: "A SIM for every contact, a default SIM, or ask every time. The call key shows which SIM you're on." },
      { title: "A real phone app", text: "Every call goes through Android's own Telecom framework, so calls behave exactly like the system dialer's." },
      { title: "Stays on your phone", text: "No account, no ads. Your calls and contacts never leave the device." },
      { title: "Open source", text: "GPL-3.0. Read the code, report a bug or add your language." },
    ],
    github: "One Dialer on GitHub",
  },
  smooth: {
    h: "Smooth on",
    h2: "every phone.",
    text: "On first launch One Dialer reads your phone's chip and picks a level of visual effects, and you can change it in Settings. Try the three levels here: this page's glass follows, the keypad and the slab at the top included.",
  },
  levels: {
    label: "Visual effects",
    full: { label: "Full", text: "Frosted call glass with its edge glow. Flagship chips start here." },
    reduced: { label: "Reduced", text: "One flat translucent fill over a single shared blur. Midrange chips start here." },
    off: { label: "Off", text: "Solid fills and no blur at all. Budget chips and low-memory phones start here." },
  },
  keypad: {
    hint: "Try 3662 on the keys",
    none: "No one by that name or number.",
    delete: "Delete",
  },
  whatsNew: {
    h: "What's new.",
    beta: "Beta {n}",
    version: "Version {v}",
    // Shown under the notes in other languages: release notes are written in English only.
    note: "",
  },
  get: {
    h: "Get One Dialer.",
    h2: "Free on Google Play.",
    text: "Install it like any other app, then set One Dialer as your default phone app when it asks. Android 10 and newer.",
  },
  join: {
    h: "Join the beta.",
    h2: "Two steps.",
    text: "One Dialer is in closed testing on Google Play. Join the testers group, then install it from Play like any other app.",
    step: "Step {n}: ",
    group: {
      title: "Join the Google Group",
      text: "Open the group and tap Join group. That puts your Google account on the testers list.",
      note: "Use the same Google account that's signed in on your phone's Play Store.",
      cta: "Join the group",
    },
    tester: {
      title: "Become a tester on Google Play",
      text: "Open the testing page, tap Become a tester, then Download it on Google Play and install.",
      note: "After joining the group it can take a few minutes for this page to let you in.",
      cta: "Become a tester",
    },
  },
  apk: {
    title: "Got One Dialer as an APK file?",
    text: "Copies shared as files, or pulled out of a phone by another app, aren't official. They don't get updates and may have been changed.",
    released: "Uninstall it and install it from Google Play instead.",
    beta: "Uninstall it and join here instead.",
  },
  faq: {
    h: "Questions,",
    h2: "answered.",
    // `beta` questions only make sense during the closed test; they go when RELEASED. `aBeta` replaces `a` before then.
    items: [
      {
        beta: true,
        q: "Why a closed beta?",
        a: "Google Play asks new apps to be tested by a group of people before they go public. Joining helps One Dialer get there, and you get every update first.",
      },
      {
        beta: true,
        q: "The Play link says the app isn't available.",
        a: "Make sure you joined the Google Group with the same Google account that's signed in on your phone's Play Store. After joining, it can take a few minutes for the testing link to work.",
      },
      { q: "Which phones does it work on?", a: "Android 10 or newer. To make and receive calls, set One Dialer as your default phone app when it asks." },
      { q: "Is it free? Are there ads?", a: "It's free and has no ads." },
      {
        q: "Do my calls and contacts leave my phone?",
        a: "No. Your call history and contacts stay on your phone. The privacy policy lists exactly what is sent, such as crash reports.",
      },
      {
        q: "Is One Dialer safe?",
        a: "Yes. Its code is public, the Google Play version is built from that code on GitHub's servers, and your calls and contacts never leave your phone. [Check it yourself](/safety/).",
      },
      {
        q: "I got One Dialer as an APK file.",
        a: "That copy isn't official: it won't get updates and may have been changed. Uninstall it, then install One Dialer from Google Play.",
        aBeta: "That copy isn't official: it won't get updates and may have been changed. Uninstall it, then join the beta here to get it from Google Play.",
      },
      { beta: true, q: "How do I leave the beta?", a: "Open the Google Play testing link and choose Leave the program, then uninstall the app if you like." },
    ] as { q: string; a: string; aBeta?: string; beta?: boolean }[],
  },
  play: "Get it on Google Play",
  footer: {
    bug: "Found a bug?",
    idea: "Have an idea?",
    feature: "Request a feature",
    report: "Report a bug",
    label: "Footer",
    recorder: "One Recorder",
    privacy: "Privacy policy",
    safety: "Is it safe?",
    contact: "Contact",
    language: "Language",
  },
  recorder: {
    back: "Back to One Dialer",
    title: "One Recorder",
    h1: "One",
    h1b: "Recorder.",
    lead: "Call recording for One Dialer. It's a separate app, so One Dialer from Google Play never records anything itself.",
    download: "Download APK",
    downloadNote: "Latest version, from GitHub Releases · Android 12 or later",
    prosTitle: "What you get",
    pros: [
      "Both sides of the call at full volume, on Android 12 and later: you and the other person, on the earpiece, speaker, Bluetooth or headphones. No root, no computer, no separate Shizuku app.",
      "Developer options turn themselves off once it's running, so banking and payment apps open.",
      "After a reboot it starts again by itself once you're on Wi-Fi.",
      "No microphone permission. One Recorder records the call itself, only during a call you record. Its one accessibility service is optional: it only reads the pairing code, then turns itself off.",
      "Recordings stay on your phone. Nothing is uploaded, there's no account and no ads.",
      "Record when you choose, or automatically: every call, unknown numbers, or only the contacts you pick.",
      "Your recordings live in One Dialer, with contact names, search, stars, sharing and auto-delete.",
      "Open source, like One Dialer. Anyone can check what it does.",
    ],
    consTitle: "What to expect",
    cons: [
      "Both sides needs Developer options and Wireless debugging turned on once, and Wi-Fi whenever the helper starts. If it can't start again after a reboot (no Wi-Fi), you tap Start in One Recorder.",
      "Some phones stop the helper when USB or Wireless debugging goes off. There, One Recorder leaves that one on, and a banking app that checks for it may still refuse to open.",
      "On some phones, calls over Wi-Fi calling record only one side. That's the phone's audio driver, not One Recorder.",
      "It needs Android 12 or later. Android 10 and 11 can't start the helper over Wireless debugging, and there's no other way to record there.",
      "It doesn't update itself. Google Play doesn't know about it, so you come back here for new versions.",
      "It works only with One Dialer from Google Play, version 1.0.0-beta.9 or later, not with a copy installed from a file.",
      "The other person isn't told you're recording. That's on you, and in some places it's against the law without their consent.",
    ],
    setup: "Set it up,",
    setupB: "step by step.",
    toc: "On this page",
    intro: "About five minutes, once. After that you record from One Dialer's call screen and never open One Recorder again.",
    sections: [
      {
        id: "before",
        title: "Before you start",
        blocks: [
          {
            ul: [
              "An Android phone on Android 12 or later, and Wi-Fi for the first setup and whenever the helper starts.",
              "**One Dialer from Google Play**, version 1.0.0-beta.9 or later, set as your default phone app. One Recorder checks that it's talking to the official app and ignores any other.",
              "A few megabytes free for the app, and room for recordings: roughly half a megabyte per minute of call.",
            ],
          },
        ],
      },
      {
        id: "install",
        title: "Install the app",
        blocks: [
          {
            ol: [
              "On your phone, tap **Download APK** at the top of this page. The file is called `one-dialer-recorder.apk`.",
              "Open it from the download notification, or from your Files app's Downloads.",
              "If Android says your browser isn't allowed to install apps, tap **Settings**, turn on **Allow from this source**, then go back.",
              "Tap **Install**. Google Play Protect may offer to scan the app, since it didn't come from Play. Let it; it's the same app that's published on GitHub.",
            ],
          },
        ],
      },
      {
        id: "both",
        title: "Record both sides",
        blocks: [
          { p: "Open One Recorder: **Record both sides** is at the top, and each row turns to Ready as you go." },
          {
            ol: [
              "**Notifications.** Allow them first: the pairing code goes in One Recorder's notification, and you see when a call is being recorded.",
              "**Developer options.** If they're off, open **Settings › About phone** (on some phones, About phone › Software information) and tap **Build number** seven times.",
              "**Pair with Wireless debugging.** Tap the row. One Recorder opens Developer options and posts a notification. Turn on **Wireless debugging**, open it, and tap **Pair device with pairing code**.",
              "Keep that code on screen, pull down the notification from One Recorder, tap **Enter code** and type the six digits. One Recorder pairs and starts its helper. You only pair once.",
              "Or skip typing: tap **Pair automatically** first and turn on One Recorder in **Accessibility**. It reads the code from the pairing dialog itself, then turns itself off. If Android 13 or later greys it out, open One Recorder's **App info › ⋮ › Allow restricted settings** first.",
              "**Helper: Ready.** If it says Not running, make sure you're on Wi-Fi and tap **Start**. **Start after a reboot** turns on by itself the first time the helper starts.",
            ],
          },
          {
            p: "**Turn off Developer options** is on by default. Once the helper runs, One Recorder turns off Developer options, USB debugging and Wireless debugging, one at a time, so banking apps open, and turns them on for a moment whenever it needs to start the helper again. If your phone stops the helper when one of them goes off, One Recorder turns that one back on and leaves it on, and the row says which.",
          },
          {
            p: "**Start without Wi-Fi** (experimental, Android 12 to 16, off by default) tries to start the helper after a reboot away from Wi-Fi, for up to two minutes, through a hotspot only your phone uses. It needs Location on, and asks for Nearby devices (Android 13 and later) or Location (Android 12) when you turn it on. It may not work on every phone.",
          },
        ],
      },
      {
        id: "setup",
        title: "Battery",
        blocks: [
          { p: "**Battery: Unrestricted.** Optional, but recommended. It stops the phone from closing the recorder while it waits for a call." },
        ],
      },
      {
        id: "record",
        title: "Record a call",
        blocks: [
          {
            ul: [
              "During a call, tap **⋮ › Record** on One Dialer's call screen. Tap it again to stop. Recording also stops by itself when the call ends.",
              "The first time, One Dialer shows a short notice about consent. Recording starts once you accept it.",
              "To record automatically, open One Dialer's **Settings › Call recording**. Auto-record can be off, every call, unknown numbers only, or only the contacts you pick, and a **Never record** list keeps chosen contacts out.",
            ],
          },
        ],
      },
      {
        id: "recordings",
        title: "Your recordings",
        blocks: [
          {
            p: "Find them in One Dialer under **Calls › ⋮ › Recordings**, or **Settings › Call recording**. They're grouped by day, with the contact's name, and you can search, filter (All, Starred, Contacts, Unknown), play, star, rename, share or delete them.",
          },
          {
            p: "The files live inside One Recorder. **Save to phone** copies one to your phone's `Recordings/One Dialer` folder, where your other apps can see it. **Auto-delete** can clear recordings after 30 or 90 days, always keeping starred ones.",
          },
        ],
      },
      {
        id: "how",
        title: "How it works",
        blocks: [
          {
            p: "The cleanest way to record a call is straight from the phone line, with both voices at full volume. Android keeps that for apps built into the phone, and for the **shell**: the account Android's own debugging tools run commands as. Wireless debugging lets an app on the phone start a program as that account, the way Shizuku does.",
          },
          {
            p: "That's what **Record both sides** does. Once paired, One Recorder starts a small helper from its own app as the shell. The helper does one thing: while One Recorder asks, it records the call and hands the sound back over a private connection inside the phone that only One Recorder holds the key to. It stops when One Recorder is updated or removed.",
          },
          { p: "One Dialer tells One Recorder when to start and stop. One Recorder records the audio, keeps the files, and answers only the Play-signed One Dialer." },
        ],
      },
      {
        id: "nomic",
        title: "Why there's no microphone method",
        blocks: [
          {
            p: "Earlier versions could also record with the microphone, using an accessibility service. Since Android 10, an app using the microphone during a call gets silence, and Android makes an exception only for some accessibility apps, in narrow cases. Phone makers close even those: on the phone we tested, a vivo on Android 17, recordings made that way were silent, with Android muting the microphone for the whole call.",
          },
          {
            p: "A method that silently records nothing is worse than none, so it's gone, along with the microphone permission, that accessibility service, and the Volume boost and Microphone source settings that only it used. Recording both sides through Wireless debugging is the only way now, and it records both voices at full volume.",
          },
        ],
      },
      {
        id: "privacy",
        title: "Privacy",
        blocks: [
          {
            p: "One Recorder records only while a call you chose to record is going on. The audio is saved only inside One Recorder on your phone. It's never uploaded, there's no account, and nothing about you or your calls leaves the phone unless you share a recording yourself. Recordings are deleted when you delete them or uninstall One Recorder.",
          },
          {
            p: "Its pairing with Wireless debugging is a key kept in One Recorder's private storage on your phone; it can't be backed up or read by other apps. The helper only records calls for One Recorder and can't run anything else, apart from turning Developer options and debugging off and on. One Recorder has no microphone permission. Its optional pairing accessibility service reads only the Settings app, never taps anything, and turns itself off once paired or after five minutes. Nearby devices or Location is asked for only if you turn on Start without Wi-Fi, to open the local hotspot. Recording laws differ by country, and you're responsible for getting the other person's consent where it's required.",
          },
          {
            p: "**Legal notice.** One Recorder is provided as is, without any warranty. It can record both sides of a call, and call recording laws differ by country and region: some places need everyone on the call to agree, and some don't allow recording at all. You alone are responsible for knowing and following the laws where you and the other person are, for telling them and getting their consent where it's required, and for how you use your recordings. Syed Arham Raza, who makes One Recorder and One Dialer, isn't responsible for how you use it or for any recording you make with it.",
          },
        ],
      },
      {
        id: "legal",
        title: "Legal notice",
        blocks: [
          {
            p: "One Recorder is provided as is, without any warranty. It can record both sides of a call, and call recording laws differ by country and region: some places need everyone on the call to agree, and some don't allow recording at all. You alone are responsible for knowing and following the laws where you and the other person are, for telling them and getting their consent where it's required, and for how you use your recordings. Syed Arham Raza, who makes One Recorder and One Dialer, isn't responsible for how you use it or for any recording you make with it.",
          },
        ],
      },
      {
        id: "trouble",
        title: "If it doesn't work",
        blocks: [
          {
            ul: [
              "**“Both sides is paused” in One Dialer, or Helper: Not running:** the phone restarted away from Wi-Fi. Connect to Wi-Fi and tap **Start** in One Recorder. Until it's running, calls can't be recorded. No Wi-Fi nearby? Turn on USB debugging, connect a computer by USB, run `adb tcpip 5555` on it, then tap **Start from a computer** in One Recorder and allow debugging. That lasts until the phone restarts. Meanwhile other devices on the same Wi-Fi can ask to connect, so only allow debugging when you started it yourself.",
              "**A banking app still won't open:** look at **Turn off Developer options** in One Recorder. If it says your phone needs USB or Wireless debugging to stay on, that app is checking for it, and there's no way around it on that phone.",
              "**The pairing code isn't accepted:** keep the pairing dialog open while you type the code, on the same Wi-Fi network. If it still fails, close the dialog, open it again for a new code and try once more.",
              "**The recording has only one voice, or nothing:** some phones lose one side over Wi-Fi calling, and a few don't allow recording the line at all. Try the same call over the mobile network.",
              "**“Calls aren't being recorded” in One Dialer:** auto-record is on but One Recorder isn't ready. Open it and fix any row that isn't Ready, usually the helper.",
              "**“The recorder works only with One Dialer from Google Play”:** One Dialer was installed from a file, or it's older than 1.0.0-beta.9. Install it from Google Play, or update both apps.",
              "**No Record option on the call screen:** One Recorder isn't installed. One Dialer hides everything about recording until it is.",
            ],
          },
        ],
      },
      {
        id: "update",
        title: "Update or remove it",
        blocks: [
          {
            ul: [
              "**To update,** download the APK from this page again and install it over the old one. Your recordings and settings stay.",
              "**To remove it,** uninstall One Recorder like any app. That deletes every recording inside it, so save the ones you want to your phone first. One Dialer keeps working and hides its recording options again.",
              "Recording laws differ by country. Some need everyone on the call to agree. You're responsible for telling the other person and getting their consent where it's required.",
            ],
          },
        ],
      },
    ] as { id: string; title: string; blocks: Block[] }[],
  },
  // The safety page. {repo}, {play} and {email} are filled in; [text](url) is a link, and one starting with / stays on this site.
  safety: {
    back: "Back to One Dialer",
    title: "Is it safe?",
    h1: "Is it",
    h1b: "safe?",
    lead: "Yes, and you don't have to take anyone's word for it. One Dialer's code, how it's built and what it sends are all open for anyone to check.",
    code: "Read the code",
    canTitle: "What it can do",
    can: [
      "Make, answer and end calls through Android's own Telecom framework, like the phone app your phone came with.",
      "Read and edit your call history and contacts, to show Recents, names and photos. They stay on your phone.",
      "Show call notifications, and the incoming call screen over the lock screen.",
      "Use the camera only during a carrier video call, and only after asking you.",
      "Change Do Not Disturb only if you turn on VIP calls and allow it.",
      "Connect to the internet for crash reports, usage statistics and release notes, listed below.",
    ],
    cantTitle: "What it can't do",
    cant: [
      "Use your microphone. It doesn't have that permission: Android and your carrier carry the call's sound, not One Dialer.",
      "Read your messages or see your location. It doesn't have those permissions either.",
      "Upload your calls, call history or contacts. There's no account and no One Dialer server to send them to.",
      "Show you ads or track you for them. It has no ads and doesn't use your advertising ID.",
    ],
    toc: "On this page",
    copy: "Copy prompt",
    copied: "Copied",
    sections: [
      {
        id: "open-source",
        title: "Every line is public",
        blocks: [
          { p: "One Dialer is open source under the GPL-3.0 licence. All of its code is [on GitHub]({repo}), where anyone can read it, search it for anything suspicious, or build the app themselves." },
          { p: "Every change to it is a public pull request, so nothing can be slipped in quietly." },
        ],
      },
      {
        id: "built-in-public",
        title: "Built in public",
        blocks: [
          { p: "The version on Google Play isn't built on the developer's computer. GitHub's own servers build it from the public code with the [Release workflow]({repo}/actions/workflows/release.yml), and its log is public." },
          { p: "Before each upload to Google Play, that version's code is [tagged on GitHub]({repo}/tags), so every version on Play can be matched to its source." },
        ],
      },
      {
        id: "what-leaves",
        title: "What leaves your phone",
        blocks: [
          { p: "**Your calls, call history and contacts never do.** Only these go over the internet:" },
          {
            ul: [
              "**Crash reports** to Google's Firebase Crashlytics: the app version, phone model, Android version and where in the code the crash happened.",
              "**Usage statistics** to Google's Firebase Analytics: installs, how often and how long the app is used, the app version, phone model, Android version, language and country.",
              "**Slowdown reports**, also to Firebase, when the app freezes or lags badly: screen names and timings.",
              "**Release notes**, downloaded from this website when Google Play has an update. Nothing about you is sent.",
            ],
          },
          { p: "None of them include phone numbers, contact names, call history or messages. They go to Google, not to a server of the developer's, and they're how bugs get found and fixed. The [privacy policy](/privacy/) lists all of it." },
        ],
      },
      {
        id: "check",
        title: "Check it yourself",
        blocks: [
          {
            ol: [
              "**Look at its permissions.** On your phone, open Settings › Apps › One Dialer › Permissions. Everything it can use is listed there, and you can turn things off.",
              "**Read the Data safety section** on [One Dialer's Google Play page]({play}). Google requires it to match what the app does.",
              "**Watch its traffic.** A network monitor such as the open-source [PCAPdroid](https://github.com/emanuele-f/PCAPdroid) shows every connection an app makes. One Dialer's go only to Google's Firebase and this website.",
              "**Read the code**, or ask someone you trust to. The [list of permissions]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) says why each one is there.",
            ],
          },
        ],
      },
      {
        id: "ask-ai",
        title: "Check it with AI",
        blocks: [
          { p: "You don't have to read code yourself to have it checked. An AI assistant such as ChatGPT, Gemini or Claude can read One Dialer's code and answer your questions about it, in your own language." },
          {
            ol: [
              "**Give it the code.** Paste the link to [One Dialer on GitHub]({repo}). If your assistant can't open links, download the code there (Code › Download ZIP) and upload it, or paste the [list of permissions]({repo}/blob/main/android/app/src/main/AndroidManifest.xml): it's short, and it's everything the app is allowed to do.",
              "**Paste the prompt below**, or ask in your own words.",
              "**Check its answers.** The prompt asks it to name the file and line for each one: look there yourself.",
            ],
          },
          { prompt: "I want to know if the Android app One Dialer is safe to use. Its source code is public: {repo}\n\nThe app's own code is in lib/ (the Flutter interface) and android/ (the Kotlin layer that talks to Android's phone system). The permissions it asks for are listed in android/app/src/main/AndroidManifest.xml.\n\nPlease read the code and tell me:\n1. Every permission the app has, and what the code actually uses it for.\n2. Every server the app connects to, and exactly what data it sends there.\n3. Whether my contacts, call history, phone numbers, messages, location or call audio are ever sent off the phone, or saved where other apps could read them.\n4. Which third-party libraries or services receive any data, and what they receive.\n5. Anything hidden or obfuscated, code downloaded and run later, or behaviour that doesn't match what the app says it does.\n\nFor every answer, name the file and line you found it in. Then give me a short verdict in plain words, and list anything you couldn't check. If you can't open the code, say so instead of guessing." },
          { p: "Then ask anything else you want to know, for example:" },
          {
            ul: [
              "Does this app send my contacts, call history or phone numbers anywhere?",
              "Which servers does this app connect to, and what does it send them?",
              "Does this app show ads or track me?",
              "Is there anything in this code that looks hidden or suspicious?",
            ],
          },
          { p: "AI can get things wrong, and it only knows the code it's given. That's why it helps that the code is the same code [Google Play's version is built from](#built-in-public): what it reads is what's on your phone." },
        ],
      },
      {
        id: "questions",
        title: "Still not sure?",
        blocks: [
          { p: "Ask in public: [open an issue on GitHub]({repo}/issues), and the answer is there for everyone to read. If you find something wrong, report it the same way. Or [email the developer](mailto:{email})." },
        ],
      },
    ] as { id: string; title: string; blocks: Block[] }[],
  },
};

export type Dict = typeof en;

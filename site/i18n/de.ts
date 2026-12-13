import type { Dict } from "./en";

// German, informal "du" like the app. Labels match lib/l10n/app_de.arb and One Recorder's values-de.
export const de: Dict = {
  meta: {
    title: "One Dialer · Telefon und Anrufblocker für Android",
    description: "Schnelle T9-Wähltastatur mit Anrufblockierung, Dual-SIM und einem Design aus Milchglas.",
    released: "Kostenlos bei Google Play.",
    beta: "Jetzt in der geschlossenen Beta bei Google Play.",
    recorderTitle: "One Recorder · One Dialer",
    recorderDescription: "Nimm deine Anrufe in One Dialer mit One Recorder auf, einer kleinen Begleit-App, die du von dieser Website installierst. Wie du sie einrichtest und was dich erwartet.",
    safetyTitle: "Ist One Dialer sicher? · One Dialer",
    safetyDescription: "Was One Dialer auf deinem Telefon kann und was nicht, was es sendet und wie du alles selbst prüfst.",
  },
  nav: {
    label: "Website",
    whatsNew: "Neuigkeiten",
    recorder: "Recorder",
    privacy: "Datenschutz",
    getApp: "App holen",
    joinBeta: "Zur Beta",
    beta: "Beta",
    // The header's menu button on phones, for screen readers.
    menu: "Menü",
    closeMenu: "Menü schließen",
  },
  stage: {
    headline: ["Anrufe,", "aus", "Glas."],
    intro: "Eine schnelle, private Telefon-App für Android. Smartes T9, Anrufblockierung und Dual-SIM, auf echtem Schwarz.",
    small: "Kostenlos · Keine Werbung · Android 10 und neuer",
    screens: "Bildschirme",
    alt: "Bildschirm {title} in One Dialer",
  },
  screens: [
    { title: "Tastatur", body: "Milchglas-Tasten über deinen Anrufen, mit einer Anruftaste für jede SIM." },
    { title: "Anrufe", body: "Verpasste Anrufe in Rot, wiederholte gruppiert, blockierte markiert. Die Tastatur ist einen Tipp entfernt." },
    { title: "Kontakte", body: "Zuerst die Favoriten, dann ein A–Z-Index unter deinem Daumen." },
    { title: "Eingehend", body: "Im Vollbild, in den Farben des Anrufers, direkt auf dem Sperrbildschirm." },
    { title: "Im Anruf", body: "Große Glas-Schaltflächen für Stumm, Halten, Lautsprecher und Tastatur." },
  ],
  does: {
    h: "Was sie kann.",
    h2: "Und was nicht.",
    items: [
      { title: "Blockt, bevor es klingelt", text: "Unterdrückte Nummern, Unbekannte oder alle, die nicht in deinen Kontakten sind. Dazu die Sperrliste deines Telefons." },
      { title: "Dual-SIM, richtig gemacht", text: "Eine SIM pro Kontakt, eine Standard-SIM oder jedes Mal fragen. Die Anruftaste zeigt, welche SIM du nutzt." },
      { title: "Eine echte Telefon-App", text: "Jeder Anruf läuft über das Telecom-Framework von Android, also verhalten sich Anrufe genau wie in der System-App." },
      { title: "Bleibt auf deinem Telefon", text: "Kein Konto, keine Werbung. Deine Anrufe und Kontakte verlassen nie das Gerät." },
      { title: "Open Source", text: "GPL-3.0. Lies den Code, melde einen Fehler oder füge deine Sprache hinzu." },
    ],
    github: "One Dialer auf GitHub",
  },
  smooth: {
    h: "Flüssig auf",
    h2: "jedem Telefon.",
    text: "Beim ersten Start liest One Dialer den Chip deines Telefons und wählt eine Stufe für visuelle Effekte, die du in den Einstellungen ändern kannst. Probier die drei Stufen hier aus: Das Glas dieser Seite folgt, samt Tastatur und der Glasplatte oben.",
  },
  levels: {
    label: "Visuelle Effekte",
    full: { label: "Alle", text: "Milchglas mit leuchtendem Rand. Top-Chips starten hier." },
    reduced: { label: "Weniger", text: "Eine flache, durchscheinende Füllung über einer einzigen geteilten Unschärfe. Mittelklasse-Chips starten hier." },
    off: { label: "Aus", text: "Deckende Flächen und gar keine Unschärfe. Einsteiger-Chips und Telefone mit wenig Speicher starten hier." },
  },
  keypad: {
    hint: "Tipp 3662 auf den Tasten",
    none: "Niemand mit diesem Namen oder dieser Nummer.",
    delete: "Löschen",
  },
  whatsNew: {
    h: "Neuigkeiten.",
    beta: "Beta {n}",
    version: "Version {v}",
    note: "Die Versionshinweise gibt es nur auf Englisch.",
  },
  get: {
    h: "Hol dir One Dialer.",
    h2: "Kostenlos bei Google Play.",
    text: "Installiere sie wie jede andere App und lege One Dialer dann als Standard-Telefon-App fest, wenn sie fragt. Android 10 und neuer.",
  },
  join: {
    h: "Mach bei der Beta mit.",
    h2: "Zwei Schritte.",
    text: "One Dialer ist im geschlossenen Test bei Google Play. Tritt der Testergruppe bei und installiere die App dann wie jede andere aus Play.",
    step: "Schritt {n}: ",
    group: {
      title: "Tritt der Google Group bei",
      text: "Öffne die Gruppe und tippe auf Gruppe beitreten. Damit steht dein Google-Konto auf der Testerliste.",
      note: "Nutze dasselbe Google-Konto, mit dem du im Play Store deines Telefons angemeldet bist.",
      cta: "Gruppe beitreten",
    },
    tester: {
      title: "Werde Tester bei Google Play",
      text: "Öffne die Testseite, tippe auf Tester werden, dann auf Bei Google Play herunterladen und installiere sie.",
      note: "Nach dem Beitritt zur Gruppe kann es ein paar Minuten dauern, bis dich diese Seite hereinlässt.",
      cta: "Tester werden",
    },
  },
  apk: {
    title: "Hast du One Dialer als APK-Datei?",
    text: "Als Datei geteilte oder von einer anderen App aus einem Telefon gezogene Kopien sind nicht offiziell. Sie bekommen keine Updates und könnten verändert sein.",
    released: "Deinstalliere sie und installiere die App stattdessen von Google Play.",
    beta: "Deinstalliere sie und mach stattdessen hier mit.",
  },
  faq: {
    h: "Fragen,",
    h2: "beantwortet.",
    items: [
      {
        beta: true,
        q: "Warum eine geschlossene Beta?",
        a: "Google Play verlangt, dass neue Apps von einer Gruppe getestet werden, bevor sie öffentlich werden. Mitmachen hilft One Dialer dorthin, und du bekommst jedes Update zuerst.",
      },
      {
        beta: true,
        q: "Der Play-Link sagt, die App ist nicht verfügbar.",
        a: "Achte darauf, dass du der Google Group mit demselben Google-Konto beigetreten bist, mit dem du im Play Store deines Telefons angemeldet bist. Nach dem Beitritt kann es ein paar Minuten dauern, bis der Testlink funktioniert.",
      },
      { q: "Auf welchen Telefonen läuft sie?", a: "Android 10 oder neuer. Um Anrufe zu tätigen und anzunehmen, lege One Dialer als Standard-Telefon-App fest, wenn sie fragt." },
      { q: "Ist sie kostenlos? Gibt es Werbung?", a: "Sie ist kostenlos und hat keine Werbung." },
      {
        q: "Verlassen meine Anrufe und Kontakte mein Telefon?",
        a: "Nein. Anrufliste und Kontakte bleiben auf deinem Telefon. Die Datenschutzerklärung führt genau auf, was gesendet wird, etwa Absturzberichte.",
      },
      {
        q: "Ist One Dialer sicher?",
        a: "Ja. Der Code ist öffentlich, die Google-Play-Version wird aus diesem Code auf den Servern von GitHub gebaut, und deine Anrufe und Kontakte verlassen nie dein Telefon. [Prüf es selbst](/de/safety/).",
      },
      {
        q: "Ich habe One Dialer als APK-Datei.",
        a: "Diese Kopie ist nicht offiziell: Sie bekommt keine Updates und könnte verändert sein. Deinstalliere sie und installiere One Dialer dann von Google Play.",
        aBeta: "Diese Kopie ist nicht offiziell: Sie bekommt keine Updates und könnte verändert sein. Deinstalliere sie und tritt dann hier der Beta bei, um sie von Google Play zu bekommen.",
      },
      { beta: true, q: "Wie verlasse ich die Beta?", a: "Öffne den Testlink bei Google Play und wähle Programm verlassen. Deinstalliere die App danach, wenn du möchtest." },
    ],
  },
  play: "Bei Google Play holen",
  footer: {
    bug: "Einen Fehler gefunden?",
    idea: "Eine Idee?",
    feature: "Funktion vorschlagen",
    report: "Fehler melden",
    label: "Fußzeile",
    recorder: "One Recorder",
    privacy: "Datenschutzerklärung (Englisch)",
    safety: "Ist es sicher?",
    contact: "Kontakt",
    language: "Sprache",
  },
  recorder: {
    back: "Zurück zu One Dialer",
    title: "One Recorder",
    h1: "One",
    h1b: "Recorder.",
    lead: "Anrufaufzeichnung für One Dialer. Es ist eine eigene App, damit One Dialer aus Google Play selbst nie etwas aufnimmt.",
    download: "APK herunterladen",
    downloadNote: "Neueste Version, von GitHub Releases · Android 12 oder neuer",
    prosTitle: "Was du bekommst",
    pros: [
      "Beide Seiten des Anrufs in voller Lautstärke, ab Android 12: du und die andere Person, über Hörmuschel, Lautsprecher, Bluetooth oder Kopfhörer. Kein Root, kein Computer, keine eigene Shizuku-App.",
      "Nach einem Neustart startet sie von selbst wieder, sobald du im WLAN bist.",
      "Keine Mikrofonberechtigung und kein Bedienungshilfen-Dienst. One Recorder nimmt den Anruf selbst auf, nur während eines Anrufs, den du aufnimmst.",
      "Aufnahmen bleiben auf deinem Telefon. Nichts wird hochgeladen, es gibt kein Konto und keine Werbung.",
      "Nimm auf, wann du willst, oder automatisch: jeden Anruf, unbekannte Nummern oder nur Kontakte, die du auswählst.",
      "Deine Aufnahmen leben in One Dialer, mit Kontaktnamen, Suche, Sternen, Teilen und automatischem Löschen.",
      "Open Source, wie One Dialer. Jeder kann prüfen, was sie tut.",
    ],
    consTitle: "Was dich erwartet",
    cons: [
      "Beide Seiten brauchen einmal eingeschaltete Entwickleroptionen und Drahtloses Debugging, und WLAN bei jedem Start. Kann sie nach einem Neustart nicht wieder starten (kein WLAN, oder Entwickleroptionen aus), startest du sie in One Recorder per Tipp.",
      "Manche Banking- und Bezahl-Apps öffnen sich nicht, solange die Entwickleroptionen an sind.",
      "Auf manchen Telefonen nehmen Anrufe über WLAN-Telefonie nur eine Seite auf. Das liegt am Audiotreiber des Telefons, nicht an One Recorder.",
      "Sie braucht Android 12 oder neuer. Android 10 und 11 können den Dienst nicht über Drahtloses Debugging starten, und dort gibt es keinen anderen Weg aufzunehmen.",
      "Sie aktualisiert sich nicht selbst. Google Play kennt sie nicht, also kommst du für neue Versionen hierher zurück.",
      "Sie funktioniert nur mit One Dialer aus Google Play, Version 1.0.0-beta.9 oder neuer, nicht mit einer aus einer Datei installierten Kopie.",
      "Die andere Person erfährt nicht, dass du aufnimmst. Das liegt bei dir, und an manchen Orten ist es ohne ihre Zustimmung verboten.",
    ],
    setup: "Richte sie ein,",
    setupB: "Schritt für Schritt.",
    toc: "Auf dieser Seite",
    intro: "Etwa fünf Minuten, einmal. Danach nimmst du im Anrufbildschirm von One Dialer auf und öffnest One Recorder nie wieder.",
    sections: [
      {
        id: "before",
        title: "Bevor du anfängst",
        blocks: [
          {
            ul: [
              "Ein Telefon mit Android 12 oder neuer, und WLAN für die erste Einrichtung und bei jedem Start des Dienstes.",
              "**One Dialer aus Google Play**, Version 1.0.0-beta.9 oder neuer, als Standard-Telefon-App. One Recorder prüft, dass es mit der offiziellen App spricht, und ignoriert jede andere.",
              "Ein paar Megabyte frei für die App, und Platz für Aufnahmen: etwa ein halbes Megabyte pro Gesprächsminute.",
            ],
          },
        ],
      },
      {
        id: "install",
        title: "Die App installieren",
        blocks: [
          {
            ol: [
              "Tippe auf deinem Telefon oben auf dieser Seite auf **APK herunterladen**. Die Datei heißt `one-dialer-recorder.apk`.",
              "Öffne sie über die Download-Benachrichtigung oder in den Downloads deiner Dateien-App.",
              "Sagt Android, dass dein Browser keine Apps installieren darf, tippe auf **Einstellungen**, schalte **Von dieser Quelle zulassen** ein und geh zurück.",
              "Tippe auf **Installieren**. Google Play Protect bietet vielleicht an, die App zu prüfen, weil sie nicht aus Play kommt. Lass es; es ist dieselbe App, die auf GitHub veröffentlicht ist.",
            ],
          },
        ],
      },
      {
        id: "both",
        title: "Beide Seiten aufnehmen",
        blocks: [
          { p: "Öffne One Recorder: **Beide Seiten aufnehmen** steht oben, und jede Zeile wird nach und nach Bereit." },
          {
            ol: [
              "**Entwickleroptionen.** Sind sie aus, öffne **Einstellungen › Über das Telefon** (auf manchen Telefonen Über das Telefon › Softwareinformationen) und tippe siebenmal auf **Build-Nummer**.",
              "**Mit Drahtlosem Debugging koppeln.** Tippe auf die Zeile. One Recorder öffnet die Entwickleroptionen und zeigt eine Benachrichtigung. Schalte **Drahtloses Debugging** ein, öffne es und tippe auf **Gerät über einen Kopplungscode koppeln**.",
              "Lass den Code auf dem Bildschirm, zieh die Benachrichtigung von One Recorder herunter, tippe auf **Code eingeben** und gib die sechs Ziffern ein. One Recorder koppelt sich und startet seinen Dienst. Gekoppelt wird nur einmal.",
              "**Aufnahmedienst: bereit.** Steht dort Läuft nicht, sorge für WLAN und tippe auf die Zeile, um ihn zu starten. **Nach Neustart starten** schaltet sich beim ersten Start des Dienstes von selbst ein.",
            ],
          },
          {
            p: "Du kannst Drahtloses Debugging wieder ausschalten: One Recorder schaltet es kurz ein, wenn es den Dienst starten muss, und danach wieder aus. Beendet dein Telefon den Dienst, wenn Drahtloses Debugging ausgeht, lässt One Recorder es an.",
          },
        ],
      },
      {
        id: "setup",
        title: "Benachrichtigungen und Akku",
        blocks: [
          {
            ol: [
              "**Benachrichtigungen.** Erlaube sie, damit du siehst, wenn ein Anruf aufgenommen wird.",
              "**Akku: Nicht eingeschränkt.** Optional, aber empfohlen. So beendet das Telefon den Recorder nicht, während er auf einen Anruf wartet.",
            ],
          },
        ],
      },
      {
        id: "record",
        title: "Einen Anruf aufnehmen",
        blocks: [
          {
            ul: [
              "Tippe während eines Anrufs im Anrufbildschirm von One Dialer auf **⋮ › Aufnehmen**. Tippe noch einmal, um zu stoppen. Die Aufnahme endet auch von selbst, wenn der Anruf endet.",
              "Beim ersten Mal zeigt One Dialer einen kurzen Hinweis zur Zustimmung. Die Aufnahme startet, sobald du ihn bestätigst.",
              "Um automatisch aufzunehmen, öffne in One Dialer **Einstellungen › Anrufaufzeichnung**. Automatisches Aufnehmen kann aus sein, jeden Anruf, nur unbekannte Nummern oder nur ausgewählte Kontakte aufnehmen, und eine Liste **Nie aufnehmen** hält gewählte Kontakte heraus.",
            ],
          },
        ],
      },
      {
        id: "recordings",
        title: "Deine Aufnahmen",
        blocks: [
          {
            p: "Du findest sie in One Dialer unter **Anrufe › ⋮ › Aufnahmen** oder **Einstellungen › Anrufaufzeichnung**. Sie sind nach Tag gruppiert, mit dem Namen des Kontakts, und du kannst sie suchen, filtern (Alle, Markiert, Kontakte, Unbekannt), abspielen, markieren, umbenennen, teilen oder löschen.",
          },
          {
            p: "Die Dateien liegen in One Recorder. **Auf Telefon speichern** kopiert eine in den Ordner `Recordings/One Dialer` deines Telefons, wo deine anderen Apps sie sehen. **Automatisch löschen** kann Aufnahmen nach 30 oder 90 Tagen entfernen und behält markierte immer.",
          },
        ],
      },
      {
        id: "how",
        title: "Wie es funktioniert",
        blocks: [
          {
            p: "Am saubersten nimmt man einen Anruf direkt von der Leitung auf, mit beiden Stimmen in voller Lautstärke. Android behält das den fest eingebauten Apps vor, und der **Shell**: dem Konto, unter dem die Debugging-Werkzeuge von Android Befehle ausführen. Drahtloses Debugging lässt eine App auf dem Telefon ein Programm unter diesem Konto starten, so wie Shizuku es tut.",
          },
          {
            p: "Genau das macht **Beide Seiten aufnehmen**. Nach dem Koppeln startet One Recorder aus seiner eigenen App einen kleinen Dienst als Shell. Der Dienst tut genau eines: Solange One Recorder darum bittet, nimmt er den Anruf auf und gibt den Ton über eine private Verbindung im Telefon zurück, für die nur One Recorder den Schlüssel hat. Er endet, wenn One Recorder aktualisiert oder entfernt wird.",
          },
          { p: "One Dialer sagt One Recorder, wann es starten und stoppen soll. One Recorder nimmt den Ton auf, verwaltet die Dateien und antwortet nur dem von Play signierten One Dialer." },
        ],
      },
      {
        id: "nomic",
        title: "Warum es keinen Mikrofon-Weg gibt",
        blocks: [
          {
            p: "Frühere Versionen konnten auch mit dem Mikrofon aufnehmen, über einen Bedienungshilfen-Dienst. Seit Android 10 bekommt eine App, die während eines Anrufs das Mikrofon nutzt, nur Stille, und Android macht nur für manche Bedienungshilfen-Apps eine Ausnahme, in engen Fällen. Hersteller schließen selbst diese: Auf dem getesteten Telefon, einem vivo mit Android 17, waren so gemachte Aufnahmen stumm, weil Android das Mikrofon für den ganzen Anruf stummschaltete.",
          },
          {
            p: "Ein Weg, der still gar nichts aufnimmt, ist schlimmer als keiner, also ist er weg, zusammen mit der Mikrofonberechtigung, dem Bedienungshilfen-Dienst und den Einstellungen Lautstärke anheben und Mikrofonquelle, die nur er nutzte. Beide Seiten über Drahtloses Debugging aufzunehmen ist jetzt der einzige Weg, und er nimmt beide Stimmen in voller Lautstärke auf.",
          },
        ],
      },
      {
        id: "privacy",
        title: "Datenschutz",
        blocks: [
          { p: "Diese Übersetzung dient nur dem Verständnis; maßgeblich ist der englische Text dieser Seite." },
          {
            p: "One Recorder nimmt nur auf, während ein Anruf läuft, den du aufnehmen willst. Der Ton wird nur in One Recorder auf deinem Telefon gespeichert. Er wird nie hochgeladen, es gibt kein Konto, und nichts über dich oder deine Anrufe verlässt das Telefon, außer du teilst selbst eine Aufnahme. Aufnahmen werden gelöscht, wenn du sie löschst oder One Recorder deinstallierst.",
          },
          {
            p: "Die Kopplung mit Drahtlosem Debugging ist ein Schlüssel im privaten Speicher von One Recorder auf deinem Telefon; er kann nicht gesichert oder von anderen Apps gelesen werden. Der Dienst nimmt nur Anrufe für One Recorder auf und kann nichts anderes ausführen. One Recorder hat keine Mikrofonberechtigung und keinen Bedienungshilfen-Dienst. Aufnahmegesetze unterscheiden sich je nach Land, und du bist dafür verantwortlich, die Zustimmung der anderen Person einzuholen, wo sie nötig ist.",
          },
          {
            p: "**Rechtlicher Hinweis.** One Recorder wird ohne Mängelgewähr und ohne jede Garantie bereitgestellt. Sie kann beide Seiten eines Anrufs aufnehmen, und die Gesetze zur Anrufaufzeichnung unterscheiden sich je nach Land und Region: An manchen Orten müssen alle Beteiligten zustimmen, an manchen ist Aufnehmen gar nicht erlaubt. Du allein bist dafür verantwortlich, die Gesetze dort zu kennen und einzuhalten, wo du und die andere Person sich befinden, sie zu informieren und ihre Zustimmung einzuholen, wo das nötig ist, und dafür, wie du deine Aufnahmen verwendest. Syed Arham Raza, der One Recorder und One Dialer entwickelt, ist nicht dafür verantwortlich, wie du sie nutzt, oder für Aufnahmen, die du damit machst.",
          },
        ],
      },
      {
        id: "legal",
        title: "Rechtlicher Hinweis",
        blocks: [
          { p: "Diese Übersetzung dient nur dem Verständnis; maßgeblich ist der englische Text dieser Seite." },
          {
            p: "One Recorder wird ohne Mängelgewähr und ohne jede Garantie bereitgestellt. Sie kann beide Seiten eines Anrufs aufnehmen, und die Gesetze zur Anrufaufzeichnung unterscheiden sich je nach Land und Region: An manchen Orten müssen alle Beteiligten zustimmen, an manchen ist Aufnehmen gar nicht erlaubt. Du allein bist dafür verantwortlich, die Gesetze dort zu kennen und einzuhalten, wo du und die andere Person sich befinden, sie zu informieren und ihre Zustimmung einzuholen, wo das nötig ist, und dafür, wie du deine Aufnahmen verwendest. Syed Arham Raza, der One Recorder und One Dialer entwickelt, ist nicht dafür verantwortlich, wie du sie nutzt, oder für Aufnahmen, die du damit machst.",
          },
        ],
      },
      {
        id: "trouble",
        title: "Wenn es nicht klappt",
        blocks: [
          {
            ul: [
              "**One Dialer meldet, dass die Aufnahme pausiert ist, oder der Dienst läuft nicht:** Das Telefon wurde ohne WLAN neu gestartet, oder die Entwickleroptionen wurden ausgeschaltet. Verbinde dich mit dem WLAN und starte den Dienst in One Recorder. Solange er nicht läuft, können Anrufe nicht aufgenommen werden. Kein WLAN in der Nähe? Schalte USB-Debugging ein, verbinde einen Computer per USB, führe darauf `adb tcpip 5555` aus, tippe dann in One Recorder auf **Von einem Computer starten** und erlaube das Debugging. Das gilt bis zum Neustart des Telefons. In der Zeit können andere Geräte im selben WLAN eine Verbindung anfragen, erlaube das Debugging also nur, wenn du es selbst gestartet hast.",
              "**Der Kopplungscode wird nicht angenommen:** Lass den Kopplungsdialog offen, während du den Code eingibst, im selben WLAN. Klappt es dann nicht, schließ den Dialog, öffne ihn für einen neuen Code und versuch es noch einmal.",
              "**Die Aufnahme hat nur eine Stimme oder gar nichts:** Manche Telefone verlieren bei WLAN-Telefonie eine Seite, und einige erlauben gar keine Aufnahme der Leitung. Versuch denselben Anruf über das Mobilfunknetz.",
              "**One Dialer meldet, dass Anrufe nicht aufgenommen werden:** Automatisches Aufnehmen ist an, aber One Recorder ist nicht bereit. Öffne es und behebe jede Zeile, die nicht Bereit ist, meist den Dienst.",
              "**One Dialer meldet, dass der Recorder nur mit One Dialer aus Google Play funktioniert:** One Dialer wurde aus einer Datei installiert oder ist älter als 1.0.0-beta.9. Installiere die App aus Google Play oder aktualisiere beide Apps.",
              "**Keine Aufnahme-Option im Anrufbildschirm:** One Recorder ist nicht installiert. One Dialer blendet alles rund ums Aufnehmen aus, bis es installiert ist.",
            ],
          },
        ],
      },
      {
        id: "update",
        title: "Aktualisieren oder entfernen",
        blocks: [
          {
            ul: [
              "**Zum Aktualisieren** lade die APK erneut von dieser Seite herunter und installiere sie über die alte. Deine Aufnahmen und Einstellungen bleiben.",
              "**Zum Entfernen** deinstalliere One Recorder wie jede App. Dabei werden alle Aufnahmen darin gelöscht, also speichere die gewünschten vorher auf deinem Telefon. One Dialer läuft weiter und blendet seine Aufnahmeoptionen wieder aus.",
              "Aufnahmegesetze unterscheiden sich je nach Land. Manche verlangen, dass alle Beteiligten zustimmen. Du bist dafür verantwortlich, die andere Person zu informieren und ihre Zustimmung einzuholen, wo sie nötig ist.",
            ],
          },
        ],
      },
    ],
  },
  safety: {
    back: "Zurück zu One Dialer",
    title: "Ist es sicher?",
    h1: "Ist es",
    h1b: "sicher?",
    lead: "Ja, und du musst dich auf niemandes Wort verlassen. Der Code von One Dialer, wie er gebaut wird und was er sendet, ist offen: Jeder kann es prüfen.",
    code: "Code lesen",
    canTitle: "Was es kann",
    can: [
      "Anrufe tätigen, annehmen und beenden, über Androids eigenes Telecom-Framework, wie die Telefon-App, die auf deinem Telefon war.",
      "Anrufliste und Kontakte lesen und bearbeiten, um Verlauf, Namen und Fotos zu zeigen. Sie bleiben auf deinem Telefon.",
      "Anrufbenachrichtigungen und den Bildschirm für eingehende Anrufe über dem Sperrbildschirm zeigen.",
      "Die Kamera nur während eines Videoanrufs über den Mobilfunkanbieter nutzen, und nur, nachdem es dich gefragt hat.",
      "Bitte nicht stören nur ändern, wenn du VIP-Anrufe einschaltest und es erlaubst.",
      "Sich mit dem Internet verbinden, für Absturzberichte, Nutzungsstatistiken und Versionshinweise, unten aufgelistet.",
    ],
    cantTitle: "Was es nicht kann",
    cant: [
      "Dein Mikrofon nutzen. Es hat diese Berechtigung nicht: Den Ton des Anrufs übertragen Android und dein Mobilfunkanbieter, nicht One Dialer.",
      "Deine Nachrichten lesen oder deinen Standort sehen. Auch diese Berechtigungen hat es nicht.",
      "Deine Anrufe, Anrufliste oder Kontakte hochladen. Es gibt kein Konto und keinen One-Dialer-Server, an den sie gehen könnten.",
      "Dir Werbung zeigen oder dich dafür verfolgen. Es hat keine Werbung und nutzt deine Werbe-ID nicht.",
    ],
    toc: "Auf dieser Seite",
    copy: "Prompt kopieren",
    copied: "Kopiert",
    sections: [
      {
        id: "open-source",
        title: "Jede Zeile ist öffentlich",
        blocks: [
          { p: "One Dialer ist Open Source unter der GPL-3.0-Lizenz. Der gesamte Code liegt [auf GitHub]({repo}), wo ihn jeder lesen, nach Verdächtigem durchsuchen oder die App selbst bauen kann." },
          { p: "Jede Änderung ist ein öffentlicher Pull Request, also kann nichts heimlich hineinkommen." },
        ],
      },
      {
        id: "built-in-public",
        title: "Öffentlich gebaut",
        blocks: [
          { p: "Die Version bei Google Play wird nicht auf dem Computer des Entwicklers gebaut. GitHubs eigene Server bauen sie aus dem öffentlichen Code mit dem [Release-Workflow]({repo}/actions/workflows/release.yml), und das Protokoll ist öffentlich." },
          { p: "Vor jedem Upload zu Google Play wird der Code dieser Version [auf GitHub mit einem Tag versehen]({repo}/tags), sodass sich jede Version bei Play ihrem Code zuordnen lässt." },
        ],
      },
      {
        id: "what-leaves",
        title: "Was dein Telefon verlässt",
        blocks: [
          { p: "**Deine Anrufe, Anrufliste und Kontakte nie.** Nur das hier geht ins Internet:" },
          {
            ul: [
              "**Absturzberichte** an Googles Firebase Crashlytics: App-Version, Telefonmodell, Android-Version und die Stelle im Code, an der die App abgestürzt ist.",
              "**Nutzungsstatistiken** an Googles Firebase Analytics: Installationen, wie oft und wie lange die App genutzt wird, App-Version, Telefonmodell, Android-Version, Sprache und Land.",
              "**Berichte über Ruckler**, ebenfalls an Firebase, wenn die App hängt oder stark ruckelt: Bildschirmnamen und Zeiten.",
              "**Versionshinweise**, von dieser Website geladen, wenn Google Play ein Update hat. Dabei wird nichts über dich gesendet.",
            ],
          },
          { p: "Nichts davon enthält Telefonnummern, Kontaktnamen, Anruflisten oder Nachrichten. Es geht an Google, nicht an einen Server des Entwicklers, und hilft, Fehler zu finden und zu beheben. Die [Datenschutzerklärung](/privacy/) (auf Englisch) listet alles auf." },
        ],
      },
      {
        id: "check",
        title: "Prüf es selbst",
        blocks: [
          {
            ol: [
              "**Sieh dir die Berechtigungen an.** Öffne auf deinem Telefon Einstellungen › Apps › One Dialer › Berechtigungen. Dort steht alles, was die App nutzen darf, und du kannst es abschalten.",
              "**Lies den Abschnitt Datensicherheit** auf der [Google-Play-Seite von One Dialer]({play}). Google verlangt, dass er zu dem passt, was die App tut.",
              "**Beobachte den Datenverkehr.** Ein Netzwerkmonitor wie das quelloffene [PCAPdroid](https://github.com/emanuele-f/PCAPdroid) zeigt jede Verbindung, die eine App aufbaut. Die von One Dialer gehen nur zu Googles Firebase und zu dieser Website.",
              "**Lies den Code** oder bitte jemanden, dem du vertraust. Die [Liste der Berechtigungen]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) sagt, wofür jede da ist.",
            ],
          },
        ],
      },
      {
        id: "ask-ai",
        title: "Mit KI prüfen",
        blocks: [
          { p: "Du musst den Code nicht selbst lesen, um ihn prüfen zu lassen. Ein KI-Assistent wie ChatGPT, Gemini oder Claude kann den Code von One Dialer lesen und deine Fragen dazu in deiner Sprache beantworten." },
          {
            ol: [
              "**Gib ihm den Code.** Füge den Link zu [One Dialer auf GitHub]({repo}) ein. Wenn dein Assistent keine Links öffnen kann, lade den Code dort herunter (Code › Download ZIP) und lade ihn hoch, oder füge die [Liste der Berechtigungen]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) ein: Sie ist kurz und enthält alles, was die App darf.",
              "**Füge den Prompt unten ein**, oder frag mit deinen eigenen Worten.",
              "**Prüf die Antworten.** Der Prompt bittet um Datei und Zeile zu jeder: Sieh dort selbst nach.",
            ],
          },
          { prompt: "Ich möchte wissen, ob die Android-App One Dialer sicher ist. Ihr Quellcode ist öffentlich: {repo}\n\nDer Code der App liegt in lib/ (die Flutter-Oberfläche) und android/ (die Kotlin-Schicht, die mit dem Telefonsystem von Android spricht). Die Berechtigungen, die sie anfordert, stehen in android/app/src/main/AndroidManifest.xml.\n\nBitte lies den Code und sag mir:\n1. Jede Berechtigung der App und wofür der Code sie tatsächlich nutzt.\n2. Jeden Server, mit dem sich die App verbindet, und welche Daten sie genau dorthin sendet.\n3. Ob meine Kontakte, meine Anrufliste, Telefonnummern, Nachrichten, mein Standort oder der Ton von Anrufen jemals das Handy verlassen oder dort gespeichert werden, wo andere Apps sie lesen können.\n4. Welche Bibliotheken oder Dienste von Drittanbietern Daten bekommen, und welche.\n5. Alles Versteckte oder Verschleierte, Code, der später heruntergeladen und ausgeführt wird, oder Verhalten, das nicht zu dem passt, was die App angibt.\n\nNenne bei jeder Antwort die Datei und die Zeile, in der du sie gefunden hast. Gib mir dann ein kurzes Fazit in einfachen Worten und liste auf, was du nicht prüfen konntest. Wenn du den Code nicht öffnen kannst, sag das, statt zu raten." },
          { p: "Frag dann alles, was du wissen willst, zum Beispiel:" },
          {
            ul: [
              "Sendet diese App meine Kontakte, meine Anrufliste oder Telefonnummern irgendwohin?",
              "Mit welchen Servern verbindet sich diese App, und was sendet sie ihnen?",
              "Zeigt diese App Werbung oder verfolgt sie mich?",
              "Gibt es in diesem Code etwas, das versteckt oder verdächtig aussieht?",
            ],
          },
          { p: "KI kann sich irren und kennt nur den Code, den sie bekommt. Darum zählt, dass es derselbe Code ist, aus dem die [Version bei Google Play gebaut wird](#built-in-public): Was sie liest, ist das, was auf deinem Handy ist." },
        ],
      },
      {
        id: "questions",
        title: "Noch unsicher?",
        blocks: [
          { p: "Frag öffentlich: [Eröffne ein Issue auf GitHub]({repo}/issues), dann steht die Antwort für alle lesbar da. Wenn du etwas Falsches findest, melde es genauso. Oder [schreib dem Entwickler eine E-Mail](mailto:{email})." },
        ],
      },
    ],
  },
};

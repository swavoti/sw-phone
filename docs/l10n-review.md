# Translations: strings for human review

The Italian was written to AOSP Dialer/Contacts terminology but has not been checked by a native speaker. These need one, roughly in order of risk. Keys are in `lib/l10n/app_it.arb` unless a file is named; the ones marked ★ also carry a `REVIEW:` description in `app_en.arb`.

## Legal and privacy (must be exact)

| Key | Why |
| --- | --- |
| `setupDisclosure` ★ | Google Play prominent disclosure. Must match the privacy policy and Android's Italian permission names (Telefono, Registro chiamate, Contatti, Notifiche). |
| `reportLagMessage` ★ | States what a lag report sends; must stay accurate. |
| `importContactsMessage`, `deleteContactMessage`, `deleteContactsMessage`, `deleteCallsMessage` | Describe data being removed or saved. |
| `site/i18n/it.ts`: `safety`, `meta.safety*`, `footer.safety`, the FAQ's "One Dialer è sicuro?", the "ask-ai" section | The website's safety page. Claims about permissions and data must stay exact and match the privacy policy; check Android's Settings path (Impostazioni › App › One Dialer › Autorizzazioni) and Play's "Sicurezza dei dati". The AI section's prompt (`safety.sections` ask-ai, with `safety.copy`/`copied`) and example questions should read like something a person would type to an AI; keep its file paths and the link exactly as they are. |

## May not fit (short controls)

The UI is laid out for English lengths; check these on the phone in Italian, especially on a 360 dp screen.

| Key | English → Italian |
| --- | --- |
| `addCall` ★ | Add call → Aggiungi chiamata (in-call round button label) |
| `mute` ★ | Mute → Muto (AOSP: "Disattiva audio", too long for the button) |
| `hold` ★ / `resume` | Hold → Attesa / Riprendi |
| `soon` ★ | Soon → Presto (badge) |
| `keypadDeleteHint`, `keypadDigitHint`, `keypadZeroHint` | Screen reader only, length doesn't matter; check wording |
| `recentsFilterMissed` | Missed → Perse (filter tab) |
| `deselectAll`, `selectItems` | Deselect all → Deseleziona tutto (selection header pill, beside Annulla) / Select items → Seleziona elementi (selection title) |
| `keepUsing`, `getOfficialVersion` | Keep using → Continua a usarla / Get the official version → Scarica la versione ufficiale (one-time sideload warning buttons, side by side) |
| `defaultSaveLocation`, `vibrateAnswerEnd`, `autoAnswer`, `speakerDefault` | Long settings rows |

## Wording choices to confirm

| Key | Note |
| --- | --- |
| `calling` ★, `calling_ellipsis` (`values-it`) | "Chiamata in uscita": AOSP uses "Chiamata in corso" for both dialing and connected calls; this keeps them apart. |
| `hang_up` (`values-it`) | "Riaggancia" on the ongoing-call notification. |
| `speaker`, `speaker_off` (`values-it`) | "Vivavoce" / "Disattiva vivavoce", the Speaker button on the ongoing-call notification. |
| `callScreenEffectsSubtitle` ★, `effectsFull/Reduced/Off`, `reduceVisualEffects` | ColorOS design names with no AOSP equivalent. |
| `callScreenEdgeGlow`, `darkModeEdgeGlow`, `edgeGlowClassic/Soft/Bold` | "Bagliore bordi"; Tenue and Intenso for Soft and Bold. ColorOS names with no AOSP equivalent. |
| `onboardingSkip`, `onboardingNext`, `onboardingStart`, `onboardingLookTitle/Body`, `onboardingAnswerTitle/Body`, `onboardingCallingTitle/Body`, `onboardingHealthTitle/Body`, `onboardingAllSet` | First-run onboarding: Salta / Avanti / Inizia, "Personalizzala", "Pronta per le chiamate" (feminine: l'app). |
| `settingsDialing`, `settingsPersonalisation`, `settingsGeneral`, `displayAndEffects`, `keypadAndRecents` | Settings section and page titles: Composizione, Personalizzazione, Generali, Schermo ed effetti, Tastierino e recenti. |
| `contactLabel` ★ | Contact field labels; several are gendered (Figlio, Amico) where Android's own Italian uses the masculine. |
| `feedbackTypeTitle`, `feedbackBug`, `feedbackIdea`, `feedbackQuestion` | Send feedback's chooser: Di cosa si tratta? / Segnala un problema / Suggerisci un'idea / Fai una domanda. |
| `callBackgroundSoft`, `callBackgroundSoftSubtitle`, `callBackgroundAuto`, `callBackgroundAutoNote`, `callBackgroundColourNote`, `callBackgroundChangePhoto` | "Sfoca e scurisci" / "Ammorbidisce la foto dietro la chiamata": the call background's Blur & dim switch. Automatico / Cambia foto: the aurora's Auto colour and the photo row. |
| `callBackgroundPhotoBackupNote`, `callBackgroundPhotoBackupLink` | One sentence split in two: the note, then the tappable link that exports settings. Check it still reads as one sentence. |
| `backUpRestore`, `autoBackup`, `backupFootnote` and the other `backup*` keys | Settings › Backup e ripristino; "backup" kept as Android's Italian uses it. |
| `contactsMerged` ★ | `=1` means one *group* merged ("Contatti uniti"). |
| `selectedCount`, `foundCount` | Masculine plural agreement (selezionati, trovati). |
| `announce_calling` (`values-it`) | Spoken by text-to-speech: "{name} ti sta chiamando", in the app's language (English when the phone has no Italian voice). |
| `whenToAnnounce`, `announceOnBluetooth`, `announceOnHeadphones` | Settings › Announce incoming calls (ColorOS 17's page): "Quando annunciare", then two checkboxes under Personalizzato: "Con il Bluetooth connesso", "Con le cuffie collegate". |
| `quick_replies` (`values-it`) | Android's Italian quick responses; only shown until the user edits the list. |
| `durationHoursMinutes/MinutesSeconds/Seconds` | "1 h 2 min", "3 min 5 s" |
| `tapRecentCall`, `chooseSimForCalls` | Setting titles phrased as nouns ("Tocco su una chiamata recente"). |
| `changelog` | "Novità" rather than a literal "Registro modifiche". |
| `glassStyle`, `navBarGlass`, `navGlass*` | Display & effects rows: "Stile vetro"; "Vetro liquido", "Rifrazione completa". |
| `glassSettings`, `navBarFrosted`, `darkModeEdgeGlow`, `liquidGlassOn`, `liquidScope*`, `navGlassAuto`, `glassExperimentalNote` | Glass & blur page: "Vetro e sfocatura", "Bagliore bordi", "Intensità bagliore", "Vetro liquido su", "Tutto", "Barra e pulsanti", "Solo barra di navigazione", "Automatico", and the experimental note. |
| `logIncoming/Outgoing/Missed/Rejected/Blocked`, `logRangFor` | Contact page call history: "In entrata", "In uscita", "Persa", "Rifiutata", "Bloccata"; "Persa (ha squillato per 29 s)". |
| `record`, `stopRecording`, `recordSetUpFirst`, `recordingNow`, `callRecording`, `recorder*`, `recording*`, `recordAllCalls*`, `recordings`, `noRecordings*`, `deleteAllRecordings*` | Call recording (with One Recorder): "Registra", "Registrazione chiamate", the consent notice "Prima di registrare" / "Ho capito". The recorder app's own strings are in `companion/app/src/main/res/values-it/strings.xml`. |
| `autoRecord*`, `neverRecord*`, `recordTheseContacts`, `volumeBoost*`, `boost*`, `micSource*`, `autoDelete*`, `storage*`, `saveToPhone`, `recordingsSaved`, `deleteRecordings`, `star`, `unstar`, `filterStarred`, `filterUnknown`, `rename*`, `searchRecordings`, `noMatchingRecordings`, `addContact` | Recordings v2: "Registrazione automatica", "Non registrare mai", "Amplificazione volume", "Sorgente microfono", "Eliminazione automatica"; "Speciali" for starred, as Android's Italian contacts. |
| `*Subtitle` hints (`glassStyle`, `darkModeEdgeGlow`, `liquidGlassOn`, `navBarGlass`, `tapRecentCall`, `callScreenEdgeGlow`, `answerButtons`, `carrierSettings`) | One-line Settings summaries under the row titles; "Leggero" and "Rifrazione completa" must match the `navGlass*` choices. |
| `callBackground*` | Call screen: "Sfondo chiamata", "Foto del contatto", "Come tutte le chiamate", "Predefinito", "Colore", "Foto", "Scegli foto". |
| `vip*` | VIP calls: "Chiamate VIP", "Squillo in Silenzioso per i VIP", "Includi preferiti"; `vipDndHint` names Android's Do Not Disturb starred-contacts option ("contatti speciali"). |
| `splashIcon*` | Display & effects: "Icona app all'avvio" (the launch splash's icon switch). |
| `blocklist*`, `allowlist*`, `blockCalls`, `blockByPrefix`, `numberPrefix`, `startsWith`, `removeFromBlocklist/Allowlist`, `noNumbers`, `none` | Block & filter: "Lista bloccati" / "Lista consentiti" (ColorOS's Italian may say "Lista nera" / "Lista bianca"), "Blocca per prefisso". |
| `mergeDuplicatedNames/Numbers`, `manuallyMergeDuplicates`, `mergeManually`, `manualMergingDetails`, `nameRequired`, `numbersSelectMany`, `mergeDeletesNumbers`, `sameNumberContacts`, `sameNameContacts`, `groupCount`, `searchContactNumbers` | Merge duplicates and the number picker: "Unisci manualmente", "Dettagli unione manuale", "Numero (puoi sceglierne più di uno)". |
| `site/i18n/*.ts`: `nav.menu`, `nav.closeMenu` | The website's menu button on phones (screen readers only): it "Menu" / "Chiudi menu", ru "Меню" / "Закрыть меню", es "Menú" / "Cerrar menú", tr "Menü" / "Menüyü kapat", de "Menü" / "Menü schließen". |

## Russian, Spanish, Turkish, German

Written to each language's AOSP Dialer and Contacts terms (glossaries in `docs/localization.md`), not yet checked by native speakers. German was reviewed by Hyvan187 (issue #211, November 2026): missed calls are "verpasst" (as in current Android), "Nicht stören" is quoted the way Android's settings name it, and blocking stays "blockieren" (Android's "Blockierte Nummern") with "Sperrliste" for the list. Their longer full-sentence subtitles were not taken. Check in this order:

| Key | Why |
| --- | --- |
| `setupDisclosure`, `reportLagMessage` | Google Play prominent disclosure and what a lag report sends: must match the privacy policy and Android's own permission names in each language (Russian quotes them: «Телефон», «Журнал звонков», «Контакты», «Уведомления»). |
| `site/i18n/{ru,es,tr,de}.ts`: `safety`, `meta.safety*`, `footer.safety`, the FAQ's "Is One Dialer safe?", the "ask-ai" section | The website's safety page. Claims about permissions and data must stay exact and match the privacy policy; check each language's Settings path to an app's permissions and Play's name for "Data safety". The AI section's prompt (`safety.sections` ask-ai, with `safety.copy`/`copied`) and example questions should read like something a person would type to an AI; keep its file paths and the link exactly as they are. |
| `recordingConsentBody` and One Recorder's `consent_*`, `setup_consent` (`companion/.../values-xx`) | Legal wording about recording consent. |
| `importContactsMessage`, `deleteContactMessage`, `deleteContactsMessage`, `deleteCallsMessage` | Describe data being removed or saved. |
| `mute`, `hold`, `addCall`, `speaker` | Under round in-call buttons: shortened (de Stumm, Halten, Hinzufügen; ru Без звука, Удержать, Добавить; es Silenciar, Retener, Añadir). |
| Russian plurals (`deleteCallsTitle`, `contactsCount`, `recordingsSaved`, `autoDeleteDays`...) and `missed_calls` (`values-ru`) | one/few/many forms; 1 reads "1 вызов" rather than a number-less singular. |
| Turkish messages with a name or number | Suffixes can't attach to a placeholder, so they are rephrased ("{name} silinsin mi?", "Kaldır: {item}", "Aramayı bitir: {name}"). Check they read naturally. |
| `contactLabel` | Gendered relation labels (de Freund, Verwandter; es Hijo/a, Amigo/a; ru Друг, Родственник). |
| `answerVerb`, `declineVerb`, `swipeUpHint`, `swipeUpDownHint` | Screen-reader hint built from a verb: de "um anzunehmen", tr "yanıtlamak için". |
| `sameAsKeypad` | Shortened to fit as a grey value: "Wie Wähltastatur", "Как на клавиатуре". |
| `quick_replies` (`values-xx`) | Android's default quick responses in each language; only shown until edited. |
| `announce_calling` (`values-xx`) | Spoken by text-to-speech in the app's language (English when the phone has no voice for it). |
| `whenToAnnounce`, `announceOnBluetooth`, `announceOnHeadphones` | Settings › Announce incoming calls: the "When to announce" header and the two Custom checkboxes. Custom reuses `custom` (ru "Свой вариант"); check it reads right here. |
| `swapVideos` | Screen reader only: the video call's camera tile, which swaps your picture and theirs. |
| `callButtonLabels*`, `callScreenDetails*`, `proximitySensor*` | Call screen switches: "Proximity sensor" should match Android's own name in each language (de Annäherungssensor, ru Датчик приближения); the details subtitle lists what hides and that the timer stays. |
| `simpleKeypad`, `keypadStyleButtons`, `keypadStyleSimple` | Settings › Keypad picker (ColorOS 17's Simple dial pad): keys on their button backgrounds (Buttons) or without them (Simple); `simpleKeypad` is the settings search name. The two labels sit under small phones, so keep them one short word; use the keypad term the other keypad strings use. |
| `keypadLatinLetters` | Settings › Language switch, shown only in Russian: Latin letters (ABC) beside the Cyrillic ones on the keypad keys; ru "Показывать ABC на клавиатуре". |

| `onboarding*`, `feedbackTypeTitle`, `feedbackBug`, `feedbackIdea`, `feedbackQuestion` | First-run pages and the feedback type picker, added after the four languages; de "Los geht’s", ru "Под себя". |
| One Recorder's `off_wifi*`, `pair_again*`, `setup_helper_connect_failed`, `setup_helper_debugging_off`, `setup_helper_no_wifi`, `usb_start*`, `stopped_*` | Wi-Fi and pairing messages; they name Android's Developer options rows (Build number, Wireless debugging), which must match each language's own Settings. `usb_start*` and the site's recorder trouble tip name USB debugging and Allow debugging the same way. |
| One Recorder's `setup_restart_blocked`, `setup_restart_blocked_monitoring` | Name ColorOS's Developer options switch: Disable system optimization (Android 17), Disable permission monitoring (older); each must match that language's ColorOS. |
| `appLock*`, `lockAfter*`, `lockImmediately`, `appLocked`, `appLockedHint`, `unlock*`, `privacySecurity*` | App lock: name the phone's own unlock methods (fingerprint, face, screen lock) the way each language's Settings does. |
| `privateVault*`, `moveToVault*`, `movedToVault`, `moveOutOfVault`, `movedOutOfVault`, `couldNotOpenVault`, `deleteFromVaultMessage`, `vaultEmpty`, `vaultCalls`, `vaultImport` | Private vault; `vaultEmpty` quotes the ⋮ menu's row, which must match `moveToVault`. |
| `moveToVaultMessage`, `vaultExportMessage`, `vaultUninstallNote`, `appLockCalls` | Say where data goes, that an export isn't encrypted, and that the vault is lost on uninstall: must stay exact. |
| `private_contact` (`values-xx`) | Private vault's missed-call notification: shows no name or number. |
| One Recorder's `logs_*` | Setup › Logs and report: "log" is it Log, ru Журнал, es Registro, tr Günlük, de Protokoll; GitHub's "issue" is it segnalazione, ru запрос, es incidencia, tr kayıt, de Issue. |
| `supportOneDialer`, `supportIntro`, `supportThanksTitle`, `rateOnPlay`, `shareApp`, `shareAppText`, `leaveATip`, `tipSmall`, `tipMedium`, `tipLarge`, `tipsLoading`, `tipsUnavailable`, `tipThanks`, `tipPending`, `tipFailed` | Settings › Support One Dialer (Google Play tips, and free ways to help); `supportIntro` says calls, contacts and call history never leave the phone and tips unlock nothing (not "no tracking": crash and usage reports are sent), which must stay accurate. |
| `community`, `joinDiscord`, `joinDiscordSubtitle` | Help & feedback › Community, in all five languages: the Discord row and why to join. Italian and German keep "Community" as the header. |
| `feedbackBugBody` | Send feedback › Report a problem: the questions filled into the email, in all five languages. Keep them short and plain; each line is a question the person answers underneath. de uses du, tr siz. |
| `ringPopupOff*`, `xiaomiPopupsOff*`, `xiaomiPopupsAsk` | Settings › Needs attention and the start-up prompt, in all five languages: `xiaomiPopupsAsk` quotes Xiaomi's Other permissions rows (Show on Lock screen, Display pop-up windows while running in the background), which must match MIUI/HyperOS's own names in each language. |
| `answerInBanner`, `answerInBannerSubtitle` | Settings › Incoming calls (vivo, and OPPO/OnePlus on Android 16), in all five languages: "banner" must match the Banner option above it (`banner`), and the subtitle covers both vivo's island and ColorOS's Live Alerts without naming either. |
| `reorderFavourites` | Contacts ⋮ menu row and its page title: puts the starred contacts in your own order; use the same word for favourites as `addToFavourites`. |
| `couldNotDeleteContacts` | Contacts › delete: the toast when Android refuses to delete the selected contacts. Same wording as `couldNotDeleteCalls`, with contacts. |
| `lagSuggestMessage`, `reduce` | The one-time question when One Dialer lags at Full effects on a slower phone (title is `reduceVisualEffects`); the path must match `settings` › `displayAndEffects`. de uses du, tr siz. |
| `sectionBlocking`, `androidSettings`, and the Settings main page summaries `incomingCallsSubtitle`, `answerButtonsSubtitle`, `answerEndCallsSubtitle`, `quickCallingSubtitle`, `keypadSettingsSubtitle`, `backUpRestoreSubtitle`, `callRecordingSubtitle`, `blockAndFilterSubtitle`, `contactsSettingsSubtitle`, `androidSettingsSubtitle` | Settings: "Privacy and blocking" now only names the group in search results; "Android settings" opens shortcuts to the phone's own screens and should read the way each language names the system Settings app; the summaries list what is on each page and should stay about one line. |
| Settings subpages, shortened: `incomingFootnote`, `answerInBannerSubtitle`, `systemFlashSubtitle`, `hideContactNumbersSubtitle`, `callScreenDetailsSubtitle`, `speakerDefaultSubtitle`, `splashIconSubtitle`, `navBarGlassSubtitle`, `appLockCalls`, `vipRingSubtitle`, `vipDndHint`, `restoreBackupSubtitle`, `backupFootnote`, `joinDiscordSubtitle`, `blocklistSubtitle`, `allowlistSubtitle`, `autoAnswer`, `autoAnswerSubtitle`, `vibrateAnswerEnd`, `displaySizeApp`, `displaySizeNavBar` | Rewritten as one short line each. `appLockCalls` and `backupFootnote` must stay accurate (calls ring while locked; what a backup holds, photos included). |

## Arabic

Contributed by goalene24-sudo (issue #263, December 2026) for One Dialer's `app_ar.arb` and `values-ar/strings.xml`, then brought up to date and extended to One Recorder by the maintainer, not by a native speaker. The layout stays left to right except Settings and the pages opened from it, which mirror: also check that Arabic text reads well in the left-to-right screens. Check in this order:

| Key | Why |
| --- | --- |
| `setupDisclosure`, `reportLagMessage` | Google Play prominent disclosure and what a lag report sends: must match the privacy policy and Android's Arabic permission names. |
| One Recorder: every string (`companion/.../values-ar`), first `consent_*` and `setup_consent` | Translated without the contributor. Legal wording about recording consent; the setup steps name Android's Developer options rows (خيارات المطوّر، تصحيح الأخطاء اللاسلكي، رقم الإصدار، إقران الجهاز باستخدام رمز الإقران) and ColorOS's switches, which must match Arabic Android. |
| Not from the contributor: `appLock*`, `lockAfter*`, `lockImmediately`, `appLocked`, `appLockedHint`, `unlock*`, `privacySecurity*`, `privateVault*`, `moveToVault*`, `movedToVault`, `moveOutOfVault`, `movedOutOfVault`, `couldNotOpenVault`, `deleteFromVaultMessage`, `vaultEmpty`, `vaultCalls`, `vaultImport`, `vaultExportMessage`, `vaultUninstallNote`, `move` | App lock and Private vault (الخزنة الخاصة). The vault, export and uninstall notes must stay exact. |
| Not from the contributor: `keypadLatinLetters`, `couldNotDeleteContacts`, `reorderFavourites`, `swapVideos`, `whenToAnnounce`, `announceOn*`, `answerInBanner*`, `callButtonLabels*`, `callScreenDetails*`, `proximitySensor*`, `ringPopupOff*`, `xiaomiPopups*`, `supportThanksTitle`, `rateOnPlay`, `shareApp*`, `lagSuggestMessage`, `reduce`, `feedbackBugBody`, `joinDiscord*`, `androidSettings*`, `callRecordingSubtitle`, `blockAndFilterSubtitle`, `contactsSettingsSubtitle`, `simpleKeypad`, `keypadStyle*`, `private_contact` (`values-ar`) | Added to English after the contribution. `xiaomiPopupsAsk` quotes MIUI/HyperOS's Arabic Other permissions rows. |
| Retranslated because the English changed: `incomingFootnote`, `systemFlashSubtitle`, `hideContactNumbersSubtitle`, `vibrateAnswerEnd`, `autoAnswer*`, `speakerDefaultSubtitle`, `displaySizeApp`, `displaySizeNavBar`, `splashIconSubtitle`, `navBarGlassSubtitle`, `answerButtonsSubtitle`, `incomingCallsSubtitle`, `answerEndCallsSubtitle`, `sectionBlocking`, `backUpRestoreSubtitle`, `restoreBackupSubtitle`, `backupFootnote`, `vipRingSubtitle`, `vipDndHint`, `quickCallingSubtitle`, `keypadSettingsSubtitle`, `blocklistSubtitle`, `allowlistSubtitle` | Short one-line rewrites; `backupFootnote` must stay accurate. |
| Keypad letters (`keyLetters` in `lib/features/keypad/t9.dart`) | The keys print ETSI ES 202 130's Arabic layout (2 ب ت ث، 3 ا ء، 4 س ش ص ض، 5 د ذ ر ز، 6 ج ح خ، 7 ن ه و ي، 8 ف ق ك ل م، 9 ط ظ ع غ). Check it matches the phones Arabic speakers know. |
| Plurals (`deleteCallsTitle`, `contactsCount`, `missed_calls`...) | zero/one/two/few/many/other; 3–10 take a plural noun, 11–99 a singular one. |

## French

Contributed by C.caillat (cedriccaillat-jpg, issue #282, December 2026) for One Dialer's `app_fr.arb` and `values-fr/strings.xml`, then brought up to date by the maintainer, not by a native speaker. Its short labels match AOSP Dialer and Contacts' French. Check in this order:

| Key | Why |
| --- | --- |
| `setupDisclosure`, `reportLagMessage`, `supportIntro` | Google Play prominent disclosure, what a lag report sends, and what Support says about data: must match the privacy policy and Android's French permission names. `supportIntro` was rewritten for the current English. |
| Not from the contributor: `appLock*`, `lockAfter*`, `lockImmediately`, `appLocked`, `appLockedHint`, `unlock*`, `privacySecurity*`, `privateVault*`, `moveToVault*`, `movedToVault`, `moveOutOfVault`, `movedOutOfVault`, `couldNotOpenVault`, `deleteFromVaultMessage`, `vaultEmpty`, `vaultCalls`, `vaultImport`, `vaultExportMessage`, `vaultUninstallNote`, `move` | App lock (Verrouillage de l'app) and Private vault (Coffre privé). The vault, export and uninstall notes must stay exact. |
| Not from the contributor: `keypadLatinLetters`, `couldNotDeleteContacts`, `reorderFavourites`, `swapVideos`, `whenToAnnounce`, `announceOn*`, `answerInBanner*`, `callButtonLabels*`, `callScreenDetails*`, `proximitySensor*`, `ringPopupOff*`, `xiaomiPopups*`, `supportThanksTitle`, `rateOnPlay`, `shareApp*`, `lagSuggestMessage`, `reduce`, `feedbackBugBody`, `joinDiscord*`, `androidSettings*`, `callRecordingSubtitle`, `blockAndFilterSubtitle`, `contactsSettingsSubtitle`, `simpleKeypad`, `keypadStyle*`, `private_contact`, `tts_language` (`values-fr`) | Added to English after the contribution. `xiaomiPopupsAsk` quotes MIUI/HyperOS's French Other permissions rows (Autres autorisations). |
| Retranslated because the English changed: `incomingFootnote`, `systemFlashSubtitle`, `hideContactNumbersSubtitle`, `vibrateAnswerEnd`, `autoAnswer*`, `speakerDefaultSubtitle`, `displaySizeApp`, `displaySizeNavBar`, `splashIconSubtitle`, `navBarGlassSubtitle`, `answerButtonsSubtitle`, `incomingCallsSubtitle`, `answerEndCallsSubtitle`, `sectionBlocking`, `backUpRestoreSubtitle`, `restoreBackupSubtitle`, `backupFootnote`, `vipRingSubtitle`, `vipDndHint`, `quickCallingSubtitle`, `keypadSettingsSubtitle`, `blocklistSubtitle`, `allowlistSubtitle` | Short one-line rewrites; the Settings summaries were shortened to fit one line. `backupFootnote` must stay accurate. |
| `quick_replies` (`values-fr`) | Android's own French quick responses (AOSP Telecomm), not the contributor's. |

## Arabic (website)

`site/i18n/ar.ts`, Modern Standard Arabic, written to the app terms of the contributed `app_ar.arb` (issue #263), not yet checked by a native speaker. The site reads right to left in Arabic. Check in this order:

| Key | Why |
| --- | --- |
| `safety`, `meta.safety*`, `footer.safety`, the FAQ's "هل One Dialer آمن؟", the "ask-ai" section | The safety page. Claims about permissions and data must stay exact and match the privacy policy; check Android's Arabic Settings path (الإعدادات › التطبيقات › One Dialer › الأذونات) and Play's Arabic name for "Data safety" (أمان البيانات). The AI prompt should read like something a person would type; keep its file paths and the link exactly as they are. |
| `recorder.sections` privacy and legal ("إشعار قانوني"), `recorder.cons` | Legal wording about recording consent. |
| `recorder.sections` both, trouble | Name Android's Developer options rows (خيارات المطور، تصحيح الأخطاء اللاسلكي، رقم الإصدار، إقران الجهاز باستخدام رمز الاقتران) and One Recorder's own labels (جاهز، بدء، اقتران تلقائي); they must match Android's Arabic Settings and One Recorder's `values-ar`. |
| `stage.headline` ("مكالمات من زجاج.") and `screens` titles | Giant words on the first screen; "Calls, in glass." rendered as "calls made of glass". |
| `levels` (كاملة، مخففة، متوقفة) | Settings › Reduce visual effects levels; should match the app's own Arabic labels. |
| `join.group.text`, `join.tester.text` | Quote Google Groups' and Play's Arabic buttons («الانضمام إلى المجموعة»، «أصبح مختبِراً»); check what those pages really say in Arabic. |

## French (website)

`site/i18n/fr.ts`, written to the app terms of the contributed `app_fr.arb` (C.caillat, issue #282), not yet checked by a native speaker. Check in this order:

| Key | Why |
| --- | --- |
| `safety`, `meta.safety*`, `footer.safety`, the FAQ's "One Dialer est-il sûr ?", the "ask-ai" section | The safety page. Claims about permissions and data must stay exact and match the privacy policy; check Android's French Settings path (Paramètres › Applications › One Dialer › Autorisations) and Play's French name for "Data safety" (Sécurité des données). The AI prompt should read like something a person would type; keep its file paths and the link exactly as they are. |
| `recorder.sections` privacy and legal ("Mentions légales"), `recorder.cons` | Legal wording about recording consent. |
| `recorder.sections` both, trouble | Name Android's Developer options rows (Options pour les développeurs, Débogage sans fil, Numéro de build, Associer l'appareil avec un code d'association, Infos sur l'appli › Autoriser les paramètres restreints) and One Recorder's own labels (Enregistrer les deux voix, Prêt, Démarrer, Associer automatiquement, Saisir le code, Batterie : sans restriction); they must match Android's French Settings and One Recorder's `values-fr`. |
| `stage.headline` ("Les appels, en verre.") and `screens` titles | Giant words on the first screen. |
| `join.group.text`, `join.tester.text`, `faq` "Quitter le programme" | Quote Google Groups' and Play's French buttons (Rejoindre le groupe, Devenir testeur, Télécharger sur Google Play); check what those pages really say in French. |

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get languageName => 'Français';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get dismiss => 'Fermer';

  @override
  String get dismissMenu => 'Fermer le menu';

  @override
  String get share => 'Partager';

  @override
  String get more => 'Autre';

  @override
  String get back => 'Retour';

  @override
  String get soon => 'Bientôt';

  @override
  String get all => 'Tous';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get deselectAll => 'Tout désélectionner';

  @override
  String get selectItems => 'Sélectionner des éléments';

  @override
  String get search => 'Rechercher';

  @override
  String get searchContacts => 'Rechercher des contacts';

  @override
  String get clear => 'Effacer';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get searchByVoice => 'Recherche vocale';

  @override
  String get scrollToTop => 'Haut de page';

  @override
  String dateWheelDay(String day) {
    return 'Jour $day';
  }

  @override
  String dateWheelYear(String year) {
    return 'Année $year';
  }

  @override
  String get navCalls => 'Appels';

  @override
  String get navContacts => 'Contacts';

  @override
  String get returnToCall => 'Revenir à l\'appel';

  @override
  String get createContact => 'Créer un contact';

  @override
  String get showKeypad => 'Afficher le clavier';

  @override
  String get settingsLanguageHeader => 'Langue';

  @override
  String get settingsAppLanguage => 'Langue de l\'app';

  @override
  String get settingsAppLanguageSubtitle => 'Ne change que cette app';

  @override
  String get settingsLanguageSystem => 'Comme le téléphone';

  @override
  String get settingsAndroidLanguage => 'Paramètres de langue d\'Android';

  @override
  String get settingsAndroidLanguageSubtitle =>
      'Choisir la langue dans les paramètres d\'Android';

  @override
  String get keypadLatinLetters => 'Afficher ABC sur le clavier';

  @override
  String get call => 'Appeler';

  @override
  String get message => 'Message';

  @override
  String get add => 'Ajouter';

  @override
  String get block => 'Bloquer';

  @override
  String get unblock => 'Débloquer';

  @override
  String get settings => 'Paramètres';

  @override
  String get notes => 'Notes';

  @override
  String get moreOptions => 'Plus d\'options';

  @override
  String get voicemail => 'Messagerie vocale';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get yesterday => 'Hier';

  @override
  String durationHoursMinutes(String hours, String minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationMinutesSeconds(String minutes, String seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String durationSeconds(String seconds) {
    return '$seconds s';
  }

  @override
  String get privateNumber => 'Numéro privé';

  @override
  String appVideo(String app) {
    return 'Vidéo $app';
  }

  @override
  String videoCallOnApp(String app) {
    return 'Appel vidéo sur $app';
  }

  @override
  String callOnApp(String app) {
    return 'Appeler sur $app';
  }

  @override
  String get callTypeOutgoing => 'Appel sortant';

  @override
  String get callTypeMissed => 'Appel manqué';

  @override
  String get callTypeRejected => 'Appel refusé';

  @override
  String get callTypeBlocked => 'Appel bloqué';

  @override
  String get callTypeVoicemail => 'Messagerie vocale';

  @override
  String get callNotConnected => '(Non connecté)';

  @override
  String get callTypeIncoming => 'Appel entrant';

  @override
  String get speedDialNoNumber => 'Aucun numéro de numérotation rapide';

  @override
  String speedDialAssignPrompt(String digit) {
    return 'Attribuer un contact à la touche $digit ?';
  }

  @override
  String get assign => 'Attribuer';

  @override
  String get couldNotPlaceCall => 'Impossible de passer l\'appel';

  @override
  String get keypadNumberEmpty => 'Numéro, vide. Appui long pour coller';

  @override
  String keypadNumber(String number) {
    return 'Numéro $number';
  }

  @override
  String get keypadZeroHint => '0, appui long pour le signe plus';

  @override
  String get keypadVoicemailHint => '1, appui long pour la messagerie';

  @override
  String keypadDigitHint(String digit) {
    return '$digit, appui long pour la numérotation rapide';
  }

  @override
  String get hideKeypad => 'Masquer le clavier';

  @override
  String callWithSim(String slot, String sim) {
    return 'Appeler avec la SIM $slot, $sim';
  }

  @override
  String get keypadDeleteHint => 'Supprimer, appui long pour tout effacer';

  @override
  String get addPause => 'Ajouter une pause de 2 s';

  @override
  String get addWait => 'Ajouter une attente';

  @override
  String get sendMessage => 'Envoyer un message';

  @override
  String get speedDialNumbers => 'Numéros de numérotation rapide';

  @override
  String speedDialKey(String digit) {
    return 'Numérotation rapide $digit';
  }

  @override
  String get speedDial => 'Numérotation rapide';

  @override
  String get speedDialAssignContacts => 'Associer des contacts';

  @override
  String speedDialRemoved(String name, String digit) {
    return '$name retiré de la touche $digit';
  }

  @override
  String get callLogs => 'Journal d\'appels';

  @override
  String get deleteCallHistory => 'Supprimer l\'historique des appels';

  @override
  String deleteCallsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count appels ?',
      one: 'Supprimer l\'appel ?',
    );
    return '$_temp0';
  }

  @override
  String get deleteCallsMessage =>
      'L\'historique d\'appels sélectionné sera supprimé de ce téléphone.';

  @override
  String get couldNotDeleteCalls =>
      'Impossible de supprimer l\'historique des appels. Réessayez.';

  @override
  String get couldNotDeleteContacts =>
      'Impossible de supprimer les contacts. Réessayez.';

  @override
  String get showAllCalls => 'Afficher tous les appels';

  @override
  String get showAppCallsOnly => 'Afficher seulement les appels d\'apps';

  @override
  String get showBlockedCalls => 'Afficher les appels bloqués';

  @override
  String get hideBlockedCalls => 'Masquer les appels bloqués';

  @override
  String blockNumberTitle(String number) {
    return 'Bloquer $number ?';
  }

  @override
  String blockNumbersTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bloquer $count numéros ?',
      one: 'Bloquer 1 numéro ?',
    );
    return '$_temp0';
  }

  @override
  String get blockNumbersMessage =>
      'Vous ne recevrez plus d\'appels des numéros bloqués.';

  @override
  String selectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '1 sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get recentsSetDefaultMessage =>
      'Définissez One Dialer comme app Téléphone par défaut pour voir les appels récents';

  @override
  String get setAsDefault => 'Définir par défaut';

  @override
  String get recentsNoAppCalls => 'Aucun appel d\'app';

  @override
  String get recentsNoRecentCalls => 'Aucun appel récent';

  @override
  String get recentsNoMissedCalls => 'Aucun appel manqué';

  @override
  String get recentsFilterMissed => 'Manqués';

  @override
  String get addToContacts => 'Ajouter aux contacts';

  @override
  String get callDetails => 'Détails de l\'appel';

  @override
  String contactLabel(String label) {
    String _temp0 = intl.Intl.selectLogic(label, {
      'mobile': 'Mobile',
      'home': 'Domicile',
      'work': 'Travail',
      'workMobile': 'Mobile pro',
      'main': 'Principal',
      'phone': 'Téléphone',
      'faxHome': 'Fax domicile',
      'faxWork': 'Fax travail',
      'faxOther': 'Autre fax',
      'pager': 'Bipeur',
      'workPager': 'Bipeur pro',
      'school': 'École',
      'car': 'Voiture',
      'companyMain': 'Principal entreprise',
      'callback': 'Rappel',
      'assistant': 'Assistant',
      'birthday': 'Anniversaire',
      'anniversary': 'Fête',
      'homepage': 'Page d\'accueil',
      'blog': 'Blog',
      'profile': 'Profil',
      'brother': 'Frère',
      'sister': 'Sœur',
      'child': 'Enfant',
      'father': 'Père',
      'mother': 'Mère',
      'parent': 'Parent',
      'friend': 'Ami',
      'manager': 'Responsable',
      'partner': 'Partenaire',
      'relative': 'Membre de la famille',
      'spouse': 'Conjoint',
      'domesticPartner': 'Concubin',
      'referredBy': 'Recommandé par',
      'other': 'Autre',
    });
    return '$_temp0';
  }

  @override
  String addressLabel(String label) {
    return 'Adresse ($label)';
  }

  @override
  String get accountSamsung => 'Compte Samsung';

  @override
  String get accountSimServiceNumbers => 'Numéros de service SIM';

  @override
  String get accountSimCard => 'Carte SIM';

  @override
  String get accountThisDevice => 'Cet appareil';

  @override
  String contactsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts',
      one: '1 contact',
    );
    return '$_temp0';
  }

  @override
  String get justOnce => 'Une seule fois';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get edit => 'Modifier';

  @override
  String get video => 'Vidéo';

  @override
  String get videoCallMark => 'Appel vidéo';

  @override
  String get wifiCallMark => 'Appel Wi-Fi';

  @override
  String get volteCall => 'Appel VoLTE';

  @override
  String get vonrCall => 'Appel vocal 5G';

  @override
  String get remove => 'Retirer';

  @override
  String get custom => 'Personnalisé';

  @override
  String get allow => 'Autoriser';

  @override
  String get select => 'Sélectionner';

  @override
  String get merge => 'Fusionner';

  @override
  String get import => 'Importer';

  @override
  String get qrScanHint =>
      'Scannez avec l\'appareil photo d\'un téléphone pour ajouter ce contact';

  @override
  String deleteContactTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get deleteContactMessage =>
      'Ce contact sera supprimé de ce téléphone et de ses comptes.';

  @override
  String get shareVcf => 'Fichier vCard (VCF)';

  @override
  String get shareText => 'Texte';

  @override
  String get qrCode => 'Code QR';

  @override
  String get blockContact => 'Bloquer le contact';

  @override
  String get unblockContact => 'Débloquer le contact';

  @override
  String get askEveryTime => 'Toujours demander';

  @override
  String get contactNotFound => 'Contact introuvable';

  @override
  String get addToFavourites => 'Ajouter aux favoris';

  @override
  String get removeFromFavourites => 'Retirer des favoris';

  @override
  String get defaultNumber => 'Par défaut';

  @override
  String get ringtone => 'Sonnerie';

  @override
  String get organization => 'Travail';

  @override
  String get website => 'Site web';

  @override
  String get simForCalls => 'SIM pour les appels';

  @override
  String get storageLocations => 'Emplacements de stockage';

  @override
  String get viewAll => 'Tout afficher';

  @override
  String get selectContact => 'Sélectionner un contact';

  @override
  String get noMatchingContacts => 'Aucun contact correspondant';

  @override
  String get noCallsWithContact =>
      'Aucun appel avec ce contact pour l\'instant';

  @override
  String get unlink => 'Dissocier';

  @override
  String get unlinkAll => 'Tout dissocier';

  @override
  String deleteContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count contacts ?',
      one: 'Supprimer le contact ?',
    );
    return '$_temp0';
  }

  @override
  String get deleteContactsMessage =>
      'Ils seront supprimés de ce téléphone et de leurs comptes.';

  @override
  String get manageContacts => 'Gérer les contacts';

  @override
  String get reorderFavourites => 'Réorganiser les favoris';

  @override
  String get contactsAccessMessage =>
      'Autorisez l\'accès aux contacts pour les voir ici et afficher les noms lors des appels';

  @override
  String get alphabetIndex => 'Index alphabétique';

  @override
  String get createNewContact => 'Créer un nouveau contact';

  @override
  String get updateExistingContact => 'Modifier un contact existant';

  @override
  String get customLabel => 'Libellé personnalisé';

  @override
  String get noContactsToExport => 'Aucun contact à exporter';

  @override
  String get couldNotOpenFile => 'Impossible d\'ouvrir le fichier';

  @override
  String get noContactsInFile => 'Aucun contact dans ce fichier';

  @override
  String importContactsTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count contacts ?',
      one: 'Importer 1 contact ?',
    );
    return '$_temp0';
  }

  @override
  String importContactsMessage(String account) {
    return 'Ils seront enregistrés dans $account.';
  }

  @override
  String contactsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts importés',
      one: 'Contact importé',
    );
    return '$_temp0';
  }

  @override
  String get couldNotImportContacts => 'Impossible d\'importer ces contacts';

  @override
  String get showContactPhotos => 'Afficher la photo de profil du contact';

  @override
  String get onlyContactsWithNumbers =>
      'Afficher uniquement les contacts avec numéros';

  @override
  String get contactsToDisplay => 'Contacts à afficher';

  @override
  String get sortBy => 'Trier par';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get nameFormat => 'Format du nom';

  @override
  String get firstNameFirst => 'Prénom en premier';

  @override
  String get lastNameFirst => 'Nom en premier';

  @override
  String get defaultSaveLocation => 'Emplacement d\'enregistrement par défaut';

  @override
  String get phoneDefault => 'Défaut du téléphone';

  @override
  String get importContacts => 'Importer des contacts';

  @override
  String get fromVcf => 'Depuis un fichier .vcf';

  @override
  String get exportContacts => 'Exporter les contacts';

  @override
  String get asVcf => 'En fichier .vcf';

  @override
  String get simContacts => 'Contacts de carte SIM';

  @override
  String get mergeDuplicates => 'Fusionner les contacts en double';

  @override
  String get simReadError => 'Impossible de lire la SIM';

  @override
  String get simReading => 'Lecture de la SIM…';

  @override
  String get simEmpty => 'Aucun contact sur la SIM';

  @override
  String get allSavedInContacts => 'Tous enregistrés dans Contacts';

  @override
  String importToContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importer $count dans Contacts',
    );
    return '$_temp0';
  }

  @override
  String mergeGroupTitle(String count) {
    return 'Fusionner $count contacts ?';
  }

  @override
  String mergeGroupMessage(String name) {
    return 'Ils deviendront un seul contact nommé $name, avec tous leurs numéros et détails.';
  }

  @override
  String contactsMerged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contacts fusionnés',
      one: 'Contacts fusionnés',
    );
    return '$_temp0';
  }

  @override
  String get couldNotMergeContacts => 'Impossible de fusionner ces contacts';

  @override
  String get noDuplicateContacts => 'Aucun contact en double';

  @override
  String get recentSearches => 'Recherches récentes';

  @override
  String get clearAll => 'Tout effacer';

  @override
  String get noResultsFound => 'Aucun résultat';

  @override
  String foundCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trouvés',
      one: '1 trouvé',
    );
    return '$_temp0';
  }

  @override
  String removeItem(String item) {
    return 'Retirer $item';
  }

  @override
  String get done => 'OK';

  @override
  String get discard => 'Ignorer';

  @override
  String get change => 'Changer';

  @override
  String get contactReadOnly =>
      'Le compte de ce contact est en lecture seule, il ne peut pas être modifié ici';

  @override
  String get couldNotSaveContact => 'Impossible d\'enregistrer le contact';

  @override
  String alreadySavedAs(String number, String name) {
    return '$number est déjà enregistré sous $name.';
  }

  @override
  String alreadyInContacts(String name) {
    return '$name est déjà dans vos contacts.';
  }

  @override
  String get alreadyInContactsTitle => 'Déjà dans les contacts';

  @override
  String saveAnotherAnyway(String duplicate) {
    return '$duplicate Enregistrer quand même un autre contact ?';
  }

  @override
  String get saveAnyway => 'Enregistrer quand même';

  @override
  String get saveOrDiscard => 'Enregistrer les modifications ?';

  @override
  String get couldNotLoadContactRetry =>
      'Impossible de charger le contact. Réessayer';

  @override
  String get email => 'E-mail';

  @override
  String get addEmail => 'Ajouter un e-mail';

  @override
  String get addWebsite => 'Ajouter un site web';

  @override
  String get relationships => 'Relations';

  @override
  String get addRelationship => 'Ajouter une relation';

  @override
  String get showLess => 'Afficher moins';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get newContact => 'Nouveau contact';

  @override
  String get addToExistingContact => 'Ajouter à un contact existant';

  @override
  String get editContact => 'Modifier le contact';

  @override
  String get couldNotLoadAccounts => 'Impossible de charger les comptes';

  @override
  String get loadingAccounts => 'Chargement des comptes…';

  @override
  String saveToAccount(String account) {
    return 'Enregistrer dans $account';
  }

  @override
  String get profilePicture => 'Photo de profil';

  @override
  String get camera => 'Appareil photo';

  @override
  String get selectPhotos => 'Choisir des photos';

  @override
  String get deleteProfilePicture => 'Supprimer la photo de profil';

  @override
  String get couldNotOpenCamera => 'Impossible d\'ouvrir l\'appareil photo';

  @override
  String get couldNotOpenApp => 'Impossible d\'ouvrir l\'app';

  @override
  String get followSystem => 'Suivre le système';

  @override
  String get customRingtone => 'Sonnerie personnalisée';

  @override
  String get fromFollowingAccount => 'Depuis le compte suivant';

  @override
  String get fewerNameFields => 'Moins de champs de nom';

  @override
  String get moreNameFields => 'Plus de champs de nom';

  @override
  String get namePrefix => 'Préfixe du nom';

  @override
  String get middleName => '2e prénom';

  @override
  String get nameSuffix => 'Suffixe du nom';

  @override
  String get name => 'Nom';

  @override
  String get number => 'Numéro';

  @override
  String get workInfo => 'Infos professionnelles';

  @override
  String get company => 'Entreprise';

  @override
  String get jobTitle => 'Poste';

  @override
  String get department => 'Service';

  @override
  String get address => 'Adresse';

  @override
  String get street => 'Rue';

  @override
  String get city => 'Ville';

  @override
  String get stateProvince => 'Région';

  @override
  String get postalCode => 'Code postal';

  @override
  String get country => 'Pays';

  @override
  String get addAddress => 'Ajouter une adresse';

  @override
  String get importantDate => 'Date importante';

  @override
  String get importantDates => 'Dates importantes';

  @override
  String get addImportantDate => 'Ajouter une date importante';

  @override
  String get noGroupsInAccount => 'Aucun groupe dans ce compte';

  @override
  String get groups => 'Groupes';

  @override
  String get enterNumber => 'Saisir un numéro';

  @override
  String get chooseFromContacts => 'Choisir dans Contacts';

  @override
  String get blockingNeedsScreeningRole =>
      'Définissez One Dialer comme app d\'identification et anti-spam pour bloquer ces appels';

  @override
  String get phoneNumber => 'Numéro de téléphone';

  @override
  String get blockAndFilter => 'Bloquer et filtrer';

  @override
  String get blockingPaused => 'Les règles de blocage sont en pause';

  @override
  String get blockingPausedSubtitle =>
      'Une autre app filtre vos appels. Appuyez pour laisser One Dialer les filtrer.';

  @override
  String get blockUnknown => 'Bloquer les numéros inconnus/masqués';

  @override
  String get blockUnknownSubtitle => 'Les appelants qui masquent leur numéro';

  @override
  String get blockNonContacts => 'Bloquer les numéros absents des contacts';

  @override
  String get blockNonContactsSubtitle =>
      'Seuls vos contacts peuvent vous appeler';

  @override
  String get blockedNumbers => 'Numéros bloqués';

  @override
  String get blockedCalls => 'Appels bloqués';

  @override
  String get addCall => 'Ajouter un appel';

  @override
  String get note => 'Note';

  @override
  String get editNote => 'Modifier la note';

  @override
  String get videoCall => 'Appel vidéo (Meet)';

  @override
  String get switchToVideoCall => 'Passer en appel vidéo';

  @override
  String get carrierVideo => 'Appel vidéo opérateur';

  @override
  String get cameraNeeded =>
      'Autorisez l\'appareil photo pour les appels vidéo';

  @override
  String get answerAsVoice => 'Répondre en appel vocal';

  @override
  String get videoRequest => 'Passer en appel vidéo ?';

  @override
  String get accept => 'Accepter';

  @override
  String get switchToVoice => 'Passer en appel vocal';

  @override
  String get cameraOff => 'Désactiver l\'appareil photo';

  @override
  String get cameraOn => 'Activer l\'appareil photo';

  @override
  String get flipCamera => 'Changer de caméra';

  @override
  String get swapVideos => 'Inverser les vidéos';

  @override
  String get incomingVideo => 'Appel vidéo';

  @override
  String get incomingVideoCall => 'Appel vidéo entrant';

  @override
  String get videoUnavailable => 'Appel vidéo indisponible';

  @override
  String get networkUnreachable => 'Réseau injoignable';

  @override
  String get networkBusy => 'Le réseau est occupé';

  @override
  String get noService => 'Pas de service';

  @override
  String get voiceCall => 'Appel vocal';

  @override
  String get mute => 'Muet';

  @override
  String get hold => 'En attente';

  @override
  String get resume => 'Reprendre';

  @override
  String get headset => 'Écouteurs';

  @override
  String get speaker => 'Haut-parleur';

  @override
  String get audioPhone => 'Téléphone';

  @override
  String get wiredHeadset => 'Écouteurs filaires';

  @override
  String get endCall => 'Terminer l\'appel';

  @override
  String get end => 'Fin';

  @override
  String get dialPad => 'Clavier';

  @override
  String get callNote => 'Note d\'appel';

  @override
  String get callNoteHint => 'Écrivez quelque chose à retenir de cet appel';

  @override
  String get conferenceCall => 'Conférence téléphonique';

  @override
  String get unknown => 'Inconnu';

  @override
  String get lineBusy => 'Ligne occupée';

  @override
  String get callDeclined => 'Appel refusé';

  @override
  String get callCancelled => 'Appel annulé';

  @override
  String get callFailed => 'Échec de l\'appel';

  @override
  String get callEnded => 'Appel terminé';

  @override
  String get connected => 'Connecté';

  @override
  String get calling => 'Appel sortant';

  @override
  String get onHold => 'En attente';

  @override
  String get phoneCall => 'Appel téléphonique';

  @override
  String get hdCall => 'Appel HD';

  @override
  String switchToOnHold(String name) {
    return 'Basculer vers $name, en attente';
  }

  @override
  String get switchCall => 'Basculer';

  @override
  String get declineWithSms => 'Réponse SMS';

  @override
  String get answer => 'Répondre';

  @override
  String get decline => 'Refuser';

  @override
  String get answerVerb => 'répondre';

  @override
  String get declineVerb => 'refuser';

  @override
  String swipeUpDownHint(String up, String down) {
    return 'Balayez vers le haut pour $up, vers le bas pour $down';
  }

  @override
  String swipeUpHint(String action) {
    return 'Balayez vers le haut pour $action';
  }

  @override
  String get effectsFull => 'Effets complets';

  @override
  String get effectsReduced => 'Effets réduits';

  @override
  String get effectsOff => 'Effets désactivés';

  @override
  String get off => 'Désactivé';

  @override
  String get always => 'Toujours';

  @override
  String get whenToAnnounce => 'Quand annoncer';

  @override
  String get announceOnBluetooth => 'Avec un appareil Bluetooth connecté';

  @override
  String get announceOnHeadphones => 'Avec des écouteurs branchés';

  @override
  String get incomingCallReminders => 'Appels entrants';

  @override
  String get incomingFootnote =>
      'Seulement pour les appels reçus quand le téléphone est déverrouillé.';

  @override
  String get banner => 'Bannière';

  @override
  String get answerInBanner => 'Garder les appels décrochés dans la bannière';

  @override
  String get answerInBannerSubtitle =>
      'Garder l\'appel en petit en haut de l\'écran';

  @override
  String get fullScreen => 'Plein écran';

  @override
  String get announceCalls => 'Annoncer les appels entrants';

  @override
  String get announceCallsSubtitle =>
      'Prononce le nom de l\'appelant pendant la sonnerie';

  @override
  String get flashOnCall => 'Notification flash';

  @override
  String get flashOnCallSubtitle =>
      'Fait clignoter le flash pendant la sonnerie d\'un appel';

  @override
  String get systemFlash => 'Le téléphone a déjà sa propre notification flash';

  @override
  String get systemFlashSubtitle =>
      'Désactivez-en une, sinon les deux clignotent. Voir Notifications ou Accessibilité';

  @override
  String get swipeUpToAnswer => 'Balayez vers le haut pour répondre';

  @override
  String get swipeDownToAnswer => 'Balayez vers le bas pour répondre';

  @override
  String get answerButtons => 'Écran d\'appel';

  @override
  String get twoButtons => '2 boutons';

  @override
  String get oneButton => '1 bouton';

  @override
  String get answerCall => 'Répondre à l\'appel';

  @override
  String get callScreenEffects => 'Effets de l\'écran d\'appel';

  @override
  String get callScreenEffectsSubtitle => 'Verre et halo sur l\'écran d\'appel';

  @override
  String get callScreenAnimations => 'Animations de l\'écran d\'appel';

  @override
  String get callScreenAnimationsSubtitle =>
      'Mouvement quand l\'écran d\'appel s\'ouvre, répond et change';

  @override
  String get hideContactNumbers => 'Masquer les numéros des contacts';

  @override
  String get hideContactNumbersSubtitle =>
      'Contacts enregistrés affichés par nom uniquement, aussi dans Appels';

  @override
  String get callButtonLabels => 'Afficher le nom des boutons';

  @override
  String get callButtonLabelsSubtitle =>
      'Texte sous les boutons de l\'écran d\'appel';

  @override
  String get callScreenDetails => 'Afficher les détails de l\'appel';

  @override
  String get callScreenDetailsSubtitle => 'État, pays, HD et carte SIM';

  @override
  String get proximitySensor => 'Capteur de proximité';

  @override
  String get proximitySensorSubtitle =>
      'Éteint l\'écran quand le téléphone est à votre oreille';

  @override
  String get callerPhoto => 'Photo de l\'appelant';

  @override
  String get callerPhotoSubtitle =>
      'Position de la photo du contact sur l\'écran d\'appel';

  @override
  String get callerPhotoSide => 'À côté du nom';

  @override
  String get callerPhotoStacked => 'Au-dessus du nom';

  @override
  String secondsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondes',
      one: '1 seconde',
    );
    return '$_temp0';
  }

  @override
  String get answerEndCalls => 'Réponse et fin d\'appel';

  @override
  String get vibrateAnswerEnd =>
      'Vibrer quand un appel est décroché ou se termine';

  @override
  String get autoAnswer => 'Réponse auto avec des écouteurs';

  @override
  String get autoAnswerSubtitle => 'Bluetooth ou filaires';

  @override
  String get autoAnswerDelay => 'Délai de réponse automatique';

  @override
  String get replyWithSms => 'Répondre par SMS';

  @override
  String get speakerDefault => 'Haut-parleur par défaut pour les appels';

  @override
  String get speakerDefaultSubtitle =>
      'Pas avec des écouteurs ou le Bluetooth connectés';

  @override
  String get quickDeclineMessage => 'Message de refus rapide';

  @override
  String get quickDeclineMessages => 'Messages de refus rapide';

  @override
  String get quickDeclineHint =>
      'Envoyé quand vous refusez un appel avec un message';

  @override
  String get addMessage => 'Ajouter un message';

  @override
  String get settingNotAvailable => 'Ce téléphone n\'a pas ce paramètre';

  @override
  String get notDefaultApp => 'Pas l\'app Téléphone par défaut';

  @override
  String get notDefaultAppSubtitle =>
      'Les appels entrants utilisent une autre app';

  @override
  String get notificationsOff => 'Les notifications sont désactivées';

  @override
  String get notificationsOffSubtitle =>
      'Vous ne verrez pas les appels entrants ou manqués';

  @override
  String get fullScreenOff => 'Les appels en plein écran sont désactivés';

  @override
  String get fullScreenOffSubtitle =>
      'Les appels entrants n\'apparaissent qu\'en notification';

  @override
  String get ringPopupOff => 'Fenêtres d\'appel désactivées';

  @override
  String get ringPopupOffSubtitle =>
      'Les appels entrants ne peuvent pas s\'afficher à l\'écran';

  @override
  String get xiaomiPopupsOff => 'Écran d\'appel bloqué';

  @override
  String get xiaomiPopupsOffSubtitle =>
      'Autorisez l\'écran de verrouillage et les fenêtres pop-up dans Autres autorisations';

  @override
  String get blockingPausedShort => 'Une autre app filtre vos appels';

  @override
  String get bluetoothNamesHidden => 'Noms Bluetooth masqués';

  @override
  String get bluetoothNamesHiddenSubtitle =>
      'Les appels ne distinguent pas la montre des écouteurs';

  @override
  String get fix => 'Corriger';

  @override
  String get callSettings => 'Paramètres d\'appel';

  @override
  String get needsAttention => 'Action requise';

  @override
  String get callerIdentification => 'Identification de l\'appelant';

  @override
  String get callerIdSpamApp => 'App d\'identification et anti-spam';

  @override
  String get carrierSettings => 'Paramètres de l\'opérateur';

  @override
  String get softwareUpdate => 'Mise à jour logicielle';

  @override
  String get supportOneDialer => 'Soutenir One Dialer';

  @override
  String get leaveATip => 'Laisser un pourboire';

  @override
  String get tipSmall => 'Petit pourboire';

  @override
  String get tipMedium => 'Pourboire moyen';

  @override
  String get tipLarge => 'Gros pourboire';

  @override
  String get tipsLoading => 'Chargement…';

  @override
  String get tipsUnavailable =>
      'Les pourboires ne sont pas disponibles pour le moment. Google Play est nécessaire pour en laisser un.';

  @override
  String get tipThanks => 'Merci de soutenir One Dialer !';

  @override
  String get tipPending =>
      'Votre pourboire est en attente. Il sera validé une fois le paiement confirmé.';

  @override
  String get tipFailed =>
      'Le pourboire n\'a pas abouti. Vous n\'avez pas été débité.';

  @override
  String get supportIntro =>
      'One Dialer est gratuit, sans publicité, et le restera. Vos appels, contacts et historique d\'appels ne quittent jamais votre téléphone. S\'il vous est utile et que vous voulez l\'aider à continuer, vous pouvez laisser un pourboire unique. Les pourboires ne débloquent rien.';

  @override
  String get supportThanksTitle => 'Merci pour votre soutien';

  @override
  String get rateOnPlay => 'Noter sur Google Play';

  @override
  String get shareApp => 'Partager One Dialer';

  @override
  String shareAppText(String url) {
    return 'Essayez One Dialer, une app Téléphone gratuite et sans publicité : $url';
  }

  @override
  String get helpFeedback => 'Aide et commentaires';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get aboutOneDialer => 'À propos de One Dialer';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get openDetails => 'Ouvrir les détails';

  @override
  String get writeInKeypad => 'Saisir dans le clavier';

  @override
  String get tapRecentCall => 'Appui sur un appel récent';

  @override
  String get chooseSimForCalls => 'SIM à utiliser pour appeler';

  @override
  String get appearance => 'Apparence';

  @override
  String get lagSuggestMessage =>
      'One Dialer ralentit sur ce téléphone. Moins d\'effets le gardent fluide. Vous pouvez changer cela dans Paramètres › Écran et effets.';

  @override
  String get reduce => 'Réduire';

  @override
  String get reduceVisualEffects => 'Réduire les effets visuels';

  @override
  String get displaySize => 'Taille d\'affichage';

  @override
  String get displaySizeSmall => 'Petite';

  @override
  String get displaySizeDefault => 'Par défaut';

  @override
  String get displaySizeLarge => 'Grande';

  @override
  String get displaySizeLarger => 'Plus grande';

  @override
  String get displaySizeApp => 'Taille de l\'app';

  @override
  String get displaySizeNavBar => 'Taille de la barre de navigation';

  @override
  String get reduceVisualEffectsSubtitle =>
      'Moins de flou, plus fluide sur les téléphones lents';

  @override
  String get callScreenEdgeGlow => 'Halo des bords pendant l\'appel';

  @override
  String get darkModeEdgeGlow => 'Intensité du halo';

  @override
  String get edgeGlowClassic => 'Classique';

  @override
  String get edgeGlowSoft => 'Doux';

  @override
  String get edgeGlowBold => 'Intense';

  @override
  String get glassStyle => 'Style de verre';

  @override
  String get navBarFrosted => 'Halo des bords';

  @override
  String get navBarLiquid => 'Verre liquide';

  @override
  String get navBarGlass => 'Effet verre';

  @override
  String get navGlassPremium => 'Réfraction complète';

  @override
  String get navGlassStandard => 'Léger';

  @override
  String get navGlassAuto => 'Automatique';

  @override
  String get glassSettings => 'Verre et flou';

  @override
  String get splashIcon => 'Icône de l\'app au démarrage';

  @override
  String get splashIconSubtitle =>
      'Désactivé : un écran vide à l\'ouverture de l\'app';

  @override
  String get liquidGlassOn => 'Verre liquide sur';

  @override
  String get liquidScopeAll => 'Tout';

  @override
  String get liquidScopeControls => 'Barre et boutons';

  @override
  String get liquidScopeNavbar => 'Barre de navigation seulement';

  @override
  String get glassExperimentalNote =>
      'Le verre liquide est expérimental et c\'est le style le plus lourd : il demande encore plus de puissance graphique que le Halo des bords, déjà exigeant. Si le défilement saccade, essayez Barre de navigation seulement ou Effet verre › Automatique, ou revenez au Halo des bords. Sur les téléphones moins puissants, Écran et effets › Réduire les effets visuels est le plus fluide.';

  @override
  String get callsFromOtherApps => 'Appels d\'autres apps';

  @override
  String get callsFromOtherAppsSubtitle =>
      'Afficher dans Récents les appels WhatsApp et d\'autres apps';

  @override
  String get manageContactsSubtitle =>
      'Affichage, enregistrement, import et export, SIM, doublons';

  @override
  String get googleContactsSync => 'Synchronisation Google Contacts';

  @override
  String get googleContactsSyncSubtitle =>
      'Comptes à synchroniser et sauvegarde des contacts du téléphone';

  @override
  String get defaultApps => 'Apps par défaut';

  @override
  String get notifications => 'Notifications';

  @override
  String get setupTitle => 'Définir One Dialer comme app Téléphone par défaut';

  @override
  String get setupBody =>
      'Nécessaire pour passer et recevoir des appels, afficher l\'historique et les contacts, et bloquer des numéros.';

  @override
  String get settingUp => 'Configuration…';

  @override
  String get setupDisclosure =>
      'One Dialer utilise Téléphone pour passer et gérer les appels sur vos SIM, Journal d\'appels pour Récents et les appels manqués, Contacts pour les noms, photos et la recherche, et Notifications pour les appels entrants, en cours et manqués. Vos appels, votre historique et vos contacts ne quittent jamais le téléphone. Les rapports de plantage (sans données personnelles) aident à corriger les bugs.';

  @override
  String get installedDirectly => 'Installée directement';

  @override
  String get anotherAppStore => 'Une autre boutique d\'apps';

  @override
  String aboutApp(String app) {
    return 'À propos de $app';
  }

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String get versionUpToDate => 'Version à jour';

  @override
  String get checkForUpdates => 'Rechercher des mises à jour';

  @override
  String get checking => 'Vérification…';

  @override
  String get version => 'Version';

  @override
  String get build => 'Build';

  @override
  String get installedFrom => 'Installée depuis';

  @override
  String get device => 'Appareil';

  @override
  String get androidVersion => 'Version d\'Android';

  @override
  String get openSourceLicences => 'Licences open source';

  @override
  String get copyrightNotice =>
      'Copyright (C) 2026 Syed Arham Raza\nLogiciel libre sous licence GNU General Public License v3.0, sans aucune garantie';

  @override
  String get changelog => 'Nouveautés';

  @override
  String installedOn(String date) {
    return 'Installée le $date';
  }

  @override
  String get earlierVersions => 'Versions précédentes';

  @override
  String get aboutThisUpdate => 'À propos de cette mise à jour';

  @override
  String get reportLag => 'Signaler des lenteurs';

  @override
  String get reportLagMessage =>
      'Envoie les temps de performance récents, les noms d\'écrans et d\'actions et les détails de l\'appareil pour aider à trouver les ralentissements. Les numéros, contacts et messages ne sont pas inclus.';

  @override
  String get sendReport => 'Envoyer le rapport';

  @override
  String get reportUnavailable =>
      'Rapport indisponible ou déjà demandé récemment. Réessayez dans une minute.';

  @override
  String get reportQueued => 'Rapport en file d\'attente';

  @override
  String reportQueuedMessage(String id) {
    return 'Le rapport est enregistré et sera envoyé dès que possible. Partagez cet ID avec votre commentaire :\\n\\n$id';
  }

  @override
  String get copy => 'Copier';

  @override
  String get paste => 'Coller';

  @override
  String get copyId => 'Copier l\'ID';

  @override
  String get reportIdCopied => 'ID du rapport copié';

  @override
  String get editSpeedDial => 'Modifier la numérotation rapide';

  @override
  String get clearNumber => 'Effacer le numéro';

  @override
  String get changeNumber => 'Modifier le numéro';

  @override
  String get numberCopied => 'Numéro copié';

  @override
  String get noEmailApp => 'Aucune app d\'e-mail trouvée';

  @override
  String get noBrowser => 'Aucun navigateur trouvé';

  @override
  String get sendFeedback => 'Envoyer un commentaire';

  @override
  String get feedbackTypeTitle => 'De quoi s\'agit-il ?';

  @override
  String get feedbackBug => 'Signaler un problème';

  @override
  String get feedbackIdea => 'Suggérer une idée';

  @override
  String get feedbackQuestion => 'Poser une question';

  @override
  String get feedbackBugBody =>
      'Que s\'est-il passé ?\n\n\nQu\'attendiez-vous ?\n\n\nÉtapes pour reproduire le problème :\n\n\nCela arrive-t-il à chaque fois ?\n\n\nUn enregistrement ou une capture d\'écran aide beaucoup.';

  @override
  String get developer => 'Développeur';

  @override
  String get joinDiscord => 'Rejoindre le Discord One Dialer';

  @override
  String get joinDiscordSubtitle =>
      'Aide, signalements de bugs, idées et actualités';

  @override
  String get downloadStopped =>
      'Le téléchargement s\'est arrêté. Réessayez une fois connecté.';

  @override
  String get couldNotInstallUpdate =>
      'Impossible d\'installer la mise à jour. Réessayez.';

  @override
  String get updateCancelled =>
      'Mise à jour annulée. Vous pouvez la télécharger à tout moment ici.';

  @override
  String get noInternet =>
      'Pas de connexion Internet. Connectez-vous et réessayez.';

  @override
  String get couldNotDownloadUpdate =>
      'Impossible de télécharger la mise à jour. Réessayez.';

  @override
  String get softwareInformation => 'Informations logicielles';

  @override
  String get autoDownload => 'Téléchargement automatique';

  @override
  String get downloadAndInstall => 'Télécharger et installer';

  @override
  String get installAndRestart => 'Installer et redémarrer';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get downloading => 'Téléchargement…';

  @override
  String get noNetwork => 'Aucune connexion réseau';

  @override
  String get notFromPlay =>
      'Les mises à jour viennent de Google Play. Cette copie n\'a pas été installée depuis Play.';

  @override
  String get notFromPlayTitle => 'Pas installée depuis Google Play';

  @override
  String get notFromPlayWarning =>
      'Cette copie n\'a pas été installée depuis Google Play : elle ne recevra pas de mises à jour et a pu être modifiée. Vous pouvez continuer à l\'utiliser ou télécharger la version officielle depuis la bêta.';

  @override
  String get keepUsing => 'Continuer';

  @override
  String get getOfficialVersion => 'Télécharger la version officielle';

  @override
  String get couldNotReachPlay => 'Impossible de joindre Google Play';

  @override
  String get softwareVersion => 'Version du logiciel';

  @override
  String get closedBeta => 'Bêta fermée';

  @override
  String get newVersionAvailable => 'Une nouvelle version est disponible';

  @override
  String get autoDownloadExplainer =>
      'Quand One Dialer recherche des mises à jour sur Google Play à l\'ouverture. Elles ne s\'installent que si vous appuyez sur Télécharger et installer.';

  @override
  String get autoUpdateNeverSubtitle =>
      'Seulement si vous appuyez sur Rechercher des mises à jour';

  @override
  String get autoUpdateAlwaysSubtitle =>
      'La vérification utilise très peu de données';

  @override
  String get autoUpdateNever => 'Jamais';

  @override
  String get autoUpdateWifiOnly => 'Wi-Fi uniquement';

  @override
  String get autoUpdateAlways => 'Wi-Fi ou données mobiles';

  @override
  String get displayAndEffects => 'Écran et effets';

  @override
  String get keypadAndRecents => 'Clavier et récents';

  @override
  String get logIncoming => 'Entrant';

  @override
  String get logOutgoing => 'Sortant';

  @override
  String get logMissed => 'Manqué';

  @override
  String get logRejected => 'Refusé';

  @override
  String get logBlocked => 'Bloqué';

  @override
  String logRangFor(String type, String duration) {
    return '$type (a sonné pendant $duration)';
  }

  @override
  String get record => 'Enregistrer';

  @override
  String get stopRecording => 'Arrêter l\'enregistrement';

  @override
  String get recordSetUpFirst => 'Enregistrer (à configurer dans Paramètres)';

  @override
  String get recordingNow => 'Enregistrement en cours';

  @override
  String get callRecording => 'Enregistrement d\'appel';

  @override
  String get recorderApp => 'One Recorder';

  @override
  String get recorderBothSides => 'Enregistre les deux voix des appels';

  @override
  String get recorderNeedsSetup => 'Configurez les deux voix dans One Recorder';

  @override
  String get recorderHelperStopped =>
      'Les deux voix en pause : lancez l\'assistant dans One Recorder';

  @override
  String get recorderUntrusted =>
      'L\'enregistreur ne fonctionne qu\'avec One Dialer de Google Play. Installez-le depuis Play ou mettez à jour les deux apps.';

  @override
  String get recordingConsentTitle => 'Avant d\'enregistrer';

  @override
  String get recordingConsentBody =>
      'Les lois sur l\'enregistrement varient selon les pays et certaines exigent l\'accord de tous les participants. Vous êtes responsable d\'en informer l\'autre personne et d\'obtenir son consentement. Les enregistrements restent sur ce téléphone et ne sont jamais envoyés en ligne.';

  @override
  String get recordingConsentAccept => 'J\'ai compris';

  @override
  String get recordings => 'Enregistrements';

  @override
  String get noRecordings => 'Aucun enregistrement pour l\'instant';

  @override
  String get noRecordingsSubtitle =>
      'Pendant un appel, appuyez sur ⋮ › Enregistrer sur l\'écran d\'appel';

  @override
  String get deleteAllRecordings => 'Supprimer tous les enregistrements';

  @override
  String get deleteAllRecordingsTitle => 'Supprimer tous les enregistrements ?';

  @override
  String get deleteAllRecordingsMessage =>
      'Ils ne pourront pas être récupérés.';

  @override
  String get recordingNotSetUp => 'Les appels ne sont pas enregistrés';

  @override
  String get recordingNotSetUpSubtitle =>
      'L\'enregistrement automatique est activé, mais One Recorder n\'est pas configuré';

  @override
  String get rename => 'Renommer';

  @override
  String get star => 'Marquer';

  @override
  String get unstar => 'Retirer la marque';

  @override
  String get filterStarred => 'Marqués';

  @override
  String get filterUnknown => 'Inconnus';

  @override
  String get saveToPhone => 'Enregistrer sur le téléphone';

  @override
  String get searchRecordings => 'Rechercher des enregistrements';

  @override
  String get renameRecording => 'Renommer l\'enregistrement';

  @override
  String recordingsSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrements sauvegardés dans Recordings/One Dialer',
      one: 'Sauvegardé dans Recordings/One Dialer',
    );
    return '$_temp0';
  }

  @override
  String get recordingSaveFailed =>
      'Impossible d\'enregistrer sur le téléphone';

  @override
  String deleteRecordings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count enregistrements ?',
      one: 'Supprimer cet enregistrement ?',
    );
    return '$_temp0';
  }

  @override
  String get noMatchingRecordings => 'Aucun enregistrement correspondant';

  @override
  String get addContact => 'Ajouter un contact';

  @override
  String get autoRecord => 'Enregistrement automatique';

  @override
  String get autoRecordOff => 'Désactivé';

  @override
  String get autoRecordAll => 'Tous les appels';

  @override
  String get autoRecordUnknown => 'Numéros inconnus';

  @override
  String get autoRecordContacts => 'Contacts sélectionnés';

  @override
  String get recordTheseContacts => 'Contacts à enregistrer';

  @override
  String get neverRecord => 'Ne jamais enregistrer';

  @override
  String get neverRecordSubtitle =>
      'Contacts toujours exclus de l\'enregistrement automatique';

  @override
  String get storageUsed => 'Espace utilisé';

  @override
  String get autoDelete => 'Suppression automatique';

  @override
  String get autoDeleteSubtitle =>
      'Les enregistrements marqués sont toujours conservés';

  @override
  String get autoDeleteNever => 'Jamais';

  @override
  String autoDeleteDays(int days) {
    return 'Après $days jours';
  }

  @override
  String get imeiTitle => 'IMEI';

  @override
  String get imeiUnavailable =>
      'Android ne permet pas aux apps d\'afficher l\'IMEI. Vous le trouverez dans les paramètres du téléphone, sous À propos du téléphone.';

  @override
  String get aboutPhone => 'À propos du téléphone';

  @override
  String get glassStyleSubtitle =>
      'Le verre liquide déforme ce qui est derrière, mais consomme plus';

  @override
  String get darkModeEdgeGlowSubtitle =>
      'Intensité du halo des bords du verre en mode sombre';

  @override
  String get liquidGlassOnSubtitle =>
      'Quelles parties de l\'app utilisent le verre liquide';

  @override
  String get navBarGlassSubtitle =>
      'Réfraction complète est plus beau ; Léger est plus fluide';

  @override
  String get tapRecentCallSubtitle =>
      'Ce qui se passe quand vous appuyez sur un appel dans Appels';

  @override
  String get callScreenEdgeGlowSubtitle =>
      'Intensité du halo des bords de verre des boutons d\'appel';

  @override
  String get answerButtonsSubtitle =>
      'Style de réponse, effets, boutons, photo, fond';

  @override
  String get incomingCallsSubtitle => 'Bannière ou plein écran, annonce, flash';

  @override
  String get answerEndCallsSubtitle =>
      'Vibration, réponse auto, SMS, haut-parleur';

  @override
  String get sectionCalls => 'Appels';

  @override
  String get sectionMakingCalls => 'Passer des appels';

  @override
  String get sectionBlocking => 'Confidentialité et blocage';

  @override
  String get sectionDisplay => 'Écran';

  @override
  String get sectionSystem => 'Contacts et système';

  @override
  String get androidSettings => 'Paramètres Android';

  @override
  String get callRecordingSubtitle =>
      'Enregistrement auto, enregistrements, suppression auto';

  @override
  String get blockAndFilterSubtitle =>
      'Liste noire, numéros inconnus et masqués';

  @override
  String get contactsSettingsSubtitle => 'Contacts affichés, synchro Google';

  @override
  String get androidSettingsSubtitle =>
      'Notifications, apps par défaut, opérateur';

  @override
  String get searchSettings => 'Rechercher dans les paramètres';

  @override
  String get carrierSettingsSubtitle =>
      'Transfert, double appel et présentation du numéro';

  @override
  String get callBackground => 'Fond d\'appel';

  @override
  String get callBackgroundAllSubtitle =>
      'Pour chaque appel, sauf les contacts qui ont le leur';

  @override
  String get callBackgroundDefault => 'Par défaut';

  @override
  String get callBackgroundColour => 'Couleur';

  @override
  String get callBackgroundPhoto => 'Photo';

  @override
  String get callBackgroundAurora => 'Aurore';

  @override
  String get callBackgroundAuto => 'Automatique';

  @override
  String get callBackgroundAutoNote =>
      'Automatique : chaque appelant a ses propres couleurs, tirées de la photo du contact ou du nom.';

  @override
  String get callBackgroundColourNote => 'Chaque appel utilise cette couleur.';

  @override
  String get callBackgroundChangePhoto => 'Changer de photo';

  @override
  String get callBackgroundPhotoBackupNote =>
      'Les photos ne sont enregistrées que sur ce téléphone. Pour les garder après une réinstallation de One Dialer ou sur un nouveau téléphone,';

  @override
  String get callBackgroundPhotoBackupLink => 'sauvegardez vos paramètres';

  @override
  String get callBackgroundSoft => 'Flouter et assombrir';

  @override
  String get callBackgroundSoftSubtitle => 'Adoucit la photo derrière l\'appel';

  @override
  String get callBackgroundContactPhoto => 'Photo du contact';

  @override
  String get callBackgroundContactPhotoSubtitle =>
      'Android garde les photos des contacts en petit ; choisissez une photo pour une image plus nette';

  @override
  String get callBackgroundSameAsAll => 'Comme tous les appels';

  @override
  String get callBackgroundAllNote =>
      'Un contact qui a son propre fond, défini sur sa fiche, utilise celui-ci.';

  @override
  String get callBackgroundContactNote =>
      'Utilisé pour ce contact à la place du fond de tous les appels.';

  @override
  String get backUpRestore => 'Sauvegarde et restauration';

  @override
  String get backUpRestoreSubtitle =>
      'Paramètres, notes et fonds d\'appel dans un fichier';

  @override
  String get backUpNow => 'Sauvegarder maintenant';

  @override
  String lastBackup(String time) {
    return 'Dernière sauvegarde : $time';
  }

  @override
  String get backupNever => 'Aucune sauvegarde pour l\'instant';

  @override
  String get restoreBackup => 'Restaurer';

  @override
  String get restoreBackupSubtitle => 'Choisissez un fichier de sauvegarde';

  @override
  String get autoBackup => 'Sauvegarde automatique';

  @override
  String get backupFrequency => 'Fréquence';

  @override
  String get backupEveryDay => 'Tous les jours';

  @override
  String get backupEvery3Days => 'Tous les 3 jours';

  @override
  String get backupEveryWeek => 'Chaque semaine';

  @override
  String get backupEveryMonth => 'Chaque mois';

  @override
  String get backupLocation => 'Emplacement';

  @override
  String get backupLocationNone =>
      'Choisissez un dossier ; Documents convient bien';

  @override
  String get backupFailed =>
      'La dernière sauvegarde a échoué. Appuyez sur Emplacement pour choisir à nouveau le dossier.';

  @override
  String get backupFootnote =>
      'Vos paramètres, la numérotation rapide, les notes et les fonds d\'appel avec leurs photos, dans un seul fichier remplacé à chaque sauvegarde. La sauvegarde automatique se lance à l\'ouverture de One Dialer ou à la fin d\'un appel.';

  @override
  String get backedUp => 'Sauvegarde effectuée';

  @override
  String get couldNotBackUp => 'Impossible de sauvegarder dans ce dossier';

  @override
  String get importSettingsTitle => 'Remplacer les paramètres ?';

  @override
  String get importSettingsMessage =>
      'Les paramètres, la numérotation rapide, les notes et les fonds d\'appel sont remplacés par ceux du fichier. One Dialer redémarre ensuite.';

  @override
  String get importSettingsInCall =>
      'Impossible d\'importer les paramètres pendant un appel';

  @override
  String get notASettingsFile =>
      'Ce n\'est pas un fichier de paramètres One Dialer';

  @override
  String endHeldCall(String name) {
    return 'Raccrocher l\'appel avec $name';
  }

  @override
  String get fullScreenAsk =>
      'Les appels entrants n\'apparaissent que dans le volet des notifications. Sur la page suivante, activez les notifications plein écran pour One Dialer. Si c\'est déjà activé, désactivez puis réactivez.';

  @override
  String get xiaomiPopupsAsk =>
      'Les appels entrants ne peuvent pas ouvrir l\'écran d\'appel. Sur la page suivante, dans Autres autorisations, autorisez Afficher sur l\'écran de verrouillage et Afficher les fenêtres pop-up lors de l\'exécution en arrière-plan.';

  @override
  String get notNow => 'Plus tard';

  @override
  String get vipCalls => 'Appels VIP';

  @override
  String get vipCallsSubtitle => 'Sonnent même en mode Silencieux ou Vibreur';

  @override
  String get vipRing => 'Sonnerie en Silencieux pour les VIP';

  @override
  String get vipRingSubtitle =>
      'Sonner même en Silencieux ou Vibreur, puis revenir';

  @override
  String get vipFavourites => 'Inclure les favoris';

  @override
  String get vipFavouritesSubtitle => 'Vos contacts favoris comptent comme VIP';

  @override
  String get vipContacts => 'Contacts VIP';

  @override
  String get vipNeedsAccess =>
      'Les appels VIP ne peuvent pas sonner en Silencieux';

  @override
  String get vipNeedsAccessSubtitle =>
      'Autorisez le filtrage des appels et l\'accès à Ne pas déranger';

  @override
  String get vipDndHint =>
      'Avec Ne pas déranger activé, autorisez les contacts favoris dans ses paramètres.';

  @override
  String get rowCallButton => 'Bouton d\'appel sur les lignes';

  @override
  String get rowCallButtonSubtitle =>
      'Un bouton d\'appel sur chaque ligne dans Appels';

  @override
  String get swipeToCall => 'Balayer pour appeler ou écrire';

  @override
  String get swipeToCallSubtitle =>
      'Balayez une ligne à droite pour appeler, à gauche pour écrire';

  @override
  String get clearDefault => 'Retirer le choix par défaut';

  @override
  String get swipeStyle => 'Style du balayage';

  @override
  String get swipeStylePill => 'Bouton en verre';

  @override
  String get swipeStyleFlat => 'Plat';

  @override
  String get quickCalling => 'Appel rapide';

  @override
  String get quickCallingSubtitle =>
      'Ce que fait un appui ou un balayage sur un appel';

  @override
  String get useRecentSim => 'Utiliser la SIM récente';

  @override
  String get simSameAsPhone => 'Comme le téléphone';

  @override
  String alwaysSim(Object sim) {
    return 'Toujours $sim';
  }

  @override
  String get keypadSimButtons => 'Deux boutons Appeler';

  @override
  String get keypadSimButtonsSubtitle =>
      'Un par SIM, au lieu d\'un seul bouton Appeler';

  @override
  String get keypadSimButtonsOneSim =>
      'Seulement sur les téléphones à deux SIM';

  @override
  String get simpleKeypad => 'Clavier simple';

  @override
  String get keypadStyleButtons => 'Boutons';

  @override
  String get keypadStyleSimple => 'Simple';

  @override
  String get keypadSettings => 'Clavier';

  @override
  String get keypadSettingsSubtitle =>
      'Deux boutons, clavier simple, numérotation rapide';

  @override
  String get phoneDefaultSim => 'SIM par défaut du téléphone';

  @override
  String get simRulesHint =>
      'La SIM choisie pour un contact, sur sa fiche, est toujours prioritaire.';

  @override
  String get callButtonStyle => 'Style du bouton d\'appel';

  @override
  String get callButtonTint => 'Teinte douce';

  @override
  String get callButtonGlyph => 'Icône seule';

  @override
  String get callButtonLit => 'Cercle vert';

  @override
  String get tapAlreadyCalls => 'Appuyer sur un appel appelle déjà';

  @override
  String get simCards => 'Cartes SIM';

  @override
  String get groupByContact => 'Regrouper par contact';

  @override
  String get dontGroupByContact => 'Ne pas regrouper par contact';

  @override
  String get keypadAndContacts => 'Clavier et contacts';

  @override
  String get swipeToCallSim => 'Balayer pour appeler';

  @override
  String get sameAsKeypad => 'Comme le clavier';

  @override
  String get tapSimUnused =>
      'Utilisé seulement quand Appui sur un appel récent est réglé sur Appeler, dans Appel rapide';

  @override
  String get swipeSimUnused =>
      'Utilisé seulement quand Balayer pour appeler est activé, dans Appel rapide';

  @override
  String get onboardingSkip => 'Ignorer';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Démarrer';

  @override
  String get onboardingLookTitle => 'Personnalisez-la';

  @override
  String get onboardingLookBody =>
      'Choisissez la langue de l\'app et le thème clair ou sombre.';

  @override
  String get onboardingAnswerTitle => 'Répondre aux appels';

  @override
  String get onboardingAnswerBody =>
      'Choisissez l\'apparence des appels entrants et la façon d\'y répondre.';

  @override
  String get onboardingHealthTitle => 'Prête pour les appels';

  @override
  String get onboardingHealthBody =>
      'Les appels entrants ont besoin de ces paramètres Android. Appuyez sur l\'un d\'eux pour le corriger.';

  @override
  String get onboardingAllSet => 'Tout est prêt';

  @override
  String get onboardingCallingTitle => 'Passer des appels';

  @override
  String get onboardingCallingBody =>
      'Choisissez la SIM pour les appels et l\'action d\'un appui ou d\'un balayage sur un appel.';

  @override
  String get mergeDuplicatedNames => 'Fusionner les noms en double';

  @override
  String get mergeDuplicatedNumbers => 'Fusionner les numéros en double';

  @override
  String get manuallyMergeDuplicates => 'Fusionner manuellement les doublons';

  @override
  String get sameNumberContacts => 'Contacts avec le même numéro';

  @override
  String get sameNameContacts => 'Contacts avec le même nom';

  @override
  String groupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groupes',
      one: '1 groupe',
    );
    return '$_temp0';
  }

  @override
  String get mergeManually => 'Fusionner manuellement';

  @override
  String get manualMergingDetails => 'Détails de la fusion manuelle';

  @override
  String get nameRequired => 'Nom (requis)';

  @override
  String get numbersSelectMany => 'Numéro (plusieurs choix possibles)';

  @override
  String mergeDeletesNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Les $count numéros non cochés seront supprimés du contact.',
      one: 'Le numéro non coché sera supprimé du contact.',
    );
    return '$_temp0';
  }

  @override
  String get blockCalls => 'Bloquer les appels';

  @override
  String get blocklist => 'Liste noire';

  @override
  String get blocklistSubtitle => 'Numéros toujours bloqués';

  @override
  String get allowlist => 'Liste blanche';

  @override
  String get allowlistSubtitle => 'Numéros jamais bloqués';

  @override
  String get none => 'Aucun';

  @override
  String get noNumbers => 'Aucun numéro';

  @override
  String get blockByPrefix => 'Bloquer par préfixe';

  @override
  String get numberPrefix => 'Préfixe, ex. 0300';

  @override
  String startsWith(String prefix) {
    return 'Commence par $prefix';
  }

  @override
  String removeFromBlocklist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retirer $count numéros de la liste noire ?',
      one: 'Retirer 1 numéro de la liste noire ?',
    );
    return '$_temp0';
  }

  @override
  String removeFromAllowlist(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retirer $count numéros de la liste blanche ?',
      one: 'Retirer 1 numéro de la liste blanche ?',
    );
    return '$_temp0';
  }

  @override
  String searchContactNumbers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Rechercher parmi $count numéros de contacts',
      one: 'Rechercher parmi 1 numéro de contact',
    );
    return '$_temp0';
  }

  @override
  String get unofficialBuildTitle => 'Version non officielle';

  @override
  String get unofficialBuildCredit =>
      'Basée sur One Dialer de Syed Arham Raza, github.com/syedarhamraza/one-dialer';

  @override
  String get unofficialBuildNotice =>
      'Version non officielle. Basée sur One Dialer de Syed Arham Raza, github.com/syedarhamraza/one-dialer';

  @override
  String mergeAll(String count) {
    return 'Tout fusionner ($count)';
  }

  @override
  String mergeGroupsTitle(String count, String groups) {
    return 'Fusionner $count contacts en $groups ?';
  }

  @override
  String get mergeGroupsMessage =>
      'Chaque groupe deviendra un seul contact, avec tous ses numéros et détails.';

  @override
  String get privacySecurity => 'Confidentialité et sécurité';

  @override
  String get privacySecuritySubtitle => 'Verrouillage de l\'app, coffre privé';

  @override
  String get appLock => 'Verrouillage de l\'app';

  @override
  String get appLockSubtitle =>
      'Demander votre empreinte, votre visage ou le verrouillage de l\'écran pour ouvrir One Dialer';

  @override
  String get appLockNeedsScreenLock =>
      'Définissez d\'abord un verrouillage de l\'écran dans les paramètres du téléphone';

  @override
  String get appLockCalls =>
      'Les appels sonnent toujours et peuvent être décrochés quand l\'app est verrouillée.';

  @override
  String get lockAfter => 'Verrouiller';

  @override
  String get lockImmediately => 'Immédiatement';

  @override
  String get lockAfterOneMinute => 'Après 1 minute';

  @override
  String get lockAfterFiveMinutes => 'Après 5 minutes';

  @override
  String get appLocked => 'One Dialer est verrouillé';

  @override
  String get unlock => 'Déverrouiller';

  @override
  String get unlockOneDialer => 'Déverrouiller One Dialer';

  @override
  String get privateVault => 'Coffre privé';

  @override
  String get privateVaultSubtitle =>
      'Des contacts et appels que seul One Dialer peut voir';

  @override
  String get unlockPrivateVault => 'Déverrouiller le coffre privé';

  @override
  String get moveToVault => 'Déplacer vers le coffre privé';

  @override
  String moveToVaultTitle(String name) {
    return 'Déplacer $name vers le coffre privé ?';
  }

  @override
  String get moveToVaultMessage =>
      'Le contact et son historique d\'appels quittent les contacts et le journal d\'appels du téléphone : les autres apps ne peuvent plus les voir. Ses appels sonnent toujours et affichent son nom.';

  @override
  String get move => 'Déplacer';

  @override
  String get movedToVault => 'Déplacé vers le coffre privé';

  @override
  String get moveOutOfVault => 'Remettre dans les contacts';

  @override
  String get movedOutOfVault => 'Remis dans les contacts';

  @override
  String get couldNotOpenVault => 'Impossible de mettre à jour le coffre privé';

  @override
  String get deleteFromVaultMessage =>
      'Supprime définitivement le contact et ses appels du coffre.';

  @override
  String get vaultEmpty =>
      'Aucun contact privé. Ouvrez un contact et choisissez ⋮ › Déplacer vers le coffre privé.';

  @override
  String get vaultCalls => 'Historique des appels';

  @override
  String get vaultImport => 'Importer dans le coffre';

  @override
  String get vaultExportMessage =>
      'Le fichier exporté n\'est pas chiffré : toute personne qui l\'a peut lire ces contacts.';

  @override
  String get vaultUninstallNote =>
      'Le coffre est gardé uniquement sur ce téléphone, chiffré, et n\'est jamais sauvegardé. Désinstaller One Dialer ou effacer ses données le supprime : exportez-le d\'abord.';

  @override
  String get appLockedHint =>
      'Utilisez votre empreinte, votre visage ou le verrouillage de l\'écran pour l\'ouvrir';
}

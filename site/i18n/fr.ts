import type { Dict } from "./en";

// French. Labels match the app's own French (lib/l10n/app_fr.arb, contributed by C.caillat in #282) and Android's French Settings.
export const fr: Dict = {
  meta: {
    title: "One Dialer · Téléphone et blocage d'appels pour Android",
    description: "Un clavier T9 rapide avec blocage d'appels, double SIM et un design en verre dépoli.",
    released: "Gratuit sur Google Play.",
    beta: "En bêta fermée sur Google Play.",
    recorderTitle: "One Recorder · One Dialer",
    recorderDescription: "Enregistrez vos appels dans One Dialer avec One Recorder, une petite app compagnon à installer depuis ce site. Comment la configurer, et à quoi s'attendre.",
    safetyTitle: "One Dialer est-il sûr ? · One Dialer",
    safetyDescription: "Ce que One Dialer peut et ne peut pas faire sur votre téléphone, ce qu'il envoie, et comment tout vérifier vous-même.",
  },
  nav: {
    label: "Site",
    whatsNew: "Nouveautés",
    recorder: "Recorder",
    privacy: "Confidentialité",
    getApp: "Obtenir l'app",
    joinBeta: "Rejoindre la bêta",
    beta: "Bêta",
    menu: "Menu",
    closeMenu: "Fermer le menu",
  },
  stage: {
    headline: ["Les appels,", "en", "verre."],
    intro: "Une app Téléphone rapide et respectueuse de la vie privée pour Android. T9 intelligent, blocage d'appels et double SIM, sur un noir profond.",
    small: "Gratuit · Sans pub · Android 10 et versions ultérieures",
    screens: "Écrans",
    alt: "Écran {title} de One Dialer",
  },
  screens: [
    { title: "Clavier", body: "Des touches en verre dépoli au-dessus de vos appels, avec une touche Appeler pour chaque SIM." },
    { title: "Appels", body: "Les manqués en rouge, les appels répétés regroupés, les bloqués signalés. Le clavier est à un geste." },
    { title: "Contacts", body: "Les favoris d'abord, puis un index de A à Z sous votre pouce." },
    { title: "Entrant", body: "En plein écran, aux couleurs de l'appelant, directement sur l'écran de verrouillage." },
    { title: "En appel", body: "De grandes commandes en verre pour le muet, la mise en attente, le haut-parleur et le clavier." },
  ],
  does: {
    h: "Ce qu'il fait.",
    h2: "Et ce qu'il ne fait pas.",
    items: [
      { title: "Bloque avant la sonnerie", text: "Numéros masqués, appelants inconnus ou tous ceux qui ne sont pas dans vos contacts. Plus la liste de blocage de votre téléphone." },
      { title: "La double SIM, bien faite", text: "Une SIM par contact, une SIM par défaut, ou Toujours demander. La touche d'appel indique la SIM utilisée." },
      { title: "Une vraie app Téléphone", text: "Chaque appel passe par le framework Telecom d'Android, donc les appels se comportent exactement comme avec le téléphone du système." },
      { title: "Reste sur votre téléphone", text: "Pas de compte, pas de pub. Vos appels et vos contacts ne quittent jamais l'appareil." },
      { title: "Open source", text: "GPL-3.0. Lisez le code, signalez un bug ou ajoutez votre langue." },
    ],
    github: "One Dialer sur GitHub",
  },
  smooth: {
    h: "Fluide sur",
    h2: "tous les téléphones.",
    text: "Au premier lancement, One Dialer lit la puce de votre téléphone et choisit un niveau d'effets visuels, que vous pouvez changer dans les Paramètres. Essayez les trois niveaux ici : le verre de cette page suit, y compris le clavier et le panneau du haut.",
  },
  levels: {
    label: "Effets visuels",
    full: { label: "Complets", text: "Le verre d'appel dépoli avec son halo des bords. Les puces haut de gamme commencent ici." },
    reduced: { label: "Réduits", text: "Un seul remplissage translucide sur un flou partagé. Les puces milieu de gamme commencent ici." },
    off: { label: "Désactivés", text: "Des aplats opaques, sans aucun flou. Les puces d'entrée de gamme et les téléphones à peu de mémoire commencent ici." },
  },
  keypad: {
    hint: "Essayez 3662 sur les touches",
    none: "Personne avec ce nom ou ce numéro.",
    delete: "Supprimer",
  },
  whatsNew: {
    h: "Nouveautés.",
    beta: "Bêta {n}",
    version: "Version {v}",
    note: "Les notes de version sont disponibles en anglais uniquement.",
  },
  get: {
    h: "Obtenez One Dialer.",
    h2: "Gratuit sur Google Play.",
    text: "Installez-le comme n'importe quelle app, puis définissez One Dialer comme app Téléphone par défaut quand il le demande. Android 10 et versions ultérieures.",
  },
  join: {
    h: "Rejoignez la bêta.",
    h2: "Deux étapes.",
    text: "One Dialer est en test fermé sur Google Play. Rejoignez le groupe des testeurs, puis installez-le depuis Play comme n'importe quelle app.",
    step: "Étape {n} : ",
    group: {
      title: "Rejoignez le groupe Google",
      text: "Ouvrez le groupe et appuyez sur Rejoindre le groupe. Votre compte Google est alors ajouté à la liste des testeurs.",
      note: "Utilisez le même compte Google que celui connecté au Play Store de votre téléphone.",
      cta: "Rejoindre le groupe",
    },
    tester: {
      title: "Devenez testeur sur Google Play",
      text: "Ouvrez la page de test, appuyez sur Devenir testeur, puis sur Télécharger sur Google Play, et installez l'app.",
      note: "Après avoir rejoint le groupe, il peut falloir quelques minutes avant que cette page vous laisse entrer.",
      cta: "Devenir testeur",
    },
  },
  apk: {
    title: "Vous avez One Dialer en fichier APK ?",
    text: "Les copies partagées sous forme de fichier, ou extraites d'un téléphone par une autre app, ne sont pas officielles. Elles ne reçoivent pas de mises à jour et ont pu être modifiées.",
    released: "Désinstallez-la et installez l'app depuis Google Play.",
    beta: "Désinstallez-la et rejoignez la bêta ici.",
  },
  faq: {
    h: "Vos questions,",
    h2: "nos réponses.",
    items: [
      {
        beta: true,
        q: "Pourquoi une bêta fermée ?",
        a: "Google Play demande que les nouvelles apps soient testées par un groupe de personnes avant d'être publiques. Nous rejoindre aide One Dialer à y arriver, et vous recevez chaque mise à jour en premier.",
      },
      {
        beta: true,
        q: "Le lien Play indique que l'app n'est pas disponible.",
        a: "Vérifiez que vous avez rejoint le groupe Google avec le même compte Google que celui connecté au Play Store de votre téléphone. Après l'avoir rejoint, il peut falloir quelques minutes pour que le lien de test fonctionne.",
      },
      { q: "Sur quels téléphones fonctionne-t-il ?", a: "Android 10 ou version ultérieure. Pour passer et recevoir des appels, définissez One Dialer comme app Téléphone par défaut quand il le demande." },
      { q: "Est-il gratuit ? Y a-t-il des pubs ?", a: "Il est gratuit et sans pub." },
      {
        q: "Mes appels et mes contacts quittent-ils mon téléphone ?",
        a: "Non. Votre historique d'appels et vos contacts restent sur votre téléphone. La politique de confidentialité liste exactement ce qui est envoyé, comme les rapports de plantage.",
      },
      {
        q: "One Dialer est-il sûr ?",
        a: "Oui. Son code est public, la version Google Play est compilée à partir de ce code sur les serveurs de GitHub, et vos appels et contacts ne quittent jamais votre téléphone. [Vérifiez par vous-même](/safety/).",
      },
      {
        q: "J'ai reçu One Dialer en fichier APK.",
        a: "Cette copie n'est pas officielle : elle ne recevra pas de mises à jour et a pu être modifiée. Désinstallez-la, puis installez One Dialer depuis Google Play.",
        aBeta: "Cette copie n'est pas officielle : elle ne recevra pas de mises à jour et a pu être modifiée. Désinstallez-la, puis rejoignez la bêta ici pour l'obtenir sur Google Play.",
      },
      { beta: true, q: "Comment quitter la bêta ?", a: "Ouvrez le lien de test Google Play et choisissez Quitter le programme, puis désinstallez l'app si vous le souhaitez." },
    ],
  },
  play: "Disponible sur Google Play",
  footer: {
    bug: "Vous avez trouvé un bug ?",
    idea: "Vous avez une idée ?",
    feature: "Proposer une fonctionnalité",
    report: "Signaler un bug",
    label: "Pied de page",
    recorder: "One Recorder",
    privacy: "Politique de confidentialité",
    safety: "Est-il sûr ?",
    contact: "Contact",
    language: "Langue",
  },
  recorder: {
    back: "Retour à One Dialer",
    title: "One Recorder",
    h1: "One",
    h1b: "Recorder.",
    lead: "L'enregistrement d'appels pour One Dialer. C'est une app à part, donc One Dialer de Google Play n'enregistre jamais rien lui-même.",
    download: "Télécharger l'APK",
    downloadNote: "Dernière version, depuis GitHub Releases · Android 12 ou version ultérieure",
    prosTitle: "Ce que vous obtenez",
    pros: [
      "Les deux voix de l'appel à plein volume, sur Android 12 et versions ultérieures : vous et votre correspondant, à l'écouteur, sur le haut-parleur, en Bluetooth ou au casque. Sans root, sans ordinateur, sans app Shizuku à part.",
      "Les options pour les développeurs se désactivent d'elles-mêmes une fois l'assistant lancé, pour que les apps bancaires et de paiement s'ouvrent.",
      "Après un redémarrage, il se relance tout seul dès que vous êtes en Wi-Fi.",
      "Aucune autorisation micro. One Recorder enregistre l'appel lui-même, seulement pendant un appel que vous enregistrez. Son seul service d'accessibilité est facultatif : il lit uniquement le code d'association, puis se désactive.",
      "Les enregistrements restent sur votre téléphone. Rien n'est envoyé en ligne, pas de compte, pas de pub.",
      "Enregistrez quand vous le décidez, ou automatiquement : tous les appels, les numéros inconnus, ou seulement les contacts que vous choisissez.",
      "Vos enregistrements sont dans One Dialer, avec les noms des contacts, la recherche, les marques, le partage et la suppression automatique.",
      "Open source, comme One Dialer. Tout le monde peut vérifier ce qu'il fait.",
    ],
    consTitle: "À quoi s'attendre",
    cons: [
      "Les deux voix nécessitent d'activer une fois les options pour les développeurs et le débogage sans fil, et le Wi-Fi à chaque démarrage de l'assistant. S'il ne peut pas redémarrer après un redémarrage du téléphone (pas de Wi-Fi), appuyez sur Démarrer dans One Recorder.",
      "Certains téléphones arrêtent l'assistant quand le débogage USB ou sans fil se désactive. Sur ceux-là, One Recorder le laisse activé, et une app bancaire qui le vérifie peut encore refuser de s'ouvrir.",
      "Sur certains téléphones, les appels Wi-Fi n'enregistrent qu'une seule voix. C'est le pilote audio du téléphone, pas One Recorder.",
      "Il faut Android 12 ou version ultérieure. Android 10 et 11 ne peuvent pas lancer l'assistant via le débogage sans fil, et il n'y a pas d'autre moyen d'enregistrer sur ces versions.",
      "Il ne se met pas à jour tout seul. Google Play ne le connaît pas, donc revenez ici pour les nouvelles versions.",
      "Il ne fonctionne qu'avec One Dialer de Google Play, version 1.0.0-beta.9 ou ultérieure, pas avec une copie installée depuis un fichier.",
      "Votre correspondant n'est pas averti que vous enregistrez. C'est à vous de le faire, et dans certains pays c'est illégal sans son consentement.",
    ],
    setup: "Configurez-le,",
    setupB: "étape par étape.",
    toc: "Sur cette page",
    intro: "Environ cinq minutes, une seule fois. Ensuite, vous enregistrez depuis l'écran d'appel de One Dialer sans jamais rouvrir One Recorder.",
    sections: [
      {
        id: "before",
        title: "Avant de commencer",
        blocks: [
          {
            ul: [
              "Un téléphone sous Android 12 ou version ultérieure, et le Wi-Fi pour la première configuration et à chaque démarrage de l'assistant.",
              "**One Dialer de Google Play**, version 1.0.0-beta.9 ou ultérieure, défini comme app Téléphone par défaut. One Recorder vérifie qu'il communique avec l'app officielle et ignore toute autre.",
              "Quelques mégaoctets libres pour l'app, et de la place pour les enregistrements : environ un demi-mégaoctet par minute d'appel.",
            ],
          },
        ],
      },
      {
        id: "install",
        title: "Installer l'app",
        blocks: [
          {
            ol: [
              "Sur votre téléphone, appuyez sur **Télécharger l'APK** en haut de cette page. Le fichier s'appelle `one-dialer-recorder.apk`.",
              "Ouvrez-le depuis la notification de téléchargement, ou depuis les Téléchargements de votre app Fichiers.",
              "Si Android indique que votre navigateur n'est pas autorisé à installer des apps, appuyez sur **Paramètres**, activez **Autoriser cette source**, puis revenez en arrière.",
              "Appuyez sur **Installer**. Google Play Protect peut proposer d'analyser l'app, puisqu'elle ne vient pas de Play. Laissez-le faire : c'est la même app que celle publiée sur GitHub.",
            ],
          },
        ],
      },
      {
        id: "both",
        title: "Enregistrer les deux voix",
        blocks: [
          { p: "Ouvrez One Recorder : **Enregistrer les deux voix** est en haut, et chaque ligne passe à Prêt au fur et à mesure." },
          {
            ol: [
              "**Notifications.** Autorisez-les d'abord : le code d'association se saisit dans la notification de One Recorder, et vous voyez quand un appel est enregistré.",
              "**Options pour les développeurs.** Si elles sont désactivées, ouvrez **Paramètres › À propos du téléphone** (sur certains téléphones, À propos du téléphone › Informations sur le logiciel) et appuyez sept fois sur **Numéro de build**.",
              "**Associer avec le débogage sans fil.** Appuyez sur la ligne. One Recorder ouvre les options pour les développeurs et affiche une notification. Activez **Débogage sans fil**, ouvrez-le, puis appuyez sur **Associer l'appareil avec un code d'association**.",
              "Gardez ce code à l'écran, déroulez la notification de One Recorder, appuyez sur **Saisir le code** et tapez les six chiffres. One Recorder s'associe et lance son assistant. L'association ne se fait qu'une fois.",
              "Ou évitez la saisie : appuyez d'abord sur **Associer automatiquement** et activez One Recorder dans **Accessibilité**. Il lit lui-même le code dans la fenêtre d'association, puis se désactive. Si Android 13 ou version ultérieure le grise, ouvrez d'abord **Infos sur l'appli › ⋮ › Autoriser les paramètres restreints** de One Recorder.",
              "**Assistant : Prêt.** S'il indique Arrêté, vérifiez que vous êtes en Wi-Fi et appuyez sur **Démarrer**. **Démarrer après un redémarrage** s'active tout seul au premier démarrage de l'assistant.",
            ],
          },
          {
            p: "**Désactiver les options pour les développeurs** est activé par défaut. Une fois l'assistant lancé, One Recorder désactive les options pour les développeurs, le débogage USB et le débogage sans fil, l'un après l'autre, pour que les apps bancaires s'ouvrent, et les réactive un instant chaque fois qu'il doit relancer l'assistant. Si votre téléphone arrête l'assistant quand l'un d'eux se désactive, One Recorder le réactive et le laisse activé, et la ligne indique lequel.",
          },
          {
            p: "**Démarrer sans Wi-Fi** (expérimental, Android 12 à 16, désactivé par défaut) tente de lancer l'assistant après un redémarrage loin du Wi-Fi, pendant deux minutes au plus, via un point d'accès que seul votre téléphone utilise. Il faut que la localisation soit activée, et il demande l'autorisation Appareils à proximité (Android 13 et versions ultérieures) ou Localisation (Android 12) quand vous l'activez. Il peut ne pas fonctionner sur tous les téléphones.",
          },
        ],
      },
      {
        id: "setup",
        title: "Batterie",
        blocks: [
          { p: "**Batterie : sans restriction.** Facultatif, mais recommandé. Cela empêche le téléphone de fermer l'enregistreur pendant qu'il attend un appel." },
        ],
      },
      {
        id: "record",
        title: "Enregistrer un appel",
        blocks: [
          {
            ul: [
              "Pendant un appel, appuyez sur **⋮ › Enregistrer** dans l'écran d'appel de One Dialer. Appuyez à nouveau pour arrêter. L'enregistrement s'arrête aussi tout seul à la fin de l'appel.",
              "La première fois, One Dialer affiche un court avis sur le consentement. L'enregistrement démarre une fois que vous l'avez accepté.",
              "Pour enregistrer automatiquement, ouvrez **Paramètres › Enregistrement d'appel** dans One Dialer. L'enregistrement automatique peut être désactivé, pour tous les appels, les numéros inconnus seulement, ou seulement les contacts que vous choisissez, et une liste **Ne jamais enregistrer** exclut les contacts choisis.",
            ],
          },
        ],
      },
      {
        id: "recordings",
        title: "Vos enregistrements",
        blocks: [
          {
            p: "Retrouvez-les dans One Dialer sous **Appels › ⋮ › Enregistrements**, ou **Paramètres › Enregistrement d'appel**. Ils sont regroupés par jour, avec le nom du contact, et vous pouvez les rechercher, les filtrer (Tous, Marqués, Contacts, Inconnus), les lire, les marquer, les renommer, les partager ou les supprimer.",
          },
          {
            p: "Les fichiers sont stockés dans One Recorder. **Enregistrer sur le téléphone** en copie un dans le dossier `Recordings/One Dialer` de votre téléphone, où vos autres apps peuvent le voir. La **Suppression automatique** peut effacer les enregistrements après 30 ou 90 jours, en gardant toujours ceux qui sont marqués.",
          },
        ],
      },
      {
        id: "how",
        title: "Comment ça marche",
        blocks: [
          {
            p: "La façon la plus propre d'enregistrer un appel est de le prendre directement sur la ligne téléphonique, avec les deux voix à plein volume. Android réserve cela aux apps intégrées au téléphone, et au **shell** : le compte sous lequel les outils de débogage d'Android exécutent leurs commandes. Le débogage sans fil permet à une app du téléphone de lancer un programme sous ce compte, comme le fait Shizuku.",
          },
          {
            p: "C'est ce que fait **Enregistrer les deux voix**. Une fois associé, One Recorder lance un petit assistant depuis sa propre app, en tant que shell. L'assistant ne fait qu'une chose : tant que One Recorder le demande, il enregistre l'appel et renvoie le son par une connexion privée, à l'intérieur du téléphone, dont seul One Recorder a la clé. Il s'arrête quand One Recorder est mis à jour ou désinstallé.",
          },
          { p: "One Dialer indique à One Recorder quand démarrer et s'arrêter. One Recorder enregistre l'audio, conserve les fichiers et ne répond qu'au One Dialer signé par Play." },
        ],
      },
      {
        id: "nomic",
        title: "Pourquoi il n'y a pas de méthode par micro",
        blocks: [
          {
            p: "Les versions précédentes pouvaient aussi enregistrer avec le micro, grâce à un service d'accessibilité. Depuis Android 10, une app qui utilise le micro pendant un appel n'obtient que du silence, et Android ne fait d'exception que pour certaines apps d'accessibilité, dans des cas précis. Les fabricants ferment même celles-là : sur le téléphone que nous avons testé, un vivo sous Android 17, les enregistrements faits ainsi étaient muets, Android coupant le micro pendant tout l'appel.",
          },
          {
            p: "Une méthode qui n'enregistre rien sans prévenir est pire que rien, donc elle a disparu, avec l'autorisation micro, ce service d'accessibilité, et les réglages Amplification du volume et Source du micro qu'elle était seule à utiliser. Enregistrer les deux voix via le débogage sans fil est désormais la seule méthode, et elle enregistre les deux voix à plein volume.",
          },
        ],
      },
      {
        id: "privacy",
        title: "Confidentialité",
        blocks: [
          {
            p: "One Recorder n'enregistre que pendant un appel que vous avez choisi d'enregistrer. L'audio est uniquement sauvegardé dans One Recorder, sur votre téléphone. Il n'est jamais envoyé en ligne, il n'y a pas de compte, et rien sur vous ou vos appels ne quitte le téléphone, sauf si vous partagez vous-même un enregistrement. Les enregistrements sont supprimés quand vous les supprimez ou désinstallez One Recorder.",
          },
          {
            p: "Son association avec le débogage sans fil est une clé conservée dans le stockage privé de One Recorder sur votre téléphone ; elle ne peut pas être sauvegardée ni lue par d'autres apps. L'assistant n'enregistre que des appels pour One Recorder et ne peut rien exécuter d'autre, à part désactiver et réactiver les options pour les développeurs et le débogage. One Recorder n'a pas d'autorisation micro. Son service d'accessibilité facultatif pour l'association ne lit que l'app Paramètres, n'appuie jamais sur rien et se désactive une fois l'association faite ou au bout de cinq minutes. Les autorisations Appareils à proximité ou Localisation ne sont demandées que si vous activez Démarrer sans Wi-Fi, pour ouvrir le point d'accès local. Les lois sur l'enregistrement varient selon les pays, et vous êtes responsable d'obtenir le consentement de votre correspondant quand il est requis.",
          },
          {
            p: "**Mentions légales.** One Recorder est fourni tel quel, sans aucune garantie. Il peut enregistrer les deux voix d'un appel, et les lois sur l'enregistrement des appels varient selon les pays et les régions : certains exigent l'accord de toutes les personnes en ligne, d'autres interdisent tout enregistrement. Vous seul êtes responsable de connaître et de respecter les lois du lieu où vous et votre correspondant vous trouvez, de l'informer et d'obtenir son consentement quand il est requis, et de l'usage que vous faites de vos enregistrements. Syed Arham Raza, qui développe One Recorder et One Dialer, n'est pas responsable de la façon dont vous l'utilisez ni des enregistrements que vous faites avec.",
          },
        ],
      },
      {
        id: "legal",
        title: "Mentions légales",
        blocks: [
          {
            p: "One Recorder est fourni tel quel, sans aucune garantie. Il peut enregistrer les deux voix d'un appel, et les lois sur l'enregistrement des appels varient selon les pays et les régions : certains exigent l'accord de toutes les personnes en ligne, d'autres interdisent tout enregistrement. Vous seul êtes responsable de connaître et de respecter les lois du lieu où vous et votre correspondant vous trouvez, de l'informer et d'obtenir son consentement quand il est requis, et de l'usage que vous faites de vos enregistrements. Syed Arham Raza, qui développe One Recorder et One Dialer, n'est pas responsable de la façon dont vous l'utilisez ni des enregistrements que vous faites avec.",
          },
        ],
      },
      {
        id: "trouble",
        title: "Si ça ne fonctionne pas",
        blocks: [
          {
            ul: [
              "**« Les deux voix en pause » dans One Dialer, ou Assistant : Arrêté :** le téléphone a redémarré loin du Wi-Fi. Connectez-vous au Wi-Fi et appuyez sur **Démarrer** dans One Recorder. Tant qu'il n'est pas lancé, les appels ne peuvent pas être enregistrés. Pas de Wi-Fi à proximité ? Activez le Débogage USB, reliez le téléphone à un ordinateur en USB, lancez-y `adb tcpip 5555`, puis appuyez sur **Démarrer depuis un ordinateur** dans One Recorder et autorisez le débogage. C'est valable jusqu'au redémarrage du téléphone. Pendant ce temps, d'autres appareils sur le même Wi-Fi peuvent demander à se connecter : n'autorisez le débogage que si vous l'avez lancé vous-même.",
              "**Une app bancaire refuse toujours de s'ouvrir :** regardez **Désactiver les options pour les développeurs** dans One Recorder. S'il indique que votre téléphone a besoin que le débogage USB ou sans fil reste activé, cette app le vérifie, et il n'y a pas de solution sur ce téléphone.",
              "**Le code d'association n'est pas accepté :** gardez la fenêtre d'association ouverte pendant que vous tapez le code, sur le même réseau Wi-Fi. Si ça échoue encore, fermez la fenêtre, rouvrez-la pour obtenir un nouveau code et réessayez.",
              "**L'enregistrement n'a qu'une voix, ou rien :** certains téléphones perdent une voix en appel Wi-Fi, et quelques-uns ne permettent pas du tout d'enregistrer la ligne. Essayez le même appel sur le réseau mobile.",
              "**« Les appels ne sont pas enregistrés » dans One Dialer :** l'enregistrement automatique est activé, mais One Recorder n'est pas prêt. Ouvrez-le et corrigez chaque ligne qui n'est pas Prêt, en général l'assistant.",
              "**« L'enregistreur ne fonctionne qu'avec One Dialer de Google Play » :** One Dialer a été installé depuis un fichier, ou il est antérieur à 1.0.0-beta.9. Installez-le depuis Google Play, ou mettez à jour les deux apps.",
              "**Pas d'option Enregistrer sur l'écran d'appel :** One Recorder n'est pas installé. One Dialer masque tout ce qui concerne l'enregistrement tant qu'il ne l'est pas.",
            ],
          },
        ],
      },
      {
        id: "update",
        title: "Le mettre à jour ou le supprimer",
        blocks: [
          {
            ul: [
              "**Pour le mettre à jour,** téléchargez à nouveau l'APK depuis cette page et installez-le par-dessus l'ancien. Vos enregistrements et vos réglages sont conservés.",
              "**Pour le supprimer,** désinstallez One Recorder comme n'importe quelle app. Cela supprime tous les enregistrements qu'il contient, donc sauvegardez d'abord ceux que vous voulez garder sur votre téléphone. One Dialer continue de fonctionner et masque à nouveau ses options d'enregistrement.",
              "Les lois sur l'enregistrement varient selon les pays. Certains exigent l'accord de toutes les personnes en ligne. Vous êtes responsable d'en informer votre correspondant et d'obtenir son consentement quand il est requis.",
            ],
          },
        ],
      },
    ],
  },
  safety: {
    back: "Retour à One Dialer",
    title: "Est-il sûr ?",
    h1: "Est-il",
    h1b: "sûr ?",
    lead: "Oui, et vous n'avez à croire personne sur parole. Le code de One Dialer, la façon dont il est compilé et ce qu'il envoie sont accessibles à tous.",
    code: "Lire le code",
    canTitle: "Ce qu'il peut faire",
    can: [
      "Passer, prendre et terminer des appels via le framework Telecom d'Android, comme l'app Téléphone fournie avec votre téléphone.",
      "Lire et modifier votre historique d'appels et vos contacts, pour afficher les Récents, les noms et les photos. Ils restent sur votre téléphone.",
      "Afficher les notifications d'appel, et l'écran d'appel entrant par-dessus l'écran de verrouillage.",
      "Utiliser l'appareil photo seulement pendant un appel vidéo de l'opérateur, et seulement après vous l'avoir demandé.",
      "Modifier Ne pas déranger seulement si vous activez les Appels VIP et l'autorisez.",
      "Se connecter à Internet pour les rapports de plantage, les statistiques d'utilisation et les notes de version, détaillés plus bas.",
    ],
    cantTitle: "Ce qu'il ne peut pas faire",
    cant: [
      "Utiliser votre micro. Il n'a pas cette autorisation : c'est Android et votre opérateur qui transportent le son de l'appel, pas One Dialer.",
      "Lire vos messages ou connaître votre position. Il n'a pas non plus ces autorisations.",
      "Envoyer en ligne vos appels, votre historique d'appels ou vos contacts. Il n'y a pas de compte ni de serveur One Dialer où les envoyer.",
      "Vous montrer des pubs ou vous suivre pour en afficher. Il n'a pas de pub et n'utilise pas votre identifiant publicitaire.",
    ],
    toc: "Sur cette page",
    copy: "Copier le prompt",
    copied: "Copié",
    sections: [
      {
        id: "open-source",
        title: "Chaque ligne est publique",
        blocks: [
          { p: "One Dialer est open source sous licence GPL-3.0. Tout son code est [sur GitHub]({repo}), où chacun peut le lire, y chercher quoi que ce soit de suspect, ou compiler l'app soi-même." },
          { p: "Chaque modification est une pull request publique, donc rien ne peut être glissé en douce." },
        ],
      },
      {
        id: "built-in-public",
        title: "Compilé en public",
        blocks: [
          { p: "La version de Google Play n'est pas compilée sur l'ordinateur du développeur. Les serveurs de GitHub la compilent à partir du code public avec le [workflow Release]({repo}/actions/workflows/release.yml), et son journal est public." },
          { p: "Avant chaque envoi sur Google Play, le code de cette version est [étiqueté sur GitHub]({repo}/tags), donc chaque version sur Play peut être rapprochée de sa source." },
        ],
      },
      {
        id: "what-leaves",
        title: "Ce qui quitte votre téléphone",
        blocks: [
          { p: "**Vos appels, votre historique d'appels et vos contacts, jamais.** Seuls ces éléments passent par Internet :" },
          {
            ul: [
              "**Rapports de plantage** vers Firebase Crashlytics de Google : la version de l'app, le modèle du téléphone, la version d'Android et l'endroit du code où le plantage s'est produit.",
              "**Statistiques d'utilisation** vers Firebase Analytics de Google : les installations, la fréquence et la durée d'utilisation de l'app, la version de l'app, le modèle du téléphone, la version d'Android, la langue et le pays.",
              "**Rapports de ralentissement**, aussi vers Firebase, quand l'app se fige ou rame fortement : noms des écrans et durées.",
              "**Notes de version**, téléchargées depuis ce site quand Google Play a une mise à jour. Rien vous concernant n'est envoyé.",
            ],
          },
          { p: "Aucun ne contient de numéros de téléphone, de noms de contacts, d'historique d'appels ou de messages. Ils vont chez Google, pas sur un serveur du développeur, et c'est ainsi que les bugs sont trouvés et corrigés. La [politique de confidentialité](/privacy/) détaille tout cela." },
        ],
      },
      {
        id: "check",
        title: "Vérifiez par vous-même",
        blocks: [
          {
            ol: [
              "**Regardez ses autorisations.** Sur votre téléphone, ouvrez Paramètres › Applications › One Dialer › Autorisations. Tout ce qu'il peut utiliser y est listé, et vous pouvez désactiver ce que vous voulez.",
              "**Lisez la section Sécurité des données** sur [la page Google Play de One Dialer]({play}). Google exige qu'elle corresponde à ce que fait l'app.",
              "**Observez son trafic.** Un moniteur réseau comme [PCAPdroid](https://github.com/emanuele-f/PCAPdroid), open source, montre chaque connexion d'une app. Celles de One Dialer ne vont qu'à Firebase de Google et à ce site.",
              "**Lisez le code**, ou demandez à quelqu'un de confiance de le faire. La [liste des autorisations]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) explique pourquoi chacune est là.",
            ],
          },
        ],
      },
      {
        id: "ask-ai",
        title: "Vérifiez-le avec l'IA",
        blocks: [
          { p: "Pas besoin de lire le code vous-même pour le faire vérifier. Un assistant IA comme ChatGPT, Gemini ou Claude peut lire le code de One Dialer et répondre à vos questions, dans votre langue." },
          {
            ol: [
              "**Donnez-lui le code.** Collez le lien vers [One Dialer sur GitHub]({repo}). Si votre assistant ne peut pas ouvrir de liens, téléchargez-y le code (Code › Download ZIP) et envoyez-le, ou collez la [liste des autorisations]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) : elle est courte, et c'est tout ce que l'app a le droit de faire.",
              "**Collez le prompt ci-dessous**, ou posez la question avec vos propres mots.",
              "**Vérifiez ses réponses.** Le prompt lui demande d'indiquer le fichier et la ligne de chacune : allez voir vous-même.",
            ],
          },
          { prompt: "Je veux savoir si l'app Android One Dialer est sûre. Son code source est public : {repo}\n\nLe code de l'app se trouve dans lib/ (l'interface Flutter) et android/ (la couche Kotlin qui communique avec le système téléphonique d'Android). Les autorisations qu'elle demande sont listées dans android/app/src/main/AndroidManifest.xml.\n\nLis le code et dis-moi :\n1. Chaque autorisation de l'app, et ce à quoi le code l'utilise réellement.\n2. Chaque serveur auquel l'app se connecte, et exactement quelles données elle y envoie.\n3. Si mes contacts, mon historique d'appels, mes numéros de téléphone, mes messages, ma position ou l'audio de mes appels sont un jour envoyés hors du téléphone, ou enregistrés là où d'autres apps pourraient les lire.\n4. Quelles bibliothèques ou quels services tiers reçoivent des données, et lesquelles.\n5. Tout ce qui est caché ou obscurci, du code téléchargé et exécuté plus tard, ou un comportement qui ne correspond pas à ce que l'app dit faire.\n\nPour chaque réponse, indique le fichier et la ligne où tu l'as trouvée. Puis donne-moi un court verdict en termes simples, et liste ce que tu n'as pas pu vérifier. Si tu ne peux pas ouvrir le code, dis-le au lieu de deviner." },
          { p: "Puis posez toutes les autres questions que vous voulez, par exemple :" },
          {
            ul: [
              "Cette app envoie-t-elle mes contacts, mon historique d'appels ou mes numéros quelque part ?",
              "À quels serveurs cette app se connecte-t-elle, et que leur envoie-t-elle ?",
              "Cette app affiche-t-elle des pubs ou me suit-elle ?",
              "Y a-t-il dans ce code quelque chose qui semble caché ou suspect ?",
            ],
          },
          { p: "L'IA peut se tromper, et elle ne connaît que le code qu'on lui donne. C'est pourquoi il est utile que ce code soit celui [à partir duquel la version Google Play est compilée](#built-in-public) : ce qu'elle lit est ce qui tourne sur votre téléphone." },
        ],
      },
      {
        id: "questions",
        title: "Toujours un doute ?",
        blocks: [
          { p: "Demandez en public : [ouvrez une issue sur GitHub]({repo}/issues), et la réponse sera là pour tout le monde. Si vous trouvez un problème, signalez-le de la même façon. Ou [écrivez au développeur](mailto:{email})." },
        ],
      },
    ],
  },
};

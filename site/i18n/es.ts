import type { Dict } from "./en";

// Spanish, "tú" like the app. Labels match lib/l10n/app_es.arb and One Recorder's values-es.
export const es: Dict = {
  meta: {
    title: "One Dialer · Teléfono y bloqueo de llamadas para Android",
    description: "Marcador T9 rápido con bloqueo de llamadas, doble SIM y un diseño de cristal esmerilado.",
    released: "Gratis en Google Play.",
    beta: "Ahora en beta cerrada en Google Play.",
    recorderTitle: "One Recorder · One Dialer",
    recorderDescription: "Graba tus llamadas en One Dialer con One Recorder, una pequeña app complementaria que instalas desde esta web. Cómo configurarla y qué esperar.",
    safetyTitle: "¿Es seguro One Dialer? · One Dialer",
    safetyDescription: "Qué puede y qué no puede hacer One Dialer en tu teléfono, qué envía y cómo comprobarlo todo por ti mismo.",
  },
  nav: {
    label: "Sitio",
    whatsNew: "Novedades",
    recorder: "Recorder",
    privacy: "Privacidad",
    getApp: "Descargar la app",
    joinBeta: "Únete a la beta",
    beta: "Beta",
    // The header's menu button on phones, for screen readers.
    menu: "Menú",
    closeMenu: "Cerrar menú",
  },
  stage: {
    headline: ["Llamadas,", "en", "cristal."],
    intro: "Una app de teléfono rápida y privada para Android. T9 inteligente, bloqueo de llamadas y doble SIM, sobre negro puro.",
    small: "Gratis · Sin anuncios · Android 10 o posterior",
    screens: "Pantallas",
    alt: "Pantalla {title} de One Dialer",
  },
  screens: [
    { title: "Teclado", body: "Teclas esmeriladas sobre tus llamadas, con una tecla de llamada para cada SIM." },
    { title: "Llamadas", body: "Las perdidas en rojo, las repetidas agrupadas, las bloqueadas marcadas. El teclado está a un toque." },
    { title: "Contactos", body: "Primero los favoritos, luego un índice A–Z bajo tu pulgar." },
    { title: "Entrante", body: "A pantalla completa, con los colores de quien llama, directamente en la pantalla de bloqueo." },
    { title: "En llamada", body: "Grandes controles de cristal para silenciar, poner en espera, altavoz y teclado." },
  ],
  does: {
    h: "Lo que hace.",
    h2: "Y lo que no.",
    items: [
      { title: "Bloquea antes de sonar", text: "Números privados, desconocidos o cualquiera que no esté en tus contactos. Además de la lista de bloqueo de tu teléfono." },
      { title: "Doble SIM, bien hecha", text: "Una SIM para cada contacto, una SIM predeterminada o preguntar siempre. La tecla de llamada muestra qué SIM usas." },
      { title: "Una app de teléfono de verdad", text: "Cada llamada pasa por el framework Telecom de Android, así que las llamadas se comportan igual que con el marcador del sistema." },
      { title: "Se queda en tu teléfono", text: "Sin cuenta, sin anuncios. Tus llamadas y contactos nunca salen del dispositivo." },
      { title: "Código abierto", text: "GPL-3.0. Lee el código, informa de un error o añade tu idioma." },
    ],
    github: "One Dialer en GitHub",
  },
  smooth: {
    h: "Fluido en",
    h2: "cualquier teléfono.",
    text: "Al abrirla por primera vez, One Dialer lee el chip de tu teléfono y elige un nivel de efectos visuales, que puedes cambiar en Ajustes. Prueba aquí los tres niveles: el cristal de esta página los sigue, incluidos el teclado y la placa de arriba.",
  },
  levels: {
    label: "Efectos visuales",
    full: { label: "Todos", text: "Cristal esmerilado con su brillo en los bordes. Los chips de gama alta empiezan aquí." },
    reduced: { label: "Reducidos", text: "Un relleno translúcido plano sobre un único desenfoque compartido. Los chips de gama media empiezan aquí." },
    off: { label: "Sin", text: "Rellenos sólidos y nada de desenfoque. Los chips económicos y los teléfonos con poca memoria empiezan aquí." },
  },
  keypad: {
    hint: "Prueba 3662 en las teclas",
    none: "Nadie con ese nombre o número.",
    delete: "Borrar",
  },
  whatsNew: {
    h: "Novedades.",
    beta: "Beta {n}",
    version: "Versión {v}",
    note: "Las notas de la versión solo están en inglés.",
  },
  get: {
    h: "Consigue One Dialer.",
    h2: "Gratis en Google Play.",
    text: "Instálala como cualquier otra app y, cuando te lo pida, elige One Dialer como app de teléfono predeterminada. Android 10 o posterior.",
  },
  join: {
    h: "Únete a la beta.",
    h2: "Dos pasos.",
    text: "One Dialer está en pruebas cerradas en Google Play. Únete al grupo de testers y luego instálala desde Play como cualquier otra app.",
    step: "Paso {n}: ",
    group: {
      title: "Únete al grupo de Google",
      text: "Abre el grupo y toca Unirse al grupo. Así tu cuenta de Google entra en la lista de testers.",
      note: "Usa la misma cuenta de Google con la que has iniciado sesión en Play Store en tu teléfono.",
      cta: "Unirme al grupo",
    },
    tester: {
      title: "Hazte tester en Google Play",
      text: "Abre la página de pruebas, toca Convertirse en tester, luego Descárgala en Google Play e instálala.",
      note: "Después de unirte al grupo, puede tardar unos minutos en dejarte entrar esta página.",
      cta: "Hacerme tester",
    },
  },
  apk: {
    title: "¿Tienes One Dialer como archivo APK?",
    text: "Las copias compartidas como archivo, o sacadas de un teléfono con otra app, no son oficiales. No reciben actualizaciones y podrían estar modificadas.",
    released: "Desinstálala e instálala desde Google Play.",
    beta: "Desinstálala y únete desde aquí.",
  },
  faq: {
    h: "Preguntas,",
    h2: "respondidas.",
    items: [
      {
        beta: true,
        q: "¿Por qué una beta cerrada?",
        a: "Google Play pide que un grupo de personas pruebe las apps nuevas antes de hacerlas públicas. Unirte ayuda a One Dialer a llegar ahí, y recibes cada actualización antes que nadie.",
      },
      {
        beta: true,
        q: "El enlace de Play dice que la app no está disponible.",
        a: "Comprueba que te uniste al grupo de Google con la misma cuenta de Google que usas en Play Store en tu teléfono. Después de unirte, el enlace de pruebas puede tardar unos minutos en funcionar.",
      },
      { q: "¿En qué teléfonos funciona?", a: "Android 10 o posterior. Para hacer y recibir llamadas, elige One Dialer como app de teléfono predeterminada cuando te lo pida." },
      { q: "¿Es gratis? ¿Tiene anuncios?", a: "Es gratis y no tiene anuncios." },
      {
        q: "¿Mis llamadas y contactos salen de mi teléfono?",
        a: "No. Tu historial de llamadas y tus contactos se quedan en tu teléfono. La política de privacidad indica exactamente qué se envía, como los informes de fallos.",
      },
      {
        q: "¿Es seguro One Dialer?",
        a: "Sí. Su código es público, la versión de Google Play se compila a partir de ese código en los servidores de GitHub, y tus llamadas y contactos nunca salen de tu teléfono. [Compruébalo tú mismo](/es/safety/).",
      },
      {
        q: "Tengo One Dialer como archivo APK.",
        a: "Esa copia no es oficial: no recibirá actualizaciones y podría estar modificada. Desinstálala y luego instala One Dialer desde Google Play.",
        aBeta: "Esa copia no es oficial: no recibirá actualizaciones y podría estar modificada. Desinstálala y luego únete aquí a la beta para conseguirla desde Google Play.",
      },
      { beta: true, q: "¿Cómo salgo de la beta?", a: "Abre el enlace de pruebas de Google Play y elige Abandonar el programa; después desinstala la app si quieres." },
    ],
  },
  play: "Consíguela en Google Play",
  footer: {
    bug: "¿Has encontrado un error?",
    idea: "¿Tienes una idea?",
    feature: "Pedir una función",
    report: "Informar de un error",
    label: "Pie de página",
    recorder: "One Recorder",
    privacy: "Política de privacidad (inglés)",
    safety: "¿Es seguro?",
    contact: "Contacto",
    language: "Idioma",
  },
  recorder: {
    back: "Volver a One Dialer",
    title: "One Recorder",
    h1: "One",
    h1b: "Recorder.",
    lead: "Grabación de llamadas para One Dialer. Es una app aparte, así que One Dialer de Google Play nunca graba nada por sí misma.",
    download: "Descargar APK",
    downloadNote: "Última versión, desde GitHub Releases · Android 12 o posterior",
    prosTitle: "Lo que obtienes",
    pros: [
      "Las dos partes de la llamada a volumen completo, en Android 12 o posterior: tú y la otra persona, con el auricular, el altavoz, Bluetooth o auriculares. Sin root, sin ordenador, sin una app Shizuku aparte.",
      "Tras un reinicio vuelve a arrancar sola en cuanto estás en una Wi-Fi.",
      "Sin permiso de micrófono y sin servicio de accesibilidad. One Recorder graba la propia llamada, solo durante las llamadas que grabas.",
      "Las grabaciones se quedan en tu teléfono. No se sube nada, no hay cuenta ni anuncios.",
      "Graba cuando quieras o automáticamente: todas las llamadas, los números desconocidos o solo los contactos que elijas.",
      "Tus grabaciones viven en One Dialer, con nombres de contacto, búsqueda, estrellas, compartir y eliminación automática.",
      "Código abierto, como One Dialer. Cualquiera puede comprobar lo que hace.",
    ],
    consTitle: "Qué esperar",
    cons: [
      "Grabar las dos partes necesita activar una vez las Opciones para desarrolladores y la Depuración inalámbrica, y Wi-Fi cada vez que arranca. Si no puede volver a arrancar tras un reinicio (sin Wi-Fi, u Opciones para desarrolladores desactivadas), lo inicias tocando en One Recorder.",
      "Algunas apps de bancos y pagos no se abren mientras las Opciones para desarrolladores están activadas.",
      "En algunos teléfonos, las llamadas por Wi-Fi solo graban una parte. Es cosa del controlador de audio del teléfono, no de One Recorder.",
      "Necesita Android 12 o posterior. Android 10 y 11 no pueden iniciar el servicio por Depuración inalámbrica, y ahí no hay otra forma de grabar.",
      "No se actualiza sola. Google Play no la conoce, así que vuelves aquí a por las versiones nuevas.",
      "Solo funciona con One Dialer de Google Play, versión 1.0.0-beta.9 o posterior, no con una copia instalada desde un archivo.",
      "A la otra persona no se le avisa de que grabas. Eso depende de ti, y en algunos lugares es ilegal sin su consentimiento.",
    ],
    setup: "Configúrala,",
    setupB: "paso a paso.",
    toc: "En esta página",
    intro: "Unos cinco minutos, una sola vez. Después grabas desde la pantalla de llamada de One Dialer y no vuelves a abrir One Recorder.",
    sections: [
      {
        id: "before",
        title: "Antes de empezar",
        blocks: [
          {
            ul: [
              "Un teléfono con Android 12 o posterior, y Wi-Fi para la primera configuración y cada vez que el servicio arranca.",
              "**One Dialer de Google Play**, versión 1.0.0-beta.9 o posterior, como app de teléfono predeterminada. One Recorder comprueba que habla con la app oficial e ignora cualquier otra.",
              "Unos megas libres para la app, y espacio para grabaciones: aproximadamente medio mega por minuto de llamada.",
            ],
          },
        ],
      },
      {
        id: "install",
        title: "Instala la app",
        blocks: [
          {
            ol: [
              "En tu teléfono, toca **Descargar APK** arriba en esta página. El archivo se llama `one-dialer-recorder.apk`.",
              "Ábrelo desde la notificación de descarga o desde Descargas en tu app de Archivos.",
              "Si Android dice que tu navegador no puede instalar apps, toca **Ajustes**, activa **Permitir de esta fuente** y vuelve atrás.",
              "Toca **Instalar**. Google Play Protect puede ofrecerse a analizar la app, ya que no viene de Play. Déjale; es la misma app publicada en GitHub.",
            ],
          },
        ],
      },
      {
        id: "both",
        title: "Grabar las dos partes",
        blocks: [
          { p: "Abre One Recorder: **Grabar las dos partes** está arriba, y cada fila pasa a Listo según avanzas." },
          {
            ol: [
              "**Opciones para desarrolladores.** Si están desactivadas, abre **Ajustes › Información del teléfono** (en algunos teléfonos, Información del teléfono › Información de software) y toca siete veces **Número de compilación**.",
              "**Vincular con Depuración inalámbrica.** Toca la fila. One Recorder abre las Opciones para desarrolladores y muestra una notificación. Activa **Depuración inalámbrica**, ábrela y toca **Vincular dispositivo con un código de vinculación**.",
              "Deja ese código en pantalla, despliega la notificación de One Recorder, toca **Introducir código** y escribe los seis dígitos. One Recorder se vincula e inicia su servicio. Solo se vincula una vez.",
              "**Servicio de grabación: listo.** Si dice que no se está ejecutando, asegúrate de estar en una Wi-Fi y toca la fila para iniciarlo. **Iniciar tras reiniciar** se activa sola la primera vez que arranca el servicio.",
            ],
          },
          {
            p: "Puedes volver a desactivar la Depuración inalámbrica: One Recorder la enciende un momento cuando necesita iniciar el servicio, y después la apaga. Si tu teléfono detiene el servicio al apagarse la Depuración inalámbrica, One Recorder la deja encendida.",
          },
        ],
      },
      {
        id: "setup",
        title: "Notificaciones y batería",
        blocks: [
          {
            ol: [
              "**Notificaciones.** Permítelas, para ver cuándo se está grabando una llamada.",
              "**Batería: sin restricciones.** Opcional, pero recomendado. Evita que el teléfono cierre la grabadora mientras espera una llamada.",
            ],
          },
        ],
      },
      {
        id: "record",
        title: "Graba una llamada",
        blocks: [
          {
            ul: [
              "Durante una llamada, toca **⋮ › Grabar** en la pantalla de llamada de One Dialer. Vuelve a tocarlo para parar. La grabación también se detiene sola cuando termina la llamada.",
              "La primera vez, One Dialer muestra un breve aviso sobre el consentimiento. La grabación empieza cuando lo aceptas.",
              "Para grabar automáticamente, abre **Ajustes › Grabación de llamadas** en One Dialer. La grabación automática puede estar desactivada o grabar todas las llamadas, solo los números desconocidos o solo los contactos que elijas, y una lista **No grabar nunca** deja fuera los contactos que quieras.",
            ],
          },
        ],
      },
      {
        id: "recordings",
        title: "Tus grabaciones",
        blocks: [
          {
            p: "Las encuentras en One Dialer en **Llamadas › ⋮ › Grabaciones**, o en **Ajustes › Grabación de llamadas**. Están agrupadas por día, con el nombre del contacto, y puedes buscarlas, filtrarlas (Todo, Destacadas, Contactos, Desconocidos), reproducirlas, destacarlas, renombrarlas, compartirlas o eliminarlas.",
          },
          {
            p: "Los archivos viven dentro de One Recorder. **Guardar en el teléfono** copia uno a la carpeta `Recordings/One Dialer` de tu teléfono, donde tus otras apps pueden verlo. La **Eliminación automática** puede borrar grabaciones tras 30 o 90 días, conservando siempre las destacadas.",
          },
        ],
      },
      {
        id: "how",
        title: "Cómo funciona",
        blocks: [
          {
            p: "La forma más limpia de grabar una llamada es directamente desde la línea, con las dos voces a volumen completo. Android lo reserva para las apps integradas en el teléfono y para la **shell**: la cuenta con la que las herramientas de depuración de Android ejecutan comandos. La Depuración inalámbrica permite que una app del teléfono inicie un programa con esa cuenta, como hace Shizuku.",
          },
          {
            p: "Eso es lo que hace **Grabar las dos partes**. Una vez vinculada, One Recorder inicia desde su propia app un pequeño servicio como shell. El servicio hace una sola cosa: mientras One Recorder se lo pide, graba la llamada y devuelve el sonido por una conexión privada dentro del teléfono cuya llave solo tiene One Recorder. Se detiene cuando One Recorder se actualiza o se desinstala.",
          },
          { p: "One Dialer le dice a One Recorder cuándo empezar y parar. One Recorder graba el audio, guarda los archivos y solo responde al One Dialer firmado por Play." },
        ],
      },
      {
        id: "nomic",
        title: "Por qué no hay método con micrófono",
        blocks: [
          {
            p: "Las versiones anteriores también podían grabar con el micrófono, mediante un servicio de accesibilidad. Desde Android 10, una app que usa el micrófono durante una llamada solo recibe silencio, y Android solo hace una excepción con algunas apps de accesibilidad, en casos concretos. Los fabricantes cierran incluso esos: en el teléfono que probamos, un vivo con Android 17, las grabaciones hechas así salían mudas, con Android silenciando el micrófono durante toda la llamada.",
          },
          {
            p: "Un método que en silencio no graba nada es peor que ninguno, así que se ha eliminado, junto con el permiso de micrófono, el servicio de accesibilidad y los ajustes Aumento de volumen y Fuente del micrófono que solo usaba él. Grabar las dos partes por Depuración inalámbrica es ahora la única forma, y graba las dos voces a volumen completo.",
          },
        ],
      },
      {
        id: "privacy",
        title: "Privacidad",
        blocks: [
          { p: "Esta traducción es orientativa: el texto en inglés de esta página es el que vale." },
          {
            p: "One Recorder solo graba mientras hay una llamada que has elegido grabar. El audio se guarda únicamente dentro de One Recorder en tu teléfono. Nunca se sube, no hay cuenta, y nada sobre ti o tus llamadas sale del teléfono salvo que compartas tú una grabación. Las grabaciones se borran cuando las eliminas o desinstalas One Recorder.",
          },
          {
            p: "Su vinculación con la Depuración inalámbrica es una llave guardada en el almacenamiento privado de One Recorder en tu teléfono; no se puede incluir en copias de seguridad ni la pueden leer otras apps. El servicio solo graba llamadas para One Recorder y no puede ejecutar nada más. One Recorder no tiene permiso de micrófono ni servicio de accesibilidad. Las leyes sobre grabación varían según el país, y eres responsable de obtener el consentimiento de la otra persona cuando se exija.",
          },
          {
            p: "**Aviso legal.** One Recorder se ofrece tal cual, sin ninguna garantía. Puede grabar las dos partes de una llamada, y las leyes sobre grabación de llamadas varían según el país y la región: en algunos lugares todos los participantes deben estar de acuerdo, y en otros no se permite grabar en absoluto. Solo tú eres responsable de conocer y cumplir las leyes del lugar donde estáis tú y la otra persona, de avisarla y obtener su consentimiento cuando se exija, y del uso que hagas de tus grabaciones. Syed Arham Raza, que crea One Recorder y One Dialer, no es responsable de cómo la uses ni de ninguna grabación que hagas con ella.",
          },
        ],
      },
      {
        id: "legal",
        title: "Aviso legal",
        blocks: [
          { p: "Esta traducción es orientativa: el texto en inglés de esta página es el que vale." },
          {
            p: "One Recorder se ofrece tal cual, sin ninguna garantía. Puede grabar las dos partes de una llamada, y las leyes sobre grabación de llamadas varían según el país y la región: en algunos lugares todos los participantes deben estar de acuerdo, y en otros no se permite grabar en absoluto. Solo tú eres responsable de conocer y cumplir las leyes del lugar donde estáis tú y la otra persona, de avisarla y obtener su consentimiento cuando se exija, y del uso que hagas de tus grabaciones. Syed Arham Raza, que crea One Recorder y One Dialer, no es responsable de cómo la uses ni de ninguna grabación que hagas con ella.",
          },
        ],
      },
      {
        id: "trouble",
        title: "Si no funciona",
        blocks: [
          {
            ul: [
              "**One Dialer dice que la grabación está en pausa, o el servicio no se está ejecutando:** el teléfono se reinició sin Wi-Fi, o se desactivaron las Opciones para desarrolladores. Conéctate a una Wi-Fi e inicia el servicio en One Recorder. Hasta que se ejecute, no se pueden grabar llamadas. ¿No hay Wi-Fi cerca? Activa la depuración USB, conecta un ordenador por USB, ejecuta en él `adb tcpip 5555`, luego toca **Iniciar desde un ordenador** en One Recorder y permite la depuración. Dura hasta que el teléfono se reinicie. Mientras tanto, otros dispositivos en la misma Wi-Fi pueden pedir conectarse, así que permite la depuración solo si la iniciaste tú.",
              "**No se acepta el código de vinculación:** deja abierto el cuadro de vinculación mientras escribes el código, en la misma red Wi-Fi. Si sigue fallando, cierra el cuadro, vuelve a abrirlo para un código nuevo e inténtalo otra vez.",
              "**La grabación solo tiene una voz, o nada:** algunos teléfonos pierden una parte en las llamadas por Wi-Fi, y unos pocos no permiten grabar la línea en absoluto. Prueba la misma llamada por la red móvil.",
              "**One Dialer dice que no se están grabando las llamadas:** la grabación automática está activada pero One Recorder no está listo. Ábrelo y arregla cualquier fila que no esté Lista, normalmente el servicio.",
              "**One Dialer dice que la grabadora solo funciona con One Dialer de Google Play:** One Dialer se instaló desde un archivo o es anterior a la 1.0.0-beta.9. Instálala desde Google Play o actualiza las dos apps.",
              "**No aparece la opción Grabar en la pantalla de llamada:** One Recorder no está instalado. One Dialer oculta todo lo relacionado con la grabación hasta que lo esté.",
            ],
          },
        ],
      },
      {
        id: "update",
        title: "Actualizarla o quitarla",
        blocks: [
          {
            ul: [
              "**Para actualizarla,** vuelve a descargar el APK desde esta página e instálalo sobre el anterior. Tus grabaciones y ajustes se mantienen.",
              "**Para quitarla,** desinstala One Recorder como cualquier app. Eso borra todas las grabaciones que contiene, así que guarda antes en el teléfono las que quieras conservar. One Dialer sigue funcionando y vuelve a ocultar sus opciones de grabación.",
              "Las leyes sobre grabación varían según el país. En algunos todos los participantes deben estar de acuerdo. Eres responsable de avisar a la otra persona y obtener su consentimiento cuando se exija.",
            ],
          },
        ],
      },
    ],
  },
  safety: {
    back: "Volver a One Dialer",
    title: "¿Es seguro?",
    h1: "¿Es",
    h1b: "seguro?",
    lead: "Sí, y no tienes que fiarte de la palabra de nadie. El código de One Dialer, cómo se compila y lo que envía están a la vista de cualquiera.",
    code: "Leer el código",
    canTitle: "Lo que puede hacer",
    can: [
      "Hacer, contestar y colgar llamadas a través del framework Telecom de Android, como la app de teléfono que trae tu móvil.",
      "Leer y editar tu historial de llamadas y tus contactos, para mostrar Recientes, nombres y fotos. Se quedan en tu teléfono.",
      "Mostrar notificaciones de llamada y la pantalla de llamada entrante sobre la pantalla de bloqueo.",
      "Usar la cámara solo durante una videollamada del operador, y solo después de pedírtelo.",
      "Cambiar No molestar solo si activas las llamadas VIP y lo permites.",
      "Conectarse a internet para informes de fallos, estadísticas de uso y notas de la versión, que se detallan más abajo.",
    ],
    cantTitle: "Lo que no puede hacer",
    cant: [
      "Usar tu micrófono. No tiene ese permiso: el sonido de la llamada lo llevan Android y tu operador, no One Dialer.",
      "Leer tus mensajes ni ver tu ubicación. Tampoco tiene esos permisos.",
      "Subir tus llamadas, tu historial ni tus contactos. No hay cuenta ni servidor de One Dialer al que enviarlos.",
      "Mostrarte anuncios ni rastrearte para ellos. No tiene anuncios y no usa tu ID de publicidad.",
    ],
    toc: "En esta página",
    copy: "Copiar prompt",
    copied: "Copiado",
    sections: [
      {
        id: "open-source",
        title: "Cada línea es pública",
        blocks: [
          { p: "One Dialer es de código abierto con licencia GPL-3.0. Todo su código está [en GitHub]({repo}), donde cualquiera puede leerlo, buscar algo sospechoso o compilar la app por su cuenta." },
          { p: "Cada cambio es una pull request pública, así que nada se puede colar a escondidas." },
        ],
      },
      {
        id: "built-in-public",
        title: "Compilada en público",
        blocks: [
          { p: "La versión de Google Play no se compila en el ordenador del desarrollador. La compilan los servidores de GitHub a partir del código público con el [flujo de publicación]({repo}/actions/workflows/release.yml), y su registro es público." },
          { p: "Antes de cada subida a Google Play, el código de esa versión se [etiqueta en GitHub]({repo}/tags), así que cada versión de Play se puede cotejar con su código." },
        ],
      },
      {
        id: "what-leaves",
        title: "Qué sale de tu teléfono",
        blocks: [
          { p: "**Tus llamadas, tu historial y tus contactos, nunca.** Por internet solo sale esto:" },
          {
            ul: [
              "**Informes de fallos** a Firebase Crashlytics de Google: la versión de la app, el modelo del teléfono, la versión de Android y el punto del código donde falló.",
              "**Estadísticas de uso** a Firebase Analytics de Google: instalaciones, con qué frecuencia y durante cuánto tiempo se usa la app, la versión de la app, el modelo del teléfono, la versión de Android, el idioma y el país.",
              "**Informes de lentitud**, también a Firebase, cuando la app se congela o va muy lenta: nombres de pantallas y tiempos.",
              "**Notas de la versión**, descargadas de este sitio web cuando Google Play tiene una actualización. No se envía nada sobre ti.",
            ],
          },
          { p: "Ninguno incluye números de teléfono, nombres de contactos, historial de llamadas ni mensajes. Van a Google, no a un servidor del desarrollador, y sirven para encontrar y corregir errores. La [política de privacidad](/privacy/) (en inglés) lo detalla todo." },
        ],
      },
      {
        id: "check",
        title: "Compruébalo tú mismo",
        blocks: [
          {
            ol: [
              "**Mira sus permisos.** En tu teléfono, abre Ajustes › Aplicaciones › One Dialer › Permisos. Ahí está todo lo que puede usar, y puedes desactivar lo que quieras.",
              "**Lee la sección Seguridad de los datos** en la [página de One Dialer en Google Play]({play}). Google exige que coincida con lo que hace la app.",
              "**Observa su tráfico.** Un monitor de red como [PCAPdroid](https://github.com/emanuele-f/PCAPdroid), de código abierto, muestra cada conexión que hace una app. Las de One Dialer van solo a Firebase de Google y a este sitio web.",
              "**Lee el código**, o pide a alguien de confianza que lo haga. La [lista de permisos]({repo}/blob/main/android/app/src/main/AndroidManifest.xml) explica para qué sirve cada uno.",
            ],
          },
        ],
      },
      {
        id: "ask-ai",
        title: "Compruébalo con IA",
        blocks: [
          { p: "No hace falta que leas el código tú mismo para que lo revisen. Un asistente de IA como ChatGPT, Gemini o Claude puede leer el código de One Dialer y responder tus preguntas sobre él, en tu idioma." },
          {
            ol: [
              "**Dale el código.** Pega el enlace a [One Dialer en GitHub]({repo}). Si tu asistente no abre enlaces, descarga allí el código (Code › Download ZIP) y súbelo, o pega la [lista de permisos]({repo}/blob/main/android/app/src/main/AndroidManifest.xml): es corta y es todo lo que la app puede hacer.",
              "**Pega el prompt de abajo**, o pregunta con tus propias palabras.",
              "**Revisa sus respuestas.** El prompt le pide el archivo y la línea de cada una: míralo tú mismo.",
            ],
          },
          { prompt: "Quiero saber si la app de Android One Dialer es segura. Su código fuente es público: {repo}\n\nEl código de la app está en lib/ (la interfaz en Flutter) y android/ (la parte en Kotlin que se comunica con el sistema telefónico de Android). Los permisos que pide están en android/app/src/main/AndroidManifest.xml.\n\nLee el código y dime:\n1. Cada permiso que tiene la app y para qué lo usa realmente el código.\n2. Cada servidor al que se conecta la app y qué datos le envía exactamente.\n3. Si mis contactos, mi historial de llamadas, números de teléfono, mensajes, ubicación o el audio de las llamadas salen alguna vez del teléfono, o se guardan donde otras apps podrían leerlos.\n4. Qué bibliotecas o servicios de terceros reciben datos, y cuáles.\n5. Cualquier cosa oculta u ofuscada, código que se descarga y se ejecuta después, o un comportamiento que no coincida con lo que la app dice que hace.\n\nEn cada respuesta, indica el archivo y la línea donde lo encontraste. Después dame una conclusión breve en palabras sencillas y enumera lo que no pudiste comprobar. Si no puedes abrir el código, dilo en lugar de adivinar." },
          { p: "Después pregunta lo que quieras saber, por ejemplo:" },
          {
            ul: [
              "¿Esta app envía mis contactos, mi historial de llamadas o números de teléfono a algún sitio?",
              "¿A qué servidores se conecta esta app y qué les envía?",
              "¿Esta app muestra anuncios o me rastrea?",
              "¿Hay algo en este código que parezca oculto o sospechoso?",
            ],
          },
          { p: "La IA puede equivocarse y solo conoce el código que le das. Por eso importa que sea el mismo código con el que se [compila la versión de Google Play](#built-in-public): lo que lee es lo que tienes en el teléfono." },
        ],
      },
      {
        id: "questions",
        title: "¿Aún tienes dudas?",
        blocks: [
          { p: "Pregunta en público: [abre una incidencia en GitHub]({repo}/issues) y la respuesta quedará a la vista de todos. Si encuentras algo mal, infórmalo igual. O [escribe al desarrollador](mailto:{email})." },
        ],
      },
    ],
  },
};

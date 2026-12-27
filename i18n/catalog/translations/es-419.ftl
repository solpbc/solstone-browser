browser.about.block = extensión de solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    [one] hace { $count } día
    [many] hace { $count } días
   *[other] hace { $count } días
}

browser.about.extensionversion = extensión de solstone { $value1 }

browser.about.hoursago = { $count ->
    [one] hace { $count } hora
    [many] hace { $count } horas
   *[other] hace { $count } horas
}

browser.about.journalunknown = versión del diario desconocida

browser.about.justnow = justo ahora

browser.about.lastseen = { $space }· visto por última vez { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    [one] hace { $count } minuto
    [many] hace { $count } minutos
   *[other] hace { $count } minutos
}

browser.brand.name = solstone

browser.chrome.addthissite = agregar este sitio

browser.chrome.dismiss = descartar

browser.chrome.inyourbrowser = en tu navegador

browser.chrome.itgoesto = va a

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] para incluir un sitio, selecciona Permitir en la configuración de sitios web de Safari para solstone.
    [safari-mobile] para incluir un sitio, selecciona Permitir en Configuración > Apps > Safari > Extensiones > solstone.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] si un sitio está en "No permitir" en la configuración de sitios web de Safari, sigue desactivado.
    [safari-mobile] si un sitio está en "No permitir" en Configuración > Apps > Safari > Extensiones > solstone, sigue desactivado.
}

browser.copy.addblockedbelow = Safari no preguntará por { $arg1 } mientras permite { $under }. para agregar { $arg3 }, ponlo en Permitir en la configuración de sitios web de Safari.

browser.copy.adddenied = permiso denegado. nada agregado.

browser.copy.added = { $scope ->
   *[exact] se agregó { $host }.
    [whole] se agregaron todos los sitios y páginas de { $host }.
}

browser.copy.addedjoined = { $scope ->
   *[exact] se agregó { $host }.
    [whole] se agregaron todos los sitios y páginas de { $host }.
}

browser.copy.addhelp = al agregar bank.com, compartes todos sus sitios y páginas (www.bank.com, login.bank.com). para compartir solo una parte, agrega su dirección, como mail.google.com.

browser.copy.addhelpjoined = { $browser ->
    [firefox] un sitio que permites en la propia configuración de Firefox también está activado.
    [edge] un sitio que permites en la propia configuración de Edge también está activado.
    [chrome] un sitio que permites en la propia configuración de Chrome también está activado.
    [safari] un sitio que permites en la propia configuración de Safari también está activado.
   *[other] un sitio que permites en la propia configuración de tu navegador también está activado.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] un sitio que permites en la propia configuración de Firefox también se agrega aquí.
    [edge] un sitio que permites en la propia configuración de Edge también se agrega aquí.
    [chrome] un sitio que permites en la propia configuración de Chrome también se agrega aquí.
    [safari] un sitio que permites en la propia configuración de Safari también se agrega aquí.
   *[other] un sitio que permites en la propia configuración de tu navegador también se agrega aquí.
}

browser.copy.addnotnow = ahora no se puede agregar. arriba dice por qué.

browser.copy.allowin = { $browser ->
    [firefox] permitir en Firefox
    [edge] permitir en Edge
    [chrome] permitir en Chrome
    [safari] permitir en Safari
   *[other] permitir en tu navegador
}

browser.copy.allowsallofbutthe = { $value1 } permite el acceso a todo { $value2 }, pero la extensión de solstone solo recibe la parte que agregaste. si compartes todo ese sitio, puedes incluir mensajes de sitios de correo y chat y palabras que escribiste sin enviar. todo eso va a tu diario.

browser.copy.allowseverywebsitesoevery = { $value1 } permite todos los sitios web, así que todos los sitios están activados, salvo lo que dejas fuera.

browser.copy.allowsmoreofsomesites = { $value1 } permite el acceso a otras partes de algunos sitios que agregaste, como { $value2 }, pero la extensión de solstone solo recibe las partes que agregaste. si compartes esos sitios completos, puedes incluir mensajes de sitios de correo y chat y palabras que escribiste sin enviar. todo eso va a tu diario.

browser.copy.allowsmorethanyoursites = { $value1 } permite más que tus sitios. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } permite usar la extensión de solstone en todos los sitios web, pero la extensión solo recibe los que agregaste. al compartir todos los sitios, incluyes los mensajes de sitios de correo y chat y las palabras que escribiste sin enviar. todo eso va a tu diario.

browser.copy.allowsthesolstoneextensionon2 = { $value1 } permite usar la extensión de solstone en sitios que no agregaste, como { $value2 }, pero la extensión solo recibe los que agregaste. si compartes también los sitios que no agregaste, puedes incluir mensajes de sitios de correo y chat y palabras que escribiste sin enviar. todo eso va a tu diario.

browser.copy.allsitesandpagesare = los sitios y páginas de { $value1 } ya no quedan fuera.

browser.copy.alreadyallowseverywebsiteso = { $value1 } ya permite todos los sitios web, así que aceptar comparte todos los sitios. para elegir sitios uno por uno en su lugar, cambia eso en { $value2 } primero.

browser.copy.appleftoutaway = la app de solstone también lo deja fuera.

browser.copy.appleftoutsiteson = queda fuera de tu diario, incluida esta ventana del navegador en tu pantalla y la actividad.

browser.copy.appleftoutunreadable = la extensión de solstone lo deja fuera. la app de solstone ahora no puede leer las direcciones de { $value1 }. hasta que pueda leerlas, { $value1 } queda fuera de lo que la app recibe de tu pantalla.

browser.copy.apponlyleftout = dejado fuera en la app de solstone

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] tu navegador
}

browser.copy.checkagain = revisar de nuevo

browser.copy.checking = { $browser ->
    [firefox] revisando Firefox…
    [edge] revisando Edge…
    [chrome] revisando Chrome…
    [safari] revisando Safari…
   *[other] revisando tu navegador…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] no se pudo revisar qué permite Firefox. vuelve a intentarlo.
    [edge] no se pudo revisar qué permite Edge. vuelve a intentarlo.
    [chrome] no se pudo revisar qué permite Chrome. vuelve a intentarlo.
    [safari] no se pudo revisar qué permite Safari. vuelve a intentarlo.
   *[other] no se pudo revisar qué permite tu navegador. vuelve a intentarlo.
}

browser.copy.couldntstart = no se pudo iniciar en tus sitios

browser.copy.deniednote = { $surface ->
   *[safari-desktop] para incluirlo, selecciona Permitir en la configuración de sitios web de Safari.
    [safari-mobile] para incluirlo, selecciona Permitir en Configuración > Apps > Safari > Extensiones > solstone.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox no permite que esta extensión reciba estos sitios:
    [edge] Edge no permite que esta extensión reciba estos sitios:
    [chrome] Chrome no permite que esta extensión reciba estos sitios:
    [safari] Safari está denegando estos sitios, así que no se reciben:
   *[other] tu navegador no permite que esta extensión reciba estos sitios:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox deniega el acceso a este sitio
    [edge] Edge deniega el acceso a este sitio
    [chrome] Chrome deniega el acceso a este sitio
    [safari] Safari deniega el acceso a este sitio
   *[other] tu navegador deniega el acceso a este sitio
}

browser.copy.desktopactivityon = la extensión de solstone no recibe este sitio. la actividad del navegador sigue llegando a tu diario.

browser.copy.desktopscreenon = la extensión de solstone no está recibiendo este sitio. tu pantalla igual va a tu diario.

browser.copy.disclosure = { $place ->
   *[computer] adónde va: nada sale de este navegador salvo hacia la app de solstone en esta computadora. de ahí va a tu diario por la conexión que la app de solstone ya usa.
    [iphone] adónde va: nada sale de este navegador salvo hacia la app de solstone en este iphone. de ahí va a tu diario por la conexión que la app de solstone ya usa. la extensión de solstone sigue recibiendo los sitios que permites mientras la app de solstone está cerrada. lo que recibe espera en este iphone y va a tu diario la próxima vez que abras la app de solstone.
    [ipad] adónde va: nada sale de este navegador salvo hacia la app de solstone en este ipad. de ahí va a tu diario por la conexión que la app de solstone ya usa. la extensión de solstone sigue recibiendo los sitios que permites mientras la app de solstone está cerrada. lo que recibe espera en este ipad y va a tu diario la próxima vez que abras la app de solstone.
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] pausa en cualquier momento en la extensión de solstone. pausar la app de solstone detiene esta extensión también, salvo que desactives eso en configuración. pausar no frena lo que ya se recibió. si quitas un sitio, no llega nada nuevo de él; lo que ya está en tu diario permanece ahí.
    [mobile] pausa en cualquier momento en la extensión de solstone. pausar no frena lo que ya se recibió. si quitas un sitio, no llega nada nuevo de él; lo que ya está en tu diario permanece ahí.
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] la extensión de solstone no recibe nada de las ventanas privadas, incluso donde tu navegador le permite funcionar. eso cubre solo esta extensión.
    [mobile] la extensión de solstone no recibe nada de la navegación privada, incluso donde Safari le permite funcionar. eso cubre solo esta extensión.
}

browser.copy.disclosurerest = la extensión de solstone recibe los sitios que permites en tu navegador. pueden ser todos. en esos sitios, mientras haya una pestaña abierta, recibe el texto y la disposición aproximada de la página. todo va a tu diario:
    - texto visible, el que verías al desplazarte y el de pestañas en segundo plano, algunas etiquetas para lectores de pantalla y ayudas emergentes, y texto que la página tiene pero no muestra
    - dirección sin lo que sigue a ? o #, título, cuándo visitaste la página y sitios a los que apuntan sus enlaces
    - si la pestaña estaba al frente, si su ventana tenía el foco, si se reproducía audio o video, el idioma, el navegador y cuánto tiempo lleva abierta
    - tus mensajes en sitios de correo o chat
    - algunas palabras que escribiste sin enviar y todo lo que muestra el sitio, incluso algo secreto como un código en un correo{ $blank }nunca píxeles ni HTML sin procesar. los sitios que dejas fuera no se reciben, pero sí otros sitios que aparecen dentro de sus páginas.{ $blank }sin analítica, telemetría ni contacto automático con quienes la desarrollan. no se lleva un recuento de personas.

browser.copy.extensionleftout = la extensión de solstone lo deja fuera.

browser.copy.failadd = no se pudo agregar el sitio. vuelve a intentarlo.

browser.copy.failedbody = { $browser ->
    [firefox] algo salió mal al activar todos los sitios en Firefox.
    [edge] algo salió mal al activar todos los sitios en Edge.
    [chrome] algo salió mal al activar todos los sitios en Chrome.
    [safari] algo salió mal al activar todos los sitios en Safari.
   *[other] algo salió mal al activar todos los sitios en tu navegador.
}

browser.copy.failgeneric = algo salió mal. vuelve a intentarlo.

browser.copy.failleftout = este sitio está fuera. primero, ya no lo dejes fuera.

browser.copy.failpage = no se pudo guardar una página de este sitio

browser.copy.failpageretry = no se pudo guardar una página de este sitio. la extensión vuelve a intentarlo cuando la página cambie.

browser.copy.failrestartsite = no se pudo iniciar en este sitio. quítalo y agrégalo de nuevo.

browser.copy.failsave = no se pudo guardar. vuelve a intentarlo.

browser.copy.failsetupfirst = termina de configurar primero.

browser.copy.failsite = algo salió mal en este sitio

browser.copy.failsitefull = no hay espacio para más de este sitio ahora

browser.copy.fielderror = escribe una dirección, como mail.google.com.

browser.copy.hostalready = { $host } ya está en tu lista.

browser.copy.hostremoved = se quitó { $host }. ya no llega nada nuevo de ese sitio. lo que ya está en tu diario se queda ahí.

browser.copy.isleftoutstopleaving = { $value1 } está fuera. primero, ya no lo dejes fuera.

browser.copy.isnolongerleftout = { $value1 } ya no queda fuera.

browser.copy.isntallowingeverywebsite = { $value1 } no está permitiendo todos los sitios web

browser.copy.leaveouthelp = dejar fuera bank.com deja fuera todos los sitios y páginas de bank.com, como www.bank.com y login.bank.com, incluso dentro de otra página. otros sitios que se muestran dentro de sus páginas se siguen compartiendo, salvo que también los dejes fuera.

browser.copy.leaveoutneedsaccess = para dejar sitios fuera, permite Accesibilidad en la configuración de la app de solstone.

browser.copy.leaveoutnote = { $scope ->
   *[exact] dejarlo fuera cubre { $host }. otros sitios que se muestran dentro de sus páginas se siguen compartiendo.
    [whole] dejarlo fuera cubre todos los sitios y páginas de { $host }. otros sitios que se muestran dentro de ellos se siguen compartiendo.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] se dejó fuera { $host }. otros sitios que se muestran dentro de sus páginas se siguen compartiendo.
    [whole] se dejaron fuera todos los sitios y páginas de { $host }. otros sitios que se muestran dentro de ellos se siguen compartiendo.
}

browser.copy.leftoutsummary = { $count ->
    [one] { $count } sitio dejado fuera
    [many] { $count } sitios dejados fuera
   *[other] { $count } sitios dejados fuera
}

browser.copy.linuxcantreach = { $place ->
   *[computer] inicia la app de solstone en esta computadora. si ya está en ejecución, { $doctor } dice qué está mal.
    [iphone] inicia la app de solstone en este iphone. si ya está en ejecución, { $doctor } dice qué está mal.
    [ipad] inicia la app de solstone en este ipad. si ya está en ejecución, { $doctor } dice qué está mal.
}

browser.copy.linuxintakeoff = vuelve a activarlas con { $cmd }.

browser.copy.linuxstep1intake = actívalas con { $cmd }.

browser.copy.linuxupdate = { $place ->
   *[computer] esta extensión necesita una versión más reciente de la app de solstone en esta computadora. ejecuta { $cmd } para obtener esa versión.
    [iphone] esta extensión necesita una versión más reciente de la app de solstone en este iphone. ejecuta { $cmd } para obtener esa versión.
    [ipad] esta extensión necesita una versión más reciente de la app de solstone en este ipad. ejecuta { $cmd } para obtener esa versión.
}

browser.copy.nowallowseverywebsiteevery = { $value1 } ahora permite todos los sitios web. todos los sitios están activados, salvo lo que dejas fuera.

browser.copy.onlythesitesalreadyallows = solo están activados los sitios que { $value1 } ya permite.

browser.copy.permissionschanged = { $browser ->
    [firefox] los permisos de Firefox cambiaron al guardar. vuelve a intentarlo.
    [edge] los permisos de Edge cambiaron al guardar. vuelve a intentarlo.
    [chrome] los permisos de Chrome cambiaron al guardar. vuelve a intentarlo.
    [safari] los permisos de Safari cambiaron al guardar. vuelve a intentarlo.
   *[other] los permisos de tu navegador cambiaron al guardar. vuelve a intentarlo.
}

browser.copy.privatenote = { $surface ->
   *[desktop] esta extensión no recibe nada de la navegación privada.
    [mobile] esta extensión no recibe nada de la navegación privada.
}

browser.copy.privatestate = { $surface ->
   *[desktop] ventana privada
    [mobile] navegación privada
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox no permite que las extensiones funcionen en esta página
    [edge] Edge no permite que las extensiones funcionen en esta página
    [chrome] Chrome no permite que las extensiones funcionen en esta página
    [safari] Safari no permite que las extensiones funcionen en esta página
   *[other] tu navegador no permite que las extensiones funcionen en esta página
}

browser.copy.returnnote = esta página revisa de nuevo cuando vuelvas a ella.

browser.copy.sharegoesin = { $arg1 } lo que compartes ahí ahora va a tu diario.

browser.copy.sharegoesinnow = { $arg1 } lo que compartes ahí ahora va a tu diario.

browser.copy.sharingallcount = { $count ->
    [one] { $count } sitio dejado fuera
    [many] { $count } sitios dejados fuera
   *[other] { $count } sitios dejados fuera
}

browser.copy.sharingevery = todos los sitios

browser.copy.sheettitle = { $scope ->
   *[exact] ¿agregar { $host }?
    [whole] ¿agregar todos los sitios y páginas de { $host }?
}

browser.copy.sownsettingsdont = la propia configuración de { $value1 } no muestra los sitios que dejas fuera. están en la lista propia de solstone.

browser.copy.step1cantreach = { $place ->
   *[computer] la extensión de solstone funciona con la app de solstone en esta computadora, y no se recibe nada sin ella. si la app de solstone todavía no está en esta computadora, consíguela en { $site }. esta página avanza sola cuando la app de solstone responda.
    [iphone] la extensión de solstone funciona con la app de solstone en este iphone, y no se recibe nada sin ella. si la app de solstone todavía no está en este iphone, consíguela en { $site }. esta página avanza sola cuando la app de solstone responda.
    [ipad] la extensión de solstone funciona con la app de solstone en este ipad, y no se recibe nada sin ella. si la app de solstone todavía no está en este ipad, consíguela en { $site }. esta página avanza sola cuando la app de solstone responda.
}

browser.copy.step1intakeoff = actívalas en fuentes, en la configuración de la app de solstone. esta página avanza sola.

browser.copy.step1notpaired = { $place ->
   *[computer] vincula la app de solstone en esta computadora con tu diario. esta página avanza sola cuando esté vinculada.
    [iphone] vincula la app de solstone en este iphone con tu diario y confirma la marca de tu diario. esta página avanza sola cuando lo hayas hecho.
    [ipad] vincula la app de solstone en este ipad con tu diario y confirma la marca de tu diario. esta página avanza sola cuando lo hayas hecho.
}

browser.copy.step1openapp = { $place ->
   *[computer] la extensión de solstone funciona con la app de solstone en esta computadora, y no se recibe nada sin ella. abre la app de solstone para seguir. esta página avanza sola cuando responda.
    [iphone] la extensión de solstone funciona con la app de solstone en este iphone, y no se recibe nada sin ella. la app de solstone no responde ahora. esta extensión vuelve a intentarlo sola, y esta página avanza sola cuando responda.
    [ipad] la extensión de solstone funciona con la app de solstone en este ipad, y no se recibe nada sin ella. la app de solstone no responde ahora. esta extensión vuelve a intentarlo sola, y esta página avanza sola cuando responda.
}

browser.copy.step2pending = vas a aceptar esto cuando el paso de arriba esté listo.

browser.copy.stepextensionsleft = en Extensiones, a la izquierda, elige solstone.

browser.copy.stepforother = pon "En otros sitios web" en Permitir.

browser.copy.stepotherwebsites = pon "En otros sitios web" en Permitir.

browser.copy.stepsafariwebsites = en Safari: Safari › Configuración › Sitios.

browser.copy.stepsettingsapps = abre Configuración › Apps › Safari › Extensiones › solstone.

browser.copy.stillallowseverywebsite = { $value1 } todavía permite todos los sitios web.

browser.copy.stillisntallowingevery = { $value1 } todavía no está permitiendo todos los sitios web.

browser.copy.thesolstoneextensionleavesit = la extensión de solstone lo deja fuera. la app de solstone no revisa las ventanas de { $value1 } en tu pantalla.

browser.copy.truncation = parte de lo que compartiste en este sitio era demasiado larga para guardar

browser.copy.tryagain = reintentar

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] si está en "No permitir" en la configuración de sitios web de Safari, no se recibe.
    [safari-mobile] si está en "No permitir" en Configuración › Apps › Safari › Extensiones › solstone, no se recibe.
}

browser.copy.unknownstate = esta extensión no puede conectar con esta página

browser.copy.warm1 = te damos la bienvenida a solstone.

browser.copy.warm2 = la app de solstone recibe lo que compartes con ella, y todo va a tu diario.

browser.copy.warm3 = tu diario es siempre privado, solo tuyo.

browser.extension.addingsitecoversevery = agregar un sitio cubre todos los sitios y páginas bajo él.

browser.extension.clearedextensionsstorage = borraste los datos de la extensión. está en pausa y se borró su lista de sitios que dejaste fuera. al reanudar, todos los sitios que Safari permite irán a tu diario.

browser.extension.clearedextensionsstorage2 = borraste los datos de la extensión y quedó en pausa. al reanudar, los sitios que Safari permite irán a tu diario, salvo los que dejaste fuera en la app de solstone.

browser.extension.enterwebsiteaddresslike = escribe una dirección de sitio web, como bank.com.

browser.extension.everysiteoffexcept = todos los sitios están desactivados, salvo los que agregaste uno por uno.

browser.extension.everysiteoffincluding = todos los sitios están desactivados, incluidos los que agregaste uno por uno. agrega un sitio para compartirlo de nuevo.

browser.extension.everywebsiteincludingones = todos los sitios web, incluidos los que visites después, una vez que tu navegador lo permita. puedes dejar sitios fuera.

browser.extension.extensiontakesnothingfrom = esta extensión no recibe nada de las ventanas privadas.

browser.extension.extensiontakesonlysites = esta extensión recibe solo los sitios que agregaste, y todo va a tu diario.

browser.extension.onlysitesallowopen = solo los sitios que permites. abre un sitio, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador, y elige agregar este sitio.

browser.extension.onlysitessafarialready = solo están activados los sitios que Safari ya permite. para compartir todos los sitios:

browser.extension.safaristillisnt = Safari todavía no está permitiendo todos los sitios web. pon "Todos los sitios" (u "Otros sitios") en Permitir.

browser.extension.safaristillisnt2 = Safari todavía no permite todos los sitios. pon "En otros sitios web" en Permitir.

browser.extension.setallwebsitesother = pon "Todos los sitios" (u "Otros sitios") en Permitir.

browser.extension.shareall = compartir todo

browser.extension.sharethemtoo = compartirlos también

browser.extension.sharingeverysiteincludes = compartir todos los sitios incluye mensajes en sitios de correo y de chat, y palabras que escribiste pero no enviaste, y todo va a tu diario.

browser.extension.sitesetdenythere = un sitio que ahí esté en "No permitir" sigue desactivado.

browser.extension.solstoneextensionleavesout = la extensión de solstone lo deja fuera. la app de solstone no puede dejar sitios web fuera hasta que tenga el permiso de Accesibilidad.

browser.extension.stopsharingeverysite = dejar de compartir todos los sitios

browser.extension.stopsharingeverysite2 = para dejar de compartir todos los sitios, elige Preguntar en "Todos los sitios" u "Otros sitios", en Configuración › Apps › Safari › Extensiones › solstone.

browser.extension.stopsharingeverysite3 = para dejar de compartir todos los sitios, pon "En otros sitios web" en Preguntar, en la configuración de sitios web de Safari.

browser.failure.raw = algo salió mal: { $raw }

browser.labels.onnow = activado ahora

browser.labels.opensettings = abrir configuración

browser.labels.updatenow = actualizar ahora

browser.manifest.description = en los sitios que permites, la extensión de solstone recibe el texto de la página, las direcciones y el diseño aproximado, y todo va a tu diario.

browser.manifest.safaridescription = en los sitios que permites, recibe el texto de la página, las direcciones y el diseño aproximado, y todo va a tu diario.

browser.options.addasite = agregar un sitio

browser.options.addsitesoneat = agregar sitios uno por uno

browser.options.agreeaddsitesone = aceptar y agregar sitios uno por uno

browser.options.agreegoon = aceptar y seguir

browser.options.agreeshareeverysite = aceptar y compartir todos los sitios

browser.options.choosefirst = elegir tu primer sitio

browser.options.documenttitle = configuración de solstone

browser.options.keepmysites = conservar mis sitios

browser.options.leaveout = dejar fuera

browser.options.leaveoutasite = dejar fuera un sitio

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] buscando la app de solstone en esta computadora…
    [iphone] buscando la app de solstone en este iphone…
    [ipad] buscando la app de solstone en este ipad…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = pausar

browser.options.pauseheading = pausar con la app de solstone

browser.options.pausehelp = activado: cuando la app de solstone en esta computadora se pausa, esta extensión también. desactivado: cuando pausas la app de solstone, esta extensión sigue recibiendo tus sitios compartidos, y todo va a tu diario.

browser.options.pauselabel = pausar esta extensión cuando la app de solstone se pausa

browser.options.placeholder = mail.google.com

browser.options.readagain = volver a leerlo

browser.options.remove = quitar

browser.options.shareeverysite = compartir todos los sitios

browser.options.siterowaria = { $action ->
   *[remove] quitar { $host }
    [include] incluir { $host } de nuevo
}

browser.options.stopleavingout = ya no dejar fuera

browser.options.takesin = lo que recibe la extensión de solstone

browser.options.version = v{ $version }

browser.options.whatyoushare = lo que compartes

browser.options.whichsitesdowant = ¿qué sitios quieres en tu diario?

browser.options.yoursites = tus sitios

browser.page.markerstate = { $phase ->
   *[on] activado
    [paused] en pausa
}

browser.popup.about = acerca de

browser.popup.added = agregado

browser.popup.addedidle = agregado. abre o recarga una pestaña

browser.popup.attentionheading = sitios que necesitan atención

browser.popup.cantadd = esta página no se puede agregar

browser.popup.copybutton = { $phase ->
   *[copy] copiar
    [copied] copiado
}

browser.popup.copyfailed = no se pudo copiar. selecciona el texto y cópialo.

browser.popup.included = incluido

browser.popup.leaveoutthis = dejar fuera este sitio

browser.popup.leftout = dejado fuera

browser.popup.manage = administrar ›

browser.popup.notadded = sin agregar

browser.popup.nottakenin = no se recibe ahora

browser.popup.pauseall = { $phase ->
   *[running] pausar todo
    [paused] reanudar
}

browser.popup.reloadtab = recarga esta pestaña para empezar

browser.popup.removehost = quitar { $arg1 }

browser.popup.removethis = quitar este sitio

browser.popup.settings = configuración ›

browser.popup.sharing = compartiendo

browser.popup.sitecountallon = { $count ->
    [one] { $count } sitio, activado
    [many] { $count } sitios, todos activados
   *[other] { $count } sitios, todos activados
}

browser.popup.sitecountallpaused = { $count ->
    [one] { $count } sitio, en pausa
    [many] { $count } sitios, todos en pausa
   *[other] { $count } sitios, todos en pausa
}

browser.popup.sitecountmixed = { $count ->
    [one] { $count } sitio · activados: { $on }
    [many] { $count } sitios · activados: { $on }
   *[other] { $count } sitios · activados: { $on }
}

browser.popup.sitecountonly = { $count ->
    [one] { $count } sitio
    [many] { $count } sitios
   *[other] { $count } sitios
}

browser.popup.stopleavinghostout = ya no dejar fuera { $value1 }

browser.popup.stopleavingsiteout = ya no dejar fuera este sitio

browser.popup.thispage = esta página

browser.popup.whattakes = lo que recibe

browser.status.apppausedheadline = { $surface ->
   *[desktop] la app de solstone está en pausa
    [mobile] Safari está en pausa en la app de solstone
}

browser.status.apppausednote = { $place ->
   *[computer] la app de solstone está en pausa en esta computadora
    [iphone] la app de solstone está en pausa en este iphone
    [ipad] la app de solstone está en pausa en este ipad
}

browser.status.apppausedreason = { $surface ->
   *[desktop] pausar no frena lo que ya se recibió. reanuda desde la app de solstone.
    [mobile] pausar no frena lo que ya se recibió. reanuda Safari en la app de solstone.
}

browser.status.cantreach = no se puede conectar con la app de solstone

browser.status.cantreachanswering = { $place ->
   *[computer] la app de solstone en esta computadora no responde. ábrela para seguir.
    [iphone] la app de solstone en este iphone no responde ahora. esta extensión vuelve a intentarlo sola.
    [ipad] la app de solstone en este ipad no responde ahora. esta extensión vuelve a intentarlo sola.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] la extensión de solstone funciona con la app de solstone en esta computadora. si la app de solstone todavía no está en esta computadora, consíguela en { $site }.
    [iphone] la extensión de solstone funciona con la app de solstone en este iphone. si la app de solstone todavía no está en este iphone, consíguela en { $site }.
    [ipad] la extensión de solstone funciona con la app de solstone en este ipad. si la app de solstone todavía no está en este ipad, consíguela en { $site }.
}

browser.status.cantreachreopen = { $place ->
   *[computer] abre la app de solstone en esta computadora. si ya está abierta, mira en fuentes, en su configuración.
    [iphone] la app de solstone en este iphone no responde ahora. esta extensión vuelve a intentarlo sola.
    [ipad] la app de solstone en este ipad no responde ahora. esta extensión vuelve a intentarlo sola.
}

browser.status.changingsites = cambiando tus sitios

browser.status.connecting = conectando con la app de solstone

browser.status.finishsetup = terminar de configurar

browser.status.foundsolstoneapp = se encontró la app de solstone

browser.status.foundsolstoneapps = se encontró la app de solstone. está en pausa ahora.

browser.status.getapp = obtener la app de solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] ninguno de tus sitios está abierto ahora.
    [all] ninguno de los sitios web que compartes está abierto ahora.
}

browser.status.intakeheld = { $place ->
   *[computer] la app de solstone en esta computadora no está recibiendo páginas nuevas ahora.
    [iphone] la app de solstone en este iphone no está recibiendo páginas nuevas ahora.
    [ipad] la app de solstone en este ipad no está recibiendo páginas nuevas ahora.
}

browser.status.keptfornow = { $place ->
   *[computer] se guarda en esta computadora por ahora
    [iphone] se guarda en este iphone por ahora
    [ipad] se guarda en este ipad por ahora
}

browser.status.keptfornowreason = { $place ->
   *[computer] lo que compartes desde este navegador se guarda en esta computadora por ahora. la app de solstone tiene los detalles.
    [iphone] lo que compartes desde este navegador se guarda en este iphone por ahora. la app de solstone tiene los detalles.
    [ipad] lo que compartes desde este navegador se guarda en este ipad por ahora. la app de solstone tiene los detalles.
}

browser.status.keptwaiting = { $place ->
   *[computer] guardado en esta computadora, en espera de llegar a tu diario
    [iphone] guardado en este iphone, en espera de llegar a tu diario
    [ipad] guardado en este ipad, en espera de llegar a tu diario
}

browser.status.lastpages = las últimas páginas llegaron a tu diario

browser.status.lostbrowsers = parte de lo que compartiste desde tus navegadores no se pudo guardar, así que no va a tu diario. la app de solstone tiene los detalles.

browser.status.lostthis = parte de lo que compartiste desde este navegador no se pudo guardar, así que no va a tu diario.

browser.status.noroom = no hay espacio para más ahora

browser.status.nosites = todavía no hay sitios

browser.status.nothingfrombrowser = no se recibe nada nuevo desde este navegador

browser.status.nothingnew = no se recibe nada nuevo

browser.status.nothingrightnow = no se recibe nada nuevo ahora

browser.status.nothingwaiting = nada en espera de llegar a tu diario

browser.status.notpaired = { $place ->
   *[computer] vincula la app de solstone en esta computadora con tu diario y luego vuelve.
    [iphone] vincula la app de solstone en este iphone con tu diario y confirma la marca de tu diario, y luego vuelve.
    [ipad] vincula la app de solstone en este ipad con tu diario y confirma la marca de tu diario, y luego vuelve.
}

browser.status.notpairedheadline = la app de solstone todavía no está vinculada

browser.status.notreaching = no está llegando a tu diario

browser.status.nowordyet = todavía no se sabe si está llegando a tu diario

browser.status.openandadd = abre un sitio que quieras compartir y elige agregar este sitio.

browser.status.pagesoff = las páginas del navegador están desactivadas en la app de solstone

browser.status.pausedhere = en pausa en este navegador

browser.status.pausedoesnthold = pausar no frena lo que ya se recibió.

browser.status.pressure = lo que compartiste desde este navegador está en espera de que la app de solstone lo acepte. las páginas nuevas se reciben de nuevo cuando hay espacio.

browser.status.reaching = llegando a tu diario

browser.status.readthenchoose = lee lo que recibe la extensión de solstone y luego elige tu primer sitio.

browser.status.sitesneedattention = { $count ->
    [one] { $count } sitio necesita atención
    [many] { $count } sitios necesitan atención
   *[other] { $count } sitios necesitan atención
}

browser.status.somecouldnt = algunas páginas no se pudieron guardar

browser.status.stopleavinghostout = ya no dejar fuera { $value1 }

browser.status.storefull = { $place ->
   *[computer] el espacio en esta computadora para lo que compartes desde tus navegadores está lleno. las páginas nuevas se reciben de nuevo cuando hay espacio. la app de solstone tiene los detalles.
    [iphone] el espacio en este iphone para las páginas de Safari está lleno. abre la app de solstone para hacer espacio.
    [ipad] el espacio en este ipad para las páginas de Safari está lleno. abre la app de solstone para hacer espacio.
}

browser.status.turnpageson = vuelve a activar las páginas del navegador en fuentes, en la configuración de la app de solstone.

browser.status.unavailable = estado no disponible

browser.status.unavailablereason = la extensión de solstone no puede mostrar su estado ahora.

browser.status.untilanswers = no se recibe nada hasta que responda

browser.status.untilpaired = no se recibe nada hasta que esté vinculada

browser.status.untilroom = no se recibe nada nuevo hasta que haya espacio

browser.status.untilsaved = no se recibe nada nuevo hasta que esto se guarde

browser.status.untilupdated = no se recibe nada nuevo hasta que se actualice

browser.status.untilyouadd = no se recibe nada hasta que agregues un sitio

browser.status.untilyoudo = no se recibe nada hasta que lo hagas

browser.status.updateapp = { $place ->
   *[computer] esta extensión necesita una versión más reciente de la app de solstone en esta computadora. mira en actualizaciones, en la configuración de la app de solstone.
    [iphone] actualiza la app de solstone en este iphone.
    [ipad] actualiza la app de solstone en este ipad.
}

browser.status.updateappheadline = actualizar la app de solstone

browser.status.updatechecking = { $place ->
   *[computer] la app de solstone en esta computadora necesita una versión más reciente de esta extensión. { $browser } está buscando esa versión ahora.
    [iphone] la app de solstone en este iphone necesita una versión más reciente de esta extensión. { $browser } está buscando esa versión ahora.
    [ipad] la app de solstone en este ipad necesita una versión más reciente de esta extensión. { $browser } está buscando esa versión ahora.
}

browser.status.updateextension = actualizar la extensión de solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] la app de solstone en esta computadora necesita una versión más reciente de esta extensión. en Firefox, abre "Extensiones y temas" y elige "Buscar actualizaciones" en el menú del engranaje.
    [iphone] la app de solstone en este iphone necesita una versión más reciente de esta extensión. en Firefox, abre "Extensiones y temas" y elige "Buscar actualizaciones" en el menú del engranaje.
    [ipad] la app de solstone en este ipad necesita una versión más reciente de esta extensión. en Firefox, abre "Extensiones y temas" y elige "Buscar actualizaciones" en el menú del engranaje.
}

browser.status.updatepending = { $place ->
   *[computer] la app de solstone en esta computadora necesita una versión más reciente de esta extensión. { $browser } todavía no encuentra esa versión; vuelve a buscar sin que tengas que hacerlo.
    [iphone] la app de solstone en este iphone necesita una versión más reciente de esta extensión. { $browser } todavía no encuentra esa versión; vuelve a buscar sin que tengas que hacerlo.
    [ipad] la app de solstone en este ipad necesita una versión más reciente de esta extensión. { $browser } todavía no encuentra esa versión; vuelve a buscar sin que tengas que hacerlo.
}

browser.status.updateready = la actualización está lista.

browser.status.updatesafarimanual = { $place ->
   *[computer] la app de solstone en esta computadora necesita una versión más reciente de esta extensión. en Safari viene con la app de solstone, así que actualiza la app de solstone.
    [iphone] la app de solstone en este iphone necesita una versión más reciente de esta extensión. en Safari viene con la app de solstone, así que actualiza la app de solstone.
    [ipad] la app de solstone en este ipad necesita una versión más reciente de esta extensión. en Safari viene con la app de solstone, así que actualiza la app de solstone.
}

browser.status.waitedweek = { $place ->
   *[computer] algunas páginas de tus navegadores llevan más de una semana en espera de ir a tu diario. siguen guardadas en esta computadora. la app de solstone tiene los detalles.
    [iphone] algunas páginas de Safari llevan más de una semana en espera de ir a tu diario. siguen guardadas en este iphone. abre la app de solstone para revisarlas.
    [ipad] algunas páginas de Safari llevan más de una semana en espera de ir a tu diario. siguen guardadas en este ipad. abre la app de solstone para revisarlas.
}

browser.status.waitedweekheadline = algunas páginas llevan más de una semana en espera

browser.copy.declineddesktop = { $browser ->
    [firefox] permiso denegado. solo están activados los sitios que Firefox ya permite. para agregar un sitio, ábrelo, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio.
    [edge] permiso denegado. solo están activados los sitios que Edge ya permite. para agregar un sitio, ábrelo, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio.
    [chrome] permiso denegado. solo están activados los sitios que Chrome ya permite. para agregar un sitio, ábrelo, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio.
    [safari] permiso denegado. solo están activados los sitios que Safari ya permite. para agregar un sitio, ábrelo, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio.
   *[other] permiso denegado. solo están activados los sitios que tu navegador ya permite. para agregar un sitio, ábrelo, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio.
    }

browser.copy.declinedipad = permiso denegado. solo están activados los sitios que Safari ya permite. para agregar un sitio, ábrelo, abre solstone desde el botón de extensiones en la barra de direcciones de Safari y elige agregar este sitio.

browser.copy.declinediphone = permiso denegado. solo están activados los sitios que Safari ya permite. para agregar un sitio, ábrelo, abre solstone desde el menú de página de Safari y elige agregar este sitio.

browser.copy.everysiteexcluded = { $count ->
    [one] todos los sitios · { $count } dejado fuera
    [many] todos los sitios · { $count } dejados fuera
   *[other] todos los sitios · { $count } dejados fuera
    }

browser.copy.step3desktop = { $browser ->
    [firefox] abre un sitio que quieras compartir, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio. Firefox te pedirá que lo permitas.
    [edge] abre un sitio que quieras compartir, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio. Edge te pedirá que lo permitas.
    [chrome] abre un sitio que quieras compartir, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio. Chrome te pedirá que lo permitas.
    [safari] abre un sitio que quieras compartir, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio. Safari te pedirá que lo permitas.
   *[other] abre un sitio que quieras compartir, abre solstone desde la barra de herramientas o el menú de extensiones de tu navegador y elige agregar este sitio. tu navegador te pedirá que lo permitas.
    }

browser.copy.step3ipad = abre un sitio que quieras compartir, abre solstone desde el botón de extensiones en la barra de direcciones de Safari y elige agregar este sitio. Safari te pedirá que lo permitas.

browser.copy.step3iphone = abre un sitio que quieras compartir, abre solstone desde el menú de página de Safari y elige agregar este sitio. Safari te pedirá que lo permitas.

browser.status.fencednotgranted = { $surface ->
   *[default] ninguno de los sitios de tu lista tiene todavía su propio permiso en este navegador. permítelos en la configuración del navegador o abre un sitio nuevo que quieras compartir y elige agregar este sitio.
    [safari-mobile] ninguno de los sitios de tu lista tiene todavía su propio permiso en este navegador. permítelos en Configuración › Apps › Safari › Extensiones › solstone o abre un sitio nuevo que quieras compartir y elige agregar este sitio.
}

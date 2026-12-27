browser.about.block = extension solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    [one] il y a { $count } jour
    [many] il y a { $count } de jours
   *[other] il y a { $count } jours
    }

browser.about.extensionversion = extension solstone { $value1 }

browser.about.hoursago = { $count ->
    [one] il y a { $count } heure
    [many] il y a { $count } d’heures
   *[other] il y a { $count } heures
    }

browser.about.journalunknown = version du journal inconnue

browser.about.justnow = à l’instant

browser.about.lastseen = { $space }· vu pour la dernière fois { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    [one] il y a { $count } minute
    [many] il y a { $count } de minutes
   *[other] il y a { $count } minutes
    }

browser.brand.name = solstone

browser.chrome.addthissite = ajouter ce site

browser.chrome.dismiss = fermer

browser.chrome.inyourbrowser = dans ton navigateur

browser.chrome.itgoesto = destination

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] pour inclure un site, règle-le sur "Autoriser" dans les réglages des sites web de Safari pour solstone.
    [safari-mobile] pour inclure un site, règle-le sur "Autoriser" dans Réglages, sous Apps, Safari, Extensions, solstone.
    }

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] un site réglé sur "Refuser" dans les réglages des sites web de Safari reste désactivé.
    [safari-mobile] dans Réglages, sous Apps, Safari, Extensions, solstone, un site réglé sur "Refuser" reste désactivé.
    }

browser.copy.addblockedbelow = Safari ne te demandera rien pour { $arg1 } tant qu’il autorise { $under }. pour ajouter { $arg3 }, règle-le sur "Autoriser" dans les réglages des sites web de Safari.

browser.copy.adddenied = autorisation refusée. aucun ajout.

browser.copy.added = { $scope ->
   *[exact] site ajouté : { $host }.
    [whole] tous les sites et pages de { $host } ont été ajoutés.
    }

browser.copy.addedjoined = { $scope ->
   *[exact] site ajouté : { $host }.
    [whole] tous les sites et pages de { $host } ont été ajoutés.
    }

browser.copy.addhelp = ajouter bank.com partage tous ses sites et pages, comme www.bank.com et login.bank.com. pour n’en partager qu’une partie, ajoute son adresse, comme mail.google.com.

browser.copy.addhelpjoined = { $browser ->
    [firefox] tout site que tu autorises dans les paramètres de Firefox est aussi activé.
    [edge] tout site que tu autorises dans les paramètres d’Edge est aussi activé.
    [chrome] tout site que tu autorises dans les paramètres de Chrome est aussi activé.
    [safari] tout site que tu autorises dans les réglages de Safari est aussi activé.
   *[other] tout site que tu autorises dans les paramètres de ton navigateur est aussi activé.
    }

browser.copy.addhelpsuffix = { $browser ->
    [firefox] tout site que tu autorises dans les paramètres de Firefox est aussi ajouté ici.
    [edge] tout site que tu autorises dans les paramètres d’Edge est aussi ajouté ici.
    [chrome] tout site que tu autorises dans les paramètres de Chrome est aussi ajouté ici.
    [safari] tout site que tu autorises dans les réglages de Safari est aussi ajouté ici.
   *[other] tout site que tu autorises dans les paramètres de ton navigateur est aussi ajouté ici.
    }

browser.copy.addnotnow = ajout impossible. l’état ci-dessus indique pourquoi.

browser.copy.allowin = { $browser ->
    [firefox] autoriser dans Firefox
    [edge] autoriser dans Edge
    [chrome] autoriser dans Chrome
    [safari] autoriser dans Safari
   *[other] autoriser dans ton navigateur
    }

browser.copy.allowsallofbutthe = { $value1 } autorise tout le domaine { $value2 }, mais l’extension solstone ne reçoit que la partie que tu as ajoutée. partager tout le domaine peut inclure les messages des sites de messagerie et de discussion et les mots saisis sans les envoyer. tout va dans ton journal.

browser.copy.allowseverywebsitesoevery = { $value1 } autorise tous les sites web. tous sont donc activés, sauf ceux que tu exclus.

browser.copy.allowsmoreofsomesites = { $value1 } autorise plus de pages sur certains sites que tu as ajoutés, comme { $value2 }, mais l’extension solstone ne reçoit que les parties que tu as ajoutées. partager ces sites en entier peut inclure les messages des sites de messagerie et de discussion et les mots saisis sans les envoyer. tout va dans ton journal.

browser.copy.allowsmorethanyoursites = { $value1 } autorise d’autres sites que les tiens. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } autorise l’extension solstone sur tous les sites, mais elle ne reçoit que les sites que tu as ajoutés. partager tous les sites inclut les messages des sites de messagerie et de discussion et les mots saisis sans les envoyer. tout va dans ton journal.

browser.copy.allowsthesolstoneextensionon2 = { $value1 } autorise l’extension solstone sur des sites que tu n’as pas ajoutés, comme { $value2 }, mais elle ne reçoit que les sites que tu as ajoutés. partager ces sites peut inclure les messages des sites de messagerie et de discussion et les mots saisis sans les envoyer. tout va dans ton journal.

browser.copy.allsitesandpagesare = tous les sites et pages de { $value1 } sont à nouveau inclus.

browser.copy.alreadyallowseverywebsiteso = { $value1 } autorise déjà tous les sites web. si tu acceptes, tu les partageras tous. pour les choisir un par un, change d’abord ce réglage dans { $value2 }.

browser.copy.appleftoutaway = l’app solstone l’exclut aussi.

browser.copy.appleftoutsiteson = exclu de ton journal, y compris cette fenêtre dans les données d’écran et d’activité.

browser.copy.appleftoutunreadable = l’extension solstone l’exclut. l’app solstone ne peut pas lire les adresses des pages de ce navigateur ({ $value1 }). { $value1 } reste donc exclu des données d’écran que l’app reçoit jusqu’à ce qu’elle puisse les lire.

browser.copy.apponlyleftout = exclu dans l’app solstone

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] ton navigateur
    }

browser.copy.checkagain = vérifier de nouveau

browser.copy.checking = { $browser ->
    [firefox] vérification de Firefox en cours…
    [edge] vérification d’Edge en cours…
    [chrome] vérification de Chrome en cours…
    [safari] vérification de Safari en cours…
   *[other] vérification de ton navigateur en cours…
    }

browser.copy.couldntcheck = { $browser ->
    [firefox] impossible de vérifier ce que Firefox autorise. réessaie.
    [edge] impossible de vérifier ce qu’Edge autorise. réessaie.
    [chrome] impossible de vérifier ce que Chrome autorise. réessaie.
    [safari] impossible de vérifier ce que Safari autorise. réessaie.
   *[other] impossible de vérifier ce que ton navigateur autorise. réessaie.
    }

browser.copy.couldntstart = échec du démarrage sur tes sites

browser.copy.deniednote = { $surface ->
   *[safari-desktop] pour l’inclure, règle-le sur "Autoriser" dans les réglages des sites web de Safari.
    [safari-mobile] pour l’inclure, règle-le sur "Autoriser" dans Réglages, sous Apps, Safari, Extensions, solstone.
    }

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox empêche cette extension de recevoir le contenu de ces sites :
    [edge] Edge empêche cette extension de recevoir le contenu de ces sites :
    [chrome] Chrome empêche cette extension de recevoir le contenu de ces sites :
    [safari] Safari refuse ces sites, donc l’extension n’en reçoit rien :
   *[other] ton navigateur empêche cette extension de recevoir le contenu de ces sites :
    }

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox refuse ce site
    [edge] Edge refuse ce site
    [chrome] Chrome refuse ce site
    [safari] Safari refuse ce site
   *[other] ton navigateur refuse ce site
    }

browser.copy.desktopactivityon = l’extension solstone ne reçoit rien de ce site. l’activité de ce navigateur va toujours dans ton journal.

browser.copy.desktopscreenon = l’extension solstone ne reçoit rien de ce site. ton écran va toujours dans ton journal.

browser.copy.disclosure = { $place ->
   *[computer] destination : rien ne quitte ce navigateur, sauf vers l’app solstone sur cet ordinateur. de là, tout va dans ton journal via la connexion que l’app solstone utilise déjà.
    [iphone] destination : rien ne quitte ce navigateur, sauf vers l’app solstone sur cet iphone. de là, tout va dans ton journal via la connexion que l’app solstone utilise déjà. l’extension solstone continue de recevoir le contenu des sites que tu autorises quand l’app solstone est fermée. ce qu’elle reçoit attend sur cet iphone et va dans ton journal à la prochaine ouverture de l’app solstone.
    [ipad] destination : rien ne quitte ce navigateur, sauf vers l’app solstone sur cet ipad. de là, tout va dans ton journal via la connexion que l’app solstone utilise déjà. l’extension solstone continue de recevoir le contenu des sites que tu autorises quand l’app solstone est fermée. ce qu’elle reçoit attend sur cet ipad et va dans ton journal à la prochaine ouverture de l’app solstone.
    }

browser.copy.disclosurepause = { $surface ->
   *[desktop] mets l’extension solstone en pause à tout moment. mettre l’app solstone en pause arrête aussi cette extension, sauf si tu désactives cette option dans les paramètres. la pause ne retient pas ce qui a déjà été reçu. si tu retires un site, rien de nouveau n’en arrive ; ce qui est déjà dans ton journal y reste.
    [mobile] mets l’extension solstone en pause à tout moment. la pause ne retient pas ce qui a déjà été reçu. si tu retires un site, rien de nouveau n’en arrive ; ce qui est déjà dans ton journal y reste.
    }

browser.copy.disclosureprivate = { $surface ->
   *[desktop] l’extension solstone ne reçoit rien des fenêtres privées, même si ton navigateur l’autorise à y fonctionner. cela vaut uniquement pour cette extension.
    [mobile] l’extension solstone ne reçoit rien en navigation privée, même si Safari l’autorise à y fonctionner. cela vaut uniquement pour cette extension.
    }

browser.copy.disclosurerest = l’extension solstone reçoit le contenu des sites que tu autorises dans ton navigateur. cela peut inclure tous les sites. sur ces sites, dès qu’un onglet est ouvert, elle reçoit le texte et la structure générale de la page. tout va dans ton journal :
    - le texte visible, celui qui apparaît en faisant défiler la page, le texte des onglets en arrière-plan, certains libellés que les pages fournissent aux lecteurs d’écran et aux infobulles, et le texte que la page contient sans te le montrer
    - l’adresse de chaque page, sans ce qui suit un ? ou un #, son titre, quand tu l’as consultée et les sites vers lesquels pointent ses liens
    - si l’onglet était au premier plan, si sa fenêtre était active, si du son ou une vidéo était en cours de lecture, la langue de la page, le navigateur utilisé et depuis combien de temps l’onglet est ouvert
    - tes messages sur les sites de messagerie ou de discussion
    - certains mots que tu as saisis sans les envoyer, et tout ce qu’un site affiche, même ce que tu considères comme secret, par exemple un code dans un e-mail{ $blank }jamais de pixels. jamais de HTML brut. l’extension ne reçoit rien des sites que tu exclus, mais reçoit toujours les autres sites affichés dans leurs pages.{ $blank }pas d’analytics. aucune télémétrie. aucun retour de données. personne n’est compté.

browser.copy.extensionleftout = l’extension solstone l’exclut.

browser.copy.failadd = ajout impossible. réessaie.

browser.copy.failedbody = { $browser ->
    [firefox] l’activation de tous les sites dans Firefox a échoué.
    [edge] l’activation de tous les sites dans Edge a échoué.
    [chrome] l’activation de tous les sites dans Chrome a échoué.
    [safari] l’activation de tous les sites dans Safari a échoué.
   *[other] l’activation de tous les sites dans ton navigateur a échoué.
    }

browser.copy.failgeneric = une erreur est survenue. réessaie.

browser.copy.failleftout = ce site est exclu. lève d’abord son exclusion.

browser.copy.failpage = page du site impossible à garder

browser.copy.failpageretry = une page de ce site n’a pas pu être conservée. l’extension réessaie quand la page change.

browser.copy.failrestartsite = impossible de démarrer sur ce site. retire-le et ajoute-le à nouveau.

browser.copy.failsave = impossible d’enregistrer. réessaie.

browser.copy.failsetupfirst = termine d’abord la configuration.

browser.copy.failsite = erreur sur ce site

browser.copy.failsitefull = plus de place pour ce site pour l’instant

browser.copy.fielderror = saisis une adresse, comme mail.google.com.

browser.copy.hostalready = { $host } est déjà dans ta liste.

browser.copy.hostremoved = site retiré : { $host }. rien de nouveau n’en arrive ; ce qui est déjà dans ton journal y reste.

browser.copy.isleftoutstopleaving = site exclu : { $value1 }. lève d’abord son exclusion.

browser.copy.isnolongerleftout = site à nouveau inclus : { $value1 }.

browser.copy.isntallowingeverywebsite = { $value1 } n’autorise pas tous les sites web

browser.copy.leaveouthelp = exclure bank.com exclut tous ses sites et pages, comme www.bank.com et login.bank.com, même dans une autre page. les autres sites affichés dans ses pages restent partagés, sauf si tu les exclus aussi.

browser.copy.leaveoutneedsaccess = pour exclure des sites, autorise "Accessibilité" dans les paramètres de l’app solstone.

browser.copy.leaveoutnote = { $scope ->
   *[exact] l’exclusion s’applique à { $host }. les autres sites affichés dans ses pages restent partagés.
    [whole] l’exclusion s’applique à tous les sites et pages de { $host }. les autres sites qui s’y affichent restent partagés.
    }

browser.copy.leftoutannouncement = { $scope ->
   *[exact] site exclu : { $host }. les autres sites affichés dans ses pages restent partagés.
    [whole] tous les sites et pages de { $host } sont exclus. les autres sites qui s’y affichent restent partagés.
    }

browser.copy.leftoutsummary = { $count ->
    [one] { $count } site exclu
    [many] { $count } de sites exclus
   *[other] { $count } sites exclus
    }

browser.copy.linuxcantreach = { $place ->
   *[computer] démarre l’app solstone sur cet ordinateur. si elle est déjà ouverte, { $doctor } indique le problème.
    [iphone] démarre l’app solstone sur cet iphone. si elle est déjà ouverte, { $doctor } indique le problème.
    [ipad] démarre l’app solstone sur cet ipad. si elle est déjà ouverte, { $doctor } indique le problème.
    }

browser.copy.linuxintakeoff = réactive-les avec { $cmd }.

browser.copy.linuxstep1intake = active-les avec { $cmd }.

browser.copy.linuxupdate = { $place ->
   *[computer] cette extension nécessite une version plus récente de l’app solstone sur cet ordinateur. exécute { $cmd } pour l’obtenir.
    [iphone] cette extension nécessite une version plus récente de l’app solstone sur cet iphone. exécute { $cmd } pour l’obtenir.
    [ipad] cette extension nécessite une version plus récente de l’app solstone sur cet ipad. exécute { $cmd } pour l’obtenir.
    }

browser.copy.nowallowseverywebsiteevery = { $value1 } autorise désormais tous les sites web. tous sont activés, sauf ceux que tu exclus.

browser.copy.onlythesitesalreadyallows = seuls les sites déjà autorisés par { $value1 } sont activés.

browser.copy.permissionschanged = { $browser ->
    [firefox] les autorisations de Firefox ont changé pendant l’enregistrement. réessaie.
    [edge] les autorisations d’Edge ont changé pendant l’enregistrement. réessaie.
    [chrome] les autorisations de Chrome ont changé pendant l’enregistrement. réessaie.
    [safari] les autorisations de Safari ont changé pendant l’enregistrement. réessaie.
   *[other] les autorisations de ton navigateur ont changé pendant l’enregistrement. réessaie.
    }

browser.copy.privatenote = { $surface ->
   *[desktop] cette extension ne reçoit rien en navigation privée.
    [mobile] cette extension ne reçoit rien en navigation privée.
    }

browser.copy.privatestate = { $surface ->
   *[desktop] fenêtre privée
    [mobile] navigation privée
    }

browser.copy.restricted = { $browser ->
    [firefox] Firefox ne permet pas aux extensions de fonctionner sur cette page
    [edge] Edge ne permet pas aux extensions de fonctionner sur cette page
    [chrome] Chrome ne permet pas aux extensions de fonctionner sur cette page
    [safari] Safari ne permet pas aux extensions de fonctionner sur cette page
   *[other] ton navigateur ne permet pas aux extensions de fonctionner sur cette page
    }

browser.copy.returnnote = cette page vérifie à nouveau quand tu y reviens.

browser.copy.sharegoesin = { $arg1 } ce que tu y partages va maintenant dans ton journal.

browser.copy.sharegoesinnow = { $arg1 } ce que tu y partages va maintenant dans ton journal.

browser.copy.sharingallcount = { $count ->
    [one] { $count } site exclu
    [many] { $count } de sites exclus
   *[other] { $count } sites exclus
    }

browser.copy.sharingevery = tous les sites

browser.copy.sheettitle = { $scope ->
   *[exact] ajouter { $host } ?
    [whole] ajouter tous les sites et pages de { $host } ?
    }

browser.copy.sownsettingsdont = les réglages de ce navigateur ({ $value1 }) ne montrent pas les sites que tu exclus. ils figurent dans la liste de solstone.

browser.copy.step1cantreach = { $place ->
   *[computer] l’extension solstone fonctionne avec l’app solstone sur cet ordinateur. sans l’app, elle ne reçoit rien. si l’app solstone n’est pas encore sur cet ordinateur, télécharge-la sur { $site }. cette page passe à la suite dès que l’app solstone répond.
    [iphone] l’extension solstone fonctionne avec l’app solstone sur cet iphone. sans l’app, elle ne reçoit rien. si l’app solstone n’est pas encore sur cet iphone, télécharge-la sur { $site }. cette page passe à la suite dès que l’app solstone répond.
    [ipad] l’extension solstone fonctionne avec l’app solstone sur cet ipad. sans l’app, elle ne reçoit rien. si l’app solstone n’est pas encore sur cet ipad, télécharge-la sur { $site }. cette page passe à la suite dès que l’app solstone répond.
    }

browser.copy.step1intakeoff = active-les dans les sources des paramètres de l’app solstone. la page passe à la suite toute seule.

browser.copy.step1notpaired = { $place ->
   *[computer] associe l’app solstone sur cet ordinateur à ton journal. cette page passe à la suite dès que c’est fait.
    [iphone] associe l’app solstone sur cet iphone à ton journal et confirme la marque de ton journal. cette page passe à la suite dès que c’est fait.
    [ipad] associe l’app solstone sur cet ipad à ton journal et confirme la marque de ton journal. cette page passe à la suite dès que c’est fait.
    }

browser.copy.step1openapp = { $place ->
   *[computer] l’extension solstone fonctionne avec l’app solstone sur cet ordinateur. sans l’app, elle ne reçoit rien. ouvre l’app solstone pour continuer. cette page passe à la suite dès que l’app répond.
    [iphone] l’extension solstone fonctionne avec l’app solstone sur cet iphone. sans l’app, elle ne reçoit rien. l’app solstone ne répond pas pour l’instant. cette extension réessaie toute seule et la page passe à la suite dès que l’app répond.
    [ipad] l’extension solstone fonctionne avec l’app solstone sur cet ipad. sans l’app, elle ne reçoit rien. l’app solstone ne répond pas pour l’instant. cette extension réessaie toute seule et la page passe à la suite dès que l’app répond.
    }

browser.copy.step2pending = tu donneras ton accord après l’étape ci-dessus.

browser.copy.stepextensionsleft = sous "Extensions" à gauche, choisis solstone.

browser.copy.stepforother = règle "Pour les autres sites web" sur "Autoriser".

browser.copy.stepotherwebsites = règle "Pour les autres sites web" sur "Autoriser".

browser.copy.stepsafariwebsites = dans Safari, choisis Safari › Réglages, puis "Sites web".

browser.copy.stepsettingsapps = dans Réglages, ouvre Apps, puis Safari, Extensions et solstone.

browser.copy.stillallowseverywebsite = { $value1 } autorise toujours tous les sites web.

browser.copy.stillisntallowingevery = { $value1 } n’autorise toujours pas tous les sites web.

browser.copy.thesolstoneextensionleavesit = l’extension solstone l’exclut. l’app solstone ne vérifie pas les fenêtres de ce navigateur ({ $value1 }) sur ton écran.

browser.copy.truncation = une partie de ce que tu as partagé sur ce site était trop longue pour être conservée.

browser.copy.tryagain = réessayer

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] si ce site est réglé sur "Refuser" dans les réglages des sites web de Safari, l’extension n’en reçoit rien.
    [safari-mobile] si ce site est réglé sur "Refuser" dans Réglages, sous Apps, Safari, Extensions, solstone, l’extension n’en reçoit rien.
    }

browser.copy.unknownstate = extension sans accès à cette page

browser.copy.warm1 = bienvenue dans solstone.

browser.copy.warm2 = l’app solstone reçoit ce que tu partages avec elle, et tout va dans ton journal.

browser.copy.warm3 = ton journal est toujours privé, rien qu’à toi.

browser.extension.addingsitecoversevery = ajouter un site couvre tous les sites et pages sous son nom.

browser.extension.clearedextensionsstorage = tu as effacé le stockage de cette extension. elle est donc en pause et les sites que tu avais exclus ne le sont plus. à la reprise, tous les sites autorisés par Safari iront dans ton journal.

browser.extension.clearedextensionsstorage2 = tu as effacé le stockage de cette extension. elle est donc en pause. à la reprise, tous les sites autorisés par Safari iront dans ton journal, sauf ceux que tu as exclus dans l’app solstone.

browser.extension.enterwebsiteaddresslike = saisis une adresse de site web, comme bank.com.

browser.extension.everysiteoffexcept = tous les sites sont désactivés, sauf ceux que tu as ajoutés un par un.

browser.extension.everysiteoffincluding = tous les sites sont désactivés, y compris ceux que tu as ajoutés un par un. ajoute un site pour le partager à nouveau.

browser.extension.everywebsiteincludingones = tous les sites, même ceux que tu consulteras plus tard, dès que ton navigateur les autorise. tu peux en exclure.

browser.extension.extensiontakesnothingfrom = cette extension ne reçoit rien des fenêtres privées.

browser.extension.extensiontakesonlysites = cette extension ne reçoit que le contenu des sites que tu as ajoutés, et tout va dans ton journal.

browser.extension.onlysitesallowopen = uniquement les sites que tu autorises. ouvre un site, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".

browser.extension.onlysitessafarialready = seuls les sites déjà autorisés par Safari sont activés. pour partager tous les sites :

browser.extension.safaristillisnt = Safari n’autorise toujours pas tous les sites web. règle "Tous les sites web" (ou "Autres sites web") sur "Autoriser".

browser.extension.safaristillisnt2 = Safari n’autorise toujours pas tous les sites web. règle "Pour les autres sites web" sur "Autoriser".

browser.extension.setallwebsitesother = régler "Tous les sites web" (ou "Autres sites web") sur "Autoriser".

browser.extension.shareall = tout partager

browser.extension.sharethemtoo = les partager aussi

browser.extension.sharingeverysiteincludes = partager tous les sites inclut les messages des sites de messagerie et de discussion et les mots saisis sans les envoyer. tout va dans ton journal.

browser.extension.sitesetdenythere = un site réglé sur "Refuser" reste désactivé.

browser.extension.solstoneextensionleavesout = l’extension solstone l’exclut. l’app solstone a besoin de l’autorisation "Accessibilité" pour exclure des sites web.

browser.extension.stopsharingeverysite = cesser le partage total

browser.extension.stopsharingeverysite2 = pour arrêter de partager tous les sites, règle "Tous les sites web" (ou "Autres sites web") sur "Demander" dans Réglages, sous Apps, Safari, Extensions, solstone.

browser.extension.stopsharingeverysite3 = pour arrêter de partager tous les sites, règle "Pour les autres sites web" sur "Demander" dans les réglages des sites web de Safari.

browser.failure.raw = erreur : { $raw }

browser.labels.onnow = activé

browser.labels.opensettings = ouvrir les paramètres

browser.labels.updatenow = mettre à jour maintenant

browser.manifest.description = l’extension solstone reçoit texte, adresses et structure générale des pages des sites que tu autorises. tout va dans ton journal.

browser.manifest.safaridescription = sur les sites que tu autorises, elle reçoit texte, adresses et structure des pages. tout va dans ton journal.

browser.options.addasite = ajouter un site

browser.options.addsitesoneat = ajouter des sites un à un

browser.options.agreeaddsitesone = accepter et ajouter les sites un par un

browser.options.agreegoon = accepter et continuer

browser.options.agreeshareeverysite = accepter et partager tous les sites

browser.options.choosefirst = choisir ton premier site

browser.options.documenttitle = paramètres de solstone

browser.options.keepmysites = garder mes sites

browser.options.leaveout = exclure

browser.options.leaveoutasite = exclure un site

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] recherche de l’app solstone sur cet ordinateur…
    [iphone] recherche de l’app solstone sur cet iphone…
    [ipad] recherche de l’app solstone sur cet ipad…
    }

browser.options.mobileplaceholder = eff.org

browser.options.pause = mettre en pause

browser.options.pauseheading = mettre en pause avec l’app solstone

browser.options.pausehelp = activé : quand l’app solstone sur cet ordinateur se met en pause, cette extension aussi. désactivé : quand tu mets l’app solstone en pause, cette extension continue de recevoir le contenu de tes sites partagés. tout va dans ton journal.

browser.options.pauselabel = mettre cette extension en pause en même temps que l’app solstone

browser.options.placeholder = mail.google.com

browser.options.readagain = relire

browser.options.remove = retirer

browser.options.shareeverysite = partager tous les sites

browser.options.siterowaria = { $action ->
   *[remove] retirer { $host }
    [include] inclure à nouveau { $host }
    }

browser.options.stopleavingout = ne plus exclure

browser.options.takesin = ce que reçoit l’extension solstone

browser.options.version = v{ $version }

browser.options.whatyoushare = ce que tu partages

browser.options.whichsitesdowant = quels sites veux-tu dans ton journal ?

browser.options.yoursites = tes sites

browser.page.markerstate = { $phase ->
   *[on] activé
    [paused] en pause
    }

browser.popup.about = à propos

browser.popup.added = ajouté

browser.popup.addedidle = ajouté. ouvre ou recharge un onglet

browser.popup.attentionheading = sites à vérifier

browser.popup.cantadd = page impossible à ajouter

browser.popup.copybutton = { $phase ->
   *[copy] copier
    [copied] copié
    }

browser.popup.copyfailed = impossible de copier. sélectionne le texte et copie-le.

browser.popup.included = inclus

browser.popup.leaveoutthis = exclure ce site

browser.popup.leftout = exclu

browser.popup.manage = gérer ›

browser.popup.notadded = non ajouté

browser.popup.nottakenin = aucune réception en cours

browser.popup.pauseall = { $phase ->
   *[running] tout mettre en pause
    [paused] reprendre
    }

browser.popup.reloadtab = recharge cet onglet pour commencer

browser.popup.removehost = retirer { $arg1 }

browser.popup.removethis = retirer ce site

browser.popup.settings = paramètres ›

browser.popup.sharing = partage

browser.popup.sitecountallon = { $count ->
    [one] { $count } site, tout est activé
    [many] { $count } de sites, tous activés
   *[other] { $count } sites, tous activés
    }

browser.popup.sitecountallpaused = { $count ->
    [one] { $count } site, tout est en pause
    [many] { $count } de sites, tous en pause
   *[other] { $count } sites, tous en pause
    }

browser.popup.sitecountmixed = { $count ->
    [one] { $count } site · activés : { $on }
    [many] { $count } de sites · activés : { $on }
   *[other] { $count } sites · activés : { $on }
    }

browser.popup.sitecountonly = { $count ->
    [one] { $count } site
    [many] { $count } de sites
   *[other] { $count } sites
    }

browser.popup.stopleavinghostout = lever l’exclusion de { $value1 }

browser.popup.stopleavingsiteout = lever l’exclusion de ce site

browser.popup.thispage = cette page

browser.popup.whattakes = ce que reçoit l’extension

browser.status.apppausedheadline = { $surface ->
   *[desktop] l’app solstone est en pause
    [mobile] Safari est en pause dans l’app solstone
    }

browser.status.apppausednote = { $place ->
   *[computer] l’app solstone est en pause sur cet ordinateur
    [iphone] l’app solstone est en pause sur cet iphone
    [ipad] l’app solstone est en pause sur cet ipad
    }

browser.status.apppausedreason = { $surface ->
   *[desktop] la pause ne retient pas ce qui a déjà été reçu. reprends depuis l’app solstone.
    [mobile] la pause ne retient pas ce qui a déjà été reçu. réactive Safari dans l’app solstone.
    }

browser.status.cantreach = l’app solstone est injoignable

browser.status.cantreachanswering = { $place ->
   *[computer] l’app solstone ne répond pas sur cet ordinateur. ouvre-la pour continuer.
    [iphone] l’app solstone ne répond pas sur cet iphone pour l’instant. cette extension réessaie toute seule.
    [ipad] l’app solstone ne répond pas sur cet ipad pour l’instant. cette extension réessaie toute seule.
    }

browser.status.cantreachgetapp = { $place ->
   *[computer] l’extension solstone fonctionne avec l’app solstone sur cet ordinateur. si l’app solstone n’y est pas encore, télécharge-la sur { $site }.
    [iphone] l’extension solstone fonctionne avec l’app solstone sur cet iphone. si l’app solstone n’y est pas encore, télécharge-la sur { $site }.
    [ipad] l’extension solstone fonctionne avec l’app solstone sur cet ipad. si l’app solstone n’y est pas encore, télécharge-la sur { $site }.
    }

browser.status.cantreachreopen = { $place ->
   *[computer] ouvre l’app solstone sur cet ordinateur. si elle est déjà ouverte, regarde sous les sources dans ses paramètres.
    [iphone] l’app solstone ne répond pas sur cet iphone pour l’instant. cette extension réessaie toute seule.
    [ipad] l’app solstone ne répond pas sur cet ipad pour l’instant. cette extension réessaie toute seule.
    }

browser.status.changingsites = modification en cours

browser.status.connecting = connexion à l’app solstone en cours

browser.status.finishsetup = terminer la configuration

browser.status.foundsolstoneapp = app solstone trouvée

browser.status.foundsolstoneapps = app solstone trouvée. elle est en pause.

browser.status.getapp = obtenir l’app solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] aucun de tes sites n’est ouvert pour l’instant.
    [all] aucun des sites que tu partages n’est ouvert pour l’instant.
    }

browser.status.intakeheld = { $place ->
   *[computer] l’app solstone ne reçoit pas de nouvelles pages sur cet ordinateur pour l’instant.
    [iphone] l’app solstone ne reçoit pas de nouvelles pages sur cet iphone pour l’instant.
    [ipad] l’app solstone ne reçoit pas de nouvelles pages sur cet ipad pour l’instant.
    }

browser.status.keptfornow = { $place ->
   *[computer] conservé sur cet ordinateur pour l’instant
    [iphone] conservé sur cet iphone pour l’instant
    [ipad] conservé sur cet ipad pour l’instant
    }

browser.status.keptfornowreason = { $place ->
   *[computer] ce que tu partages via ce navigateur reste sur cet ordinateur pour l’instant. les détails sont dans l’app solstone.
    [iphone] ce que tu partages via ce navigateur reste sur cet iphone pour l’instant. les détails sont dans l’app solstone.
    [ipad] ce que tu partages via ce navigateur reste sur cet ipad pour l’instant. les détails sont dans l’app solstone.
    }

browser.status.keptwaiting = { $place ->
   *[computer] conservé sur cet ordinateur en attendant le transfert dans ton journal
    [iphone] conservé sur cet iphone en attendant le transfert dans ton journal
    [ipad] conservé sur cet ipad en attendant le transfert dans ton journal
    }

browser.status.lastpages = les dernières pages sont arrivées dans ton journal

browser.status.lostbrowsers = une partie de ce que tu as partagé via tes navigateurs n’a pas pu être conservée et n’ira pas dans ton journal. les détails sont dans l’app solstone.

browser.status.lostthis = une partie de ce que tu as partagé via ce navigateur n’a pas pu être conservée et n’ira pas dans ton journal.

browser.status.noroom = plus de place pour l’instant

browser.status.nosites = aucun site pour l’instant

browser.status.nothingfrombrowser = rien de nouveau n’est reçu de ce navigateur

browser.status.nothingnew = rien de nouveau n’est reçu

browser.status.nothingrightnow = rien de nouveau n’est reçu pour l’instant

browser.status.nothingwaiting = rien en attente de transfert dans ton journal

browser.status.notpaired = { $place ->
   *[computer] associe l’app solstone sur cet ordinateur à ton journal, puis reviens ici.
    [iphone] associe l’app solstone sur cet iphone à ton journal et confirme la marque de ton journal, puis reviens ici.
    [ipad] associe l’app solstone sur cet ipad à ton journal et confirme la marque de ton journal, puis reviens ici.
    }

browser.status.notpairedheadline = l’app solstone n’est pas encore associée

browser.status.notreaching = n’arrive pas dans ton journal

browser.status.nowordyet = on ne sait pas encore si ça arrive dans ton journal

browser.status.openandadd = ouvre un site que tu veux partager et choisis "ajouter ce site".

browser.status.pagesoff = les pages web sont désactivées dans l’app solstone

browser.status.pausedhere = en pause dans ce navigateur

browser.status.pausedoesnthold = la pause ne retient pas ce qui a déjà été reçu.

browser.status.pressure = ce que tu as partagé via ce navigateur attend que l’app solstone l’accepte. la réception reprend dès qu’il y a de la place.

browser.status.reaching = arrive dans ton journal

browser.status.readthenchoose = lis ce que reçoit l’extension solstone, puis choisis ton premier site.

browser.status.sitesneedattention = { $count ->
    [one] { $count } site à vérifier
    [many] { $count } de sites à vérifier
   *[other] { $count } sites à vérifier
    }

browser.status.somecouldnt = certaines pages n’ont pas pu être conservées

browser.status.stopleavinghostout = lever l’exclusion de { $value1 }

browser.status.storefull = { $place ->
   *[computer] il n’y a plus de place sur cet ordinateur pour ce que tu partages via tes navigateurs. la réception de nouvelles pages reprendra quand il y aura de la place. les détails sont dans l’app solstone.
    [iphone] il n’y a plus de place sur cet iphone pour les pages Safari. ouvre l’app solstone pour faire de la place.
    [ipad] il n’y a plus de place sur cet ipad pour les pages Safari. ouvre l’app solstone pour faire de la place.
    }

browser.status.turnpageson = réactive les pages web dans les sources des paramètres de l’app solstone.

browser.status.unavailable = état indisponible

browser.status.unavailablereason = l’extension solstone ne peut pas afficher son état pour l’instant.

browser.status.untilanswers = rien n’est reçu tant que l’app ne répond pas

browser.status.untilpaired = rien n’est reçu tant que l’app n’est pas associée

browser.status.untilroom = rien de nouveau n’est reçu tant qu’il manque de la place

browser.status.untilsaved = rien de nouveau n’est reçu avant l’enregistrement

browser.status.untilupdated = rien de nouveau n’est reçu avant la mise à jour

browser.status.untilyouadd = rien n’est reçu tant que tu n’ajoutes pas de site

browser.status.untilyoudo = rien ne sera reçu d’ici là

browser.status.updateapp = { $place ->
   *[computer] cette extension nécessite une version plus récente de l’app solstone sur cet ordinateur. regarde sous les mises à jour dans les paramètres de l’app solstone.
    [iphone] mets à jour l’app solstone sur cet iphone.
    [ipad] mets à jour l’app solstone sur cet ipad.
    }

browser.status.updateappheadline = mettre l’app solstone à jour

browser.status.updatechecking = { $place ->
   *[computer] l’app solstone sur cet ordinateur nécessite une version plus récente de cette extension. { $browser } la recherche.
    [iphone] l’app solstone sur cet iphone nécessite une version plus récente de cette extension. { $browser } la recherche.
    [ipad] l’app solstone sur cet ipad nécessite une version plus récente de cette extension. { $browser } la recherche.
    }

browser.status.updateextension = mettre à jour l’extension solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] l’app solstone sur cet ordinateur nécessite une version plus récente de cette extension. dans Firefox, ouvre "Extensions et thèmes", puis choisis "Rechercher des mises à jour" dans le menu de la roue dentée.
    [iphone] l’app solstone sur cet iphone nécessite une version plus récente de cette extension. dans Firefox, ouvre "Extensions et thèmes", puis choisis "Rechercher des mises à jour" dans le menu de la roue dentée.
    [ipad] l’app solstone sur cet ipad nécessite une version plus récente de cette extension. dans Firefox, ouvre "Extensions et thèmes", puis choisis "Rechercher des mises à jour" dans le menu de la roue dentée.
    }

browser.status.updatepending = { $place ->
   *[computer] l’app solstone sur cet ordinateur nécessite une version plus récente de cette extension. { $browser } ne l’a pas encore trouvée et la recherchera à nouveau automatiquement.
    [iphone] l’app solstone sur cet iphone nécessite une version plus récente de cette extension. { $browser } ne l’a pas encore trouvée et la recherchera à nouveau automatiquement.
    [ipad] l’app solstone sur cet ipad nécessite une version plus récente de cette extension. { $browser } ne l’a pas encore trouvée et la recherchera à nouveau automatiquement.
    }

browser.status.updateready = mise à jour prête.

browser.status.updatesafarimanual = { $place ->
   *[computer] l’app solstone sur cet ordinateur nécessite une version plus récente de cette extension. pour Safari, elle est fournie avec l’app solstone. mets donc l’app à jour.
    [iphone] l’app solstone sur cet iphone nécessite une version plus récente de cette extension. pour Safari, elle est fournie avec l’app solstone. mets donc l’app à jour.
    [ipad] l’app solstone sur cet ipad nécessite une version plus récente de cette extension. pour Safari, elle est fournie avec l’app solstone. mets donc l’app à jour.
    }

browser.status.waitedweek = { $place ->
   *[computer] certaines pages de tes navigateurs attendent depuis plus d’une semaine d’entrer dans ton journal. elles sont toujours conservées sur cet ordinateur. l’app solstone contient les détails.
    [iphone] certaines pages de Safari attendent depuis plus d’une semaine d’entrer dans ton journal. elles sont toujours conservées sur cet iphone. ouvre l’app solstone pour les vérifier.
    [ipad] certaines pages de Safari attendent depuis plus d’une semaine d’entrer dans ton journal. elles sont toujours conservées sur cet ipad. ouvre l’app solstone pour les vérifier.
}

browser.status.waitedweekheadline = des pages attendent depuis plus d’une semaine

browser.copy.declineddesktop = { $browser ->
    [firefox] autorisation refusée. seuls les sites déjà autorisés par Firefox sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".
    [edge] autorisation refusée. seuls les sites déjà autorisés par Edge sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".
    [chrome] autorisation refusée. seuls les sites déjà autorisés par Chrome sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".
    [safari] autorisation refusée. seuls les sites déjà autorisés par Safari sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".
   *[other] autorisation refusée. seuls les sites déjà autorisés par ton navigateur sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site".
    }

browser.copy.declinedipad = autorisation refusée. seuls les sites déjà autorisés par Safari sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis le bouton des extensions dans la barre d’adresse de Safari, puis choisis "ajouter ce site".

browser.copy.declinediphone = autorisation refusée. seuls les sites déjà autorisés par Safari sont activés. pour ajouter un site, ouvre-le, ouvre solstone depuis le menu de la page de Safari, puis choisis "ajouter ce site".

browser.copy.everysiteexcluded = { $count ->
    [one] tous les sites · { $count } exclu
    [many] tous les sites · { $count } exclus
   *[other] tous les sites · { $count } exclus
    }

browser.copy.step3desktop = { $browser ->
    [firefox] ouvre un site que tu veux partager, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site". Firefox te demandera de l’autoriser.
    [edge] ouvre un site que tu veux partager, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site". Edge te demandera de l’autoriser.
    [chrome] ouvre un site que tu veux partager, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site". Chrome te demandera de l’autoriser.
    [safari] ouvre un site que tu veux partager, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site". Safari te demandera de l’autoriser.
   *[other] ouvre un site que tu veux partager, ouvre solstone depuis la barre d’outils ou le menu des extensions du navigateur, puis choisis "ajouter ce site". ton navigateur te demandera de l’autoriser.
    }

browser.copy.step3ipad = ouvre un site que tu veux partager, ouvre solstone depuis le bouton des extensions dans la barre d’adresse de Safari, puis choisis "ajouter ce site". Safari te demandera de l’autoriser.

browser.copy.step3iphone = ouvre un site que tu veux partager, ouvre solstone depuis le menu de la page de Safari, puis choisis "ajouter ce site". Safari te demandera de l’autoriser.

browser.status.fencednotgranted = { $surface ->
   *[default] aucun des sites de ta liste n’a encore sa propre autorisation dans ce navigateur. autorise-les dans les paramètres du navigateur, ou ouvre un nouveau site que tu veux partager et choisis "ajouter ce site".
    [safari-mobile] aucun des sites de ta liste n’a encore sa propre autorisation dans ce navigateur. autorise-les dans Réglages, sous Apps, Safari, Extensions, solstone, ou ouvre un nouveau site que tu veux partager et choisis "ajouter ce site".
}

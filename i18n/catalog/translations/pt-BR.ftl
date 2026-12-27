browser.about.block = extensão solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    [one] há { $count } dia
    [many] há { $count } de dias
   *[other] há { $count } dias
}

browser.about.extensionversion = extensão solstone { $value1 }

browser.about.hoursago = { $count ->
    [one] há { $count } hora
    [many] há { $count } de horas
   *[other] há { $count } horas
}

browser.about.journalunknown = versão do diário desconhecida

browser.about.justnow = agora há pouco

browser.about.lastseen = { $space }· visto pela última vez { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    [one] há { $count } minuto
    [many] há { $count } de minutos
   *[other] há { $count } minutos
}

browser.brand.name = solstone

browser.chrome.addthissite = adicionar este site

browser.chrome.dismiss = dispensar

browser.chrome.inyourbrowser = no seu navegador

browser.chrome.itgoesto = vai para

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] para incluir um, defina como Permitir nos ajustes de sites do Safari para o solstone.
    [safari-mobile] para incluir um, defina como Permitir em Ajustes, em Apps, Safari, Extensões, solstone.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] um site definido como Negar nos ajustes de sites do Safari continua desativado.
    [safari-mobile] em Ajustes, em Apps, Safari, Extensões, solstone, um site definido como Negar continua desativado.
}

browser.copy.addblockedbelow = o Safari não vai perguntar sobre { $arg1 } enquanto permite { $under }. para adicionar { $arg3 }, defina como Permitir nos ajustes de sites do Safari.

browser.copy.adddenied = permissão recusada. nada foi adicionado.

browser.copy.added = { $scope ->
   *[exact] { $host } adicionado.
    [whole] todos os sites e páginas de { $host } adicionados.
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host } adicionado.
    [whole] todos os sites e páginas de { $host } adicionados.
}

browser.copy.addhelp = adicionar bank.com compartilha todos os sites e páginas de bank.com, como www.bank.com e login.bank.com. para compartilhar só uma parte, adicione esse endereço, como mail.google.com.

browser.copy.addhelpjoined = { $browser ->
    [firefox] um site que você permite nas próprias configurações do Firefox também fica ativado.
    [edge] um site que você permite nas próprias configurações do Edge também fica ativado.
    [chrome] um site que você permite nas próprias configurações do Chrome também fica ativado.
    [safari] um site que você permite nos próprios ajustes do Safari também fica ativado.
   *[other] um site que você permite nas próprias configurações do seu navegador também fica ativado.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] um site que você permite nas próprias configurações do Firefox também é adicionado aqui.
    [edge] um site que você permite nas próprias configurações do Edge também é adicionado aqui.
    [chrome] um site que você permite nas próprias configurações do Chrome também é adicionado aqui.
    [safari] um site que você permite nos próprios ajustes do Safari também é adicionado aqui.
   *[other] um site que você permite nas próprias configurações do seu navegador também é adicionado aqui.
}

browser.copy.addnotnow = não é possível adicionar um site agora. o estado acima diz por quê.

browser.copy.allowin = { $browser ->
    [firefox] permitir no Firefox
    [edge] permitir no Edge
    [chrome] permitir no Chrome
    [safari] permitir no Safari
   *[other] permitir no seu navegador
}

browser.copy.allowsallofbutthe = o { $value1 } permite tudo de { $value2 }, mas a extensão solstone recebe só a parte que você adicionou. compartilhar tudo pode incluir mensagens em sites de e-mail e conversa, e palavras que você digitou e ainda não enviou, e tudo vai para o seu diário.

browser.copy.allowseverywebsitesoevery = o { $value1 } permite todos os sites, então todos os sites estão ativados, exceto o que você deixa de fora.

browser.copy.allowsmoreofsomesites = o { $value1 } permite mais de alguns sites que você adicionou, como { $value2 }, mas a extensão solstone recebe só as partes deles que você adicionou. compartilhar todos eles pode incluir mensagens em sites de e-mail e conversa, e palavras que você digitou e ainda não enviou, e tudo vai para o seu diário.

browser.copy.allowsmorethanyoursites = o { $value1 } permite mais do que os seus sites. { $value2 }

browser.copy.allowsthesolstoneextensionon = o { $value1 } permite a extensão solstone em todos os sites, mas só os sites que você adicionou são recebidos. compartilhar todos os sites inclui mensagens em sites de e-mail e conversa, e palavras que você digitou e ainda não enviou, e tudo vai para o seu diário.

browser.copy.allowsthesolstoneextensionon2 = o { $value1 } permite a extensão solstone em sites que você não adicionou, como { $value2 }, mas só os sites que você adicionou são recebidos. compartilhá-los pode incluir mensagens em sites de e-mail e conversa, e palavras que você digitou e ainda não enviou, e tudo vai para o seu diário.

browser.copy.allsitesandpagesare = todos os sites e páginas de { $value1 } não estão mais de fora.

browser.copy.alreadyallowseverywebsiteso = o { $value1 } já permite todos os sites, então concordar compartilha todos os sites. para escolher os sites um a um, altere isso no { $value2 } primeiro.

browser.copy.appleftoutaway = o app solstone também deixa isso de fora.

browser.copy.appleftoutsiteson = mantido fora do seu diário, inclusive esta janela do navegador na sua tela e a atividade.

browser.copy.appleftoutunreadable = a extensão solstone deixa isso de fora. o app solstone não consegue ler os endereços de página do { $value1 } agora, então o { $value1 } fica fora do que o app recebe da sua tela até conseguir lê-los.

browser.copy.apponlyleftout = de fora no app solstone

browser.copy.browsername = { $brand ->
        [firefox] Firefox
        [edge] Edge
        [chrome] Chrome
        [safari] Safari
       *[other] seu navegador
    }

browser.copy.checkagain = verificar de novo

browser.copy.checking = { $browser ->
    [firefox] verificando o Firefox…
    [edge] verificando o Edge…
    [chrome] verificando o Chrome…
    [safari] verificando o Safari…
   *[other] verificando o seu navegador…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] não foi possível verificar o que o Firefox permite. tente novamente.
    [edge] não foi possível verificar o que o Edge permite. tente novamente.
    [chrome] não foi possível verificar o que o Chrome permite. tente novamente.
    [safari] não foi possível verificar o que o Safari permite. tente novamente.
   *[other] não foi possível verificar o que o seu navegador permite. tente novamente.
}

browser.copy.couldntstart = não foi possível iniciar nos seus sites

browser.copy.deniednote = { $surface ->
   *[safari-desktop] para incluí-lo, defina como Permitir nos ajustes de sites do Safari.
    [safari-mobile] para incluí-lo, defina como Permitir em Ajustes, em Apps, Safari, Extensões, solstone.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] o Firefox não deixa esta extensão receber estes sites:
    [edge] o Edge não deixa esta extensão receber estes sites:
    [chrome] o Chrome não deixa esta extensão receber estes sites:
    [safari] o Safari está negando estes sites, então eles não são recebidos:
   *[other] o seu navegador não deixa esta extensão receber estes sites:
}

browser.copy.denyingsite = { $browser ->
    [firefox] o Firefox está negando este site
    [edge] o Edge está negando este site
    [chrome] o Chrome está negando este site
    [safari] o Safari está negando este site
   *[other] o seu navegador está negando este site
}

browser.copy.desktopactivityon = a extensão solstone não está recebendo este site. a atividade deste navegador ainda vai para o seu diário.

browser.copy.desktopscreenon = a extensão solstone não está recebendo este site. a sua tela ainda vai para o seu diário.

browser.copy.disclosure = { $place ->
   *[computer] para onde vai: nada sai deste navegador exceto para o app solstone neste computador. de lá vai para o seu diário pelo link que o app solstone já usa.
    [iphone] para onde vai: nada sai deste navegador exceto para o app solstone neste iphone. de lá vai para o seu diário pelo link que o app solstone já usa. a extensão solstone continua recebendo os sites que você permite enquanto o app solstone está fechado. o que ela recebe espera neste iphone e vai para o seu diário na próxima vez que você abrir o app solstone.
    [ipad] para onde vai: nada sai deste navegador exceto para o app solstone neste ipad. de lá vai para o seu diário pelo link que o app solstone já usa. a extensão solstone continua recebendo os sites que você permite enquanto o app solstone está fechado. o que ela recebe espera neste ipad e vai para o seu diário na próxima vez que você abrir o app solstone.
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] pause quando quiser na extensão solstone. pausar o app solstone também para esta extensão, a menos que você desative isso nas configurações. pausar não retém o que já foi recebido. se você remover um site, nada novo vem dele; o que já está no seu diário fica lá.
    [mobile] pause quando quiser na extensão solstone. pausar não retém o que já foi recebido. se você remover um site, nada novo vem dele; o que já está no seu diário fica lá.
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] a extensão solstone não recebe nada de janelas privadas, mesmo onde o seu navegador permite que ela funcione ali. isso vale só para esta extensão.
    [mobile] a extensão solstone não recebe nada da navegação privada, mesmo onde o Safari permite que ela funcione ali. isso vale só para esta extensão.
}

browser.copy.disclosurerest = os sites que você permite no navegador são os sites que a extensão solstone recebe, e isso pode ser todos os sites. nesses sites, ela recebe o texto da página e o layout aproximado sempre que uma aba está aberta, e tudo vai para o seu diário:
    - o texto que você vê, o texto que veria ao rolar, texto em abas em segundo plano, alguns rótulos que as páginas fornecem para leitores de tela e dicas, e texto que a página tem mas não mostra
    - o endereço de cada página, sem nada depois de ? ou #, o título, quando você estava nela, e os sites para os quais os links apontam
    - se a aba estava na frente, se a janela tinha foco, se áudio ou vídeo estava tocando, o idioma da página, qual é o navegador, e há quanto tempo a aba está aberta
    - num site de e-mail ou de conversa, as suas mensagens
    - algumas palavras que você digitou e ainda não enviou, e qualquer coisa que um site mostre, mesmo algo que você consideraria secreto, como um código num e-mail{ $blank }nunca pixels. nunca HTML bruto. sites que você deixa de fora não são recebidos, mas outros sites mostrados dentro dessas páginas ainda são.{ $blank }sem analytics. sem telemetria. sem contato com o fabricante. ninguém é contado.

browser.copy.extensionleftout = a extensão solstone deixa isso de fora.

browser.copy.failadd = não foi possível adicionar o site. tente novamente.

browser.copy.failedbody = { $browser ->
    [firefox] algo deu errado ao ativar todos os sites no Firefox.
    [edge] algo deu errado ao ativar todos os sites no Edge.
    [chrome] algo deu errado ao ativar todos os sites no Chrome.
    [safari] algo deu errado ao ativar todos os sites no Safari.
   *[other] algo deu errado ao ativar todos os sites no seu navegador.
}

browser.copy.failgeneric = algo deu errado. tente novamente.

browser.copy.failleftout = este site está de fora. pare de deixá-lo de fora primeiro.

browser.copy.failpage = não foi possível guardar uma página deste site

browser.copy.failpageretry = não foi possível guardar uma página deste site. a extensão tenta novamente quando a página muda.

browser.copy.failrestartsite = não foi possível iniciar neste site. remova-o e adicione-o de novo.

browser.copy.failsave = não foi possível salvar isso. tente novamente.

browser.copy.failsetupfirst = conclua a configuração primeiro.

browser.copy.failsite = algo deu errado neste site

browser.copy.failsitefull = não há mais espaço para este site agora

browser.copy.fielderror = digite um endereço de site, como mail.google.com.

browser.copy.hostalready = { $host } já está na sua lista.

browser.copy.hostremoved = { $host } removido. nada novo vem dele; o que já está no seu diário fica lá.

browser.copy.isleftoutstopleaving = { $value1 } está de fora. pare de deixá-lo de fora primeiro.

browser.copy.isnolongerleftout = { $value1 } não está mais de fora.

browser.copy.isntallowingeverywebsite = o { $value1 } não está permitindo todos os sites

browser.copy.leaveouthelp = deixar bank.com de fora deixa de fora todos os sites e páginas de bank.com, como www.bank.com e login.bank.com, mesmo dentro de outra página. outros sites mostrados dentro das páginas dele ainda são compartilhados, a menos que você os deixe de fora também.

browser.copy.leaveoutneedsaccess = para deixar sites de fora, permita Acessibilidade nas configurações do app solstone.

browser.copy.leaveoutnote = { $scope ->
   *[exact] deixar de fora cobre { $host }. outros sites mostrados dentro das páginas dele ainda são compartilhados.
    [whole] deixar de fora cobre todos os sites e páginas de { $host }. outros sites mostrados dentro deles ainda são compartilhados.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host } deixado de fora. outros sites mostrados dentro das páginas dele ainda são compartilhados.
    [whole] todos os sites e páginas de { $host } deixados de fora. outros sites mostrados dentro deles ainda são compartilhados.
}

browser.copy.leftoutsummary = { $count ->
    [one] { $count } site deixado de fora
    [many] { $count } de sites deixados de fora
   *[other] { $count } sites deixados de fora
}

browser.copy.linuxcantreach = { $place ->
   *[computer] inicie o app solstone neste computador. se ele já estiver em execução, { $doctor } diz o que está errado.
    [iphone] inicie o app solstone neste iphone. se ele já estiver em execução, { $doctor } diz o que está errado.
    [ipad] inicie o app solstone neste ipad. se ele já estiver em execução, { $doctor } diz o que está errado.
}

browser.copy.linuxintakeoff = ative-as de novo com { $cmd }.

browser.copy.linuxstep1intake = ative-as com { $cmd }.

browser.copy.linuxupdate = { $place ->
   *[computer] esta extensão precisa de uma versão mais nova do app solstone neste computador. execute { $cmd } para obtê-la.
    [iphone] esta extensão precisa de uma versão mais nova do app solstone neste iphone. execute { $cmd } para obtê-la.
    [ipad] esta extensão precisa de uma versão mais nova do app solstone neste ipad. execute { $cmd } para obtê-la.
}

browser.copy.nowallowseverywebsiteevery = o { $value1 } agora permite todos os sites. todos os sites estão ativados, exceto o que você deixa de fora.

browser.copy.onlythesitesalreadyallows = só os sites que o { $value1 } já permite estão ativados.

browser.copy.permissionschanged = { $browser ->
    [firefox] as permissões do Firefox mudaram ao salvar. tente novamente.
    [edge] as permissões do Edge mudaram ao salvar. tente novamente.
    [chrome] as permissões do Chrome mudaram ao salvar. tente novamente.
    [safari] as permissões do Safari mudaram ao salvar. tente novamente.
   *[other] as permissões do seu navegador mudaram ao salvar. tente novamente.
}

browser.copy.privatenote = { $surface ->
   *[desktop] esta extensão não recebe nada da navegação privada.
    [mobile] esta extensão não recebe nada da navegação privada.
}

browser.copy.privatestate = { $surface ->
   *[desktop] janela privada
    [mobile] navegação privada
}

browser.copy.restricted = { $browser ->
    [firefox] o Firefox não deixa extensões funcionarem nesta página
    [edge] o Edge não deixa extensões funcionarem nesta página
    [chrome] o Chrome não deixa extensões funcionarem nesta página
    [safari] o Safari não deixa extensões funcionarem nesta página
   *[other] o seu navegador não deixa extensões funcionarem nesta página
}

browser.copy.returnnote = esta página verifica de novo quando você volta a ela.

browser.copy.sharegoesin = { $arg1 } o que você compartilha lá agora vai para o seu diário.

browser.copy.sharegoesinnow = { $arg1 } o que você compartilha lá agora vai para o seu diário.

browser.copy.sharingallcount = { $count ->
    [one] { $count } site deixado de fora
    [many] { $count } de sites deixados de fora
   *[other] { $count } sites deixados de fora
}

browser.copy.sharingevery = todos os sites

browser.copy.sheettitle = { $scope ->
   *[exact] adicionar { $host }?
    [whole] adicionar todos os sites e páginas de { $host }?
}

browser.copy.sownsettingsdont = as próprias configurações do { $value1 } não mostram os sites que você deixa de fora. eles estão na lista do solstone.

browser.copy.step1cantreach = { $place ->
   *[computer] a extensão solstone funciona com o app solstone neste computador, e nada é recebido sem ele. se o app solstone ainda não está neste computador, obtenha-o em { $site }. esta página segue sozinha quando o app solstone responder.
    [iphone] a extensão solstone funciona com o app solstone neste iphone, e nada é recebido sem ele. se o app solstone ainda não está neste iphone, obtenha-o em { $site }. esta página segue sozinha quando o app solstone responder.
    [ipad] a extensão solstone funciona com o app solstone neste ipad, e nada é recebido sem ele. se o app solstone ainda não está neste ipad, obtenha-o em { $site }. esta página segue sozinha quando o app solstone responder.
}

browser.copy.step1intakeoff = ative-as em fontes, nas configurações do app solstone. esta página segue sozinha.

browser.copy.step1notpaired = { $place ->
   *[computer] pareie o app solstone neste computador com o seu diário. esta página segue sozinha quando ele estiver pareado.
    [iphone] pareie o app solstone neste iphone com o seu diário e confirme a marca do seu diário. esta página segue sozinha quando você tiver feito isso.
    [ipad] pareie o app solstone neste ipad com o seu diário e confirme a marca do seu diário. esta página segue sozinha quando você tiver feito isso.
}

browser.copy.step1openapp = { $place ->
   *[computer] a extensão solstone funciona com o app solstone neste computador, e nada é recebido sem ele. abra o app solstone para seguir. esta página segue sozinha quando ele responder.
    [iphone] a extensão solstone funciona com o app solstone neste iphone, e nada é recebido sem ele. o app solstone não está respondendo agora. esta extensão tenta novamente sozinha, e esta página segue sozinha quando ele responder.
    [ipad] a extensão solstone funciona com o app solstone neste ipad, e nada é recebido sem ele. o app solstone não está respondendo agora. esta extensão tenta novamente sozinha, e esta página segue sozinha quando ele responder.
}

browser.copy.step2pending = você vai concordar com isto quando a etapa acima estiver feita.

browser.copy.stepextensionsleft = em Extensões, à esquerda, escolha solstone.

browser.copy.stepforother = defina Para outros sites como Permitir.

browser.copy.stepotherwebsites = defina Para outros sites como Permitir.

browser.copy.stepsafariwebsites = no Safari, escolha Safari › Ajustes e depois Sites.

browser.copy.stepsettingsapps = em Ajustes, abra Apps, depois Safari, depois Extensões, depois solstone.

browser.copy.stillallowseverywebsite = o { $value1 } ainda permite todos os sites.

browser.copy.stillisntallowingevery = o { $value1 } ainda não está permitindo todos os sites.

browser.copy.thesolstoneextensionleavesit = a extensão solstone deixa isso de fora. o app solstone não verifica as janelas do { $value1 } na sua tela.

browser.copy.truncation = parte do que você compartilhou neste site era longa demais para guardar

browser.copy.tryagain = tentar novamente

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] se estiver definido como Negar nos ajustes de sites do Safari, não é recebido.
    [safari-mobile] se estiver definido como Negar em Ajustes, em Apps, Safari, Extensões, solstone, não é recebido.
}

browser.copy.unknownstate = esta extensão não consegue acessar esta página

browser.copy.warm1 = boas-vindas ao solstone.

browser.copy.warm2 = o app solstone recebe o que você compartilha com ele, e tudo vai para o seu diário.

browser.copy.warm3 = seu diário continua sempre privado, e só seu.

browser.extension.addingsitecoversevery = adicionar um site cobre todos os sites e páginas abaixo dele.

browser.extension.clearedextensionsstorage = você limpou o armazenamento desta extensão, então ela está em pausa, e os sites que você deixou de fora não estão mais de fora. quando você retomar, todos os sites que o Safari permite vão para o seu diário.

browser.extension.clearedextensionsstorage2 = você limpou o armazenamento desta extensão, então ela está em pausa. quando você retomar, todos os sites que o Safari permite vão para o seu diário, exceto o que você deixou de fora no app solstone.

browser.extension.enterwebsiteaddresslike = digite um endereço de site, como bank.com.

browser.extension.everysiteoffexcept = todos os sites estão desativados, exceto os sites que você adicionou um a um.

browser.extension.everysiteoffincluding = todos os sites estão desativados, inclusive os sites que você adicionou um a um. adicione um site para compartilhá-lo de novo.

browser.extension.everywebsiteincludingones = todos os sites, inclusive os que você visitar depois, quando o seu navegador permitir. você pode deixar sites de fora.

browser.extension.extensiontakesnothingfrom = esta extensão não recebe nada de janelas privadas.

browser.extension.extensiontakesonlysites = esta extensão recebe só os sites que você adicionou, e tudo vai para o seu diário.

browser.extension.onlysitesallowopen = só os sites que você permite. abra um site, abra o solstone na barra de ferramentas ou no menu de extensões do seu navegador e escolha adicionar este site.

browser.extension.onlysitessafarialready = só os sites que o Safari já permite estão ativados. para compartilhar todos os sites:

browser.extension.safaristillisnt = o Safari ainda não está permitindo todos os sites. defina Todos os sites (ou Outros sites) como Permitir.

browser.extension.safaristillisnt2 = o Safari ainda não está permitindo todos os sites. defina Para outros sites como Permitir.

browser.extension.setallwebsitesother = defina Todos os sites (ou Outros sites) como Permitir.

browser.extension.shareall = compartilhar tudo

browser.extension.sharethemtoo = compartilhá-los também

browser.extension.sharingeverysiteincludes = compartilhar todos os sites inclui mensagens em sites de e-mail e conversa, e palavras que você digitou e ainda não enviou, e tudo vai para o seu diário.

browser.extension.sitesetdenythere = um site definido como Negar ali continua desativado.

browser.extension.solstoneextensionleavesout = a extensão solstone deixa isso de fora. o app solstone não pode deixar sites de fora até ter Acessibilidade.

browser.extension.stopsharingeverysite = parar de compartilhar todos os sites

browser.extension.stopsharingeverysite2 = para parar de compartilhar todos os sites, defina Todos os sites (ou Outros sites) como Perguntar em Ajustes, em Apps, Safari, Extensões, solstone.

browser.extension.stopsharingeverysite3 = para parar de compartilhar todos os sites, defina Para outros sites como Perguntar nos ajustes de sites do Safari.

browser.failure.raw = algo deu errado: { $raw }

browser.labels.onnow = ativado agora

browser.labels.opensettings = abrir configurações

browser.labels.updatenow = atualizar agora

browser.manifest.description = nos sites que você permite, a extensão solstone recebe texto da página, endereços e layout aproximado, e tudo vai para o seu diário.

browser.manifest.safaridescription = nos sites que você permite, recebe texto da página, endereços e layout aproximado, e tudo vai para o seu diário.

browser.options.addasite = adicionar um site

browser.options.addsitesoneat = adicionar sites um a um

browser.options.agreeaddsitesone = concordar e adicionar sites um a um

browser.options.agreegoon = concordar e seguir

browser.options.agreeshareeverysite = concordar e compartilhar todos os sites

browser.options.choosefirst = escolher o primeiro site

browser.options.documenttitle = configurações do solstone

browser.options.keepmysites = manter os meus sites

browser.options.leaveout = deixar de fora

browser.options.leaveoutasite = deixar um site de fora

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] procurando o app solstone neste computador…
    [iphone] procurando o app solstone neste iphone…
    [ipad] procurando o app solstone neste ipad…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = pausar

browser.options.pauseheading = pausar com o app solstone

browser.options.pausehelp = ativado: quando o app solstone neste computador pausa, esta extensão também pausa. desativado: quando você pausa o app solstone, esta extensão continua recebendo os sites que você compartilha, e tudo vai para o seu diário.

browser.options.pauselabel = pausar esta extensão quando o app solstone pausar

browser.options.placeholder = mail.google.com

browser.options.readagain = ler de novo

browser.options.remove = remover

browser.options.shareeverysite = compartilhar todos os sites

browser.options.siterowaria = { $action ->
   *[remove] remover { $host }
    [include] incluir { $host } de novo
}

browser.options.stopleavingout = parar de deixar de fora

browser.options.takesin = o que a extensão solstone recebe

browser.options.version = v{ $version }

browser.options.whatyoushare = o que você compartilha

browser.options.whichsitesdowant = quais sites você quer no seu diário?

browser.options.yoursites = seus sites

browser.page.markerstate = { $phase ->
   *[on] ativado
    [paused] em pausa
}

browser.popup.about = sobre

browser.popup.added = adicionado

browser.popup.addedidle = adicionado. abra ou recarregue uma aba

browser.popup.attentionheading = sites que precisam de atenção

browser.popup.cantadd = esta página não pode ser adicionada

browser.popup.copybutton = { $phase ->
   *[copy] copiar
    [copied] copiado
}

browser.popup.copyfailed = não foi possível copiar. selecione o texto e copie.

browser.popup.included = incluído

browser.popup.leaveoutthis = deixar este site de fora

browser.popup.leftout = de fora

browser.popup.manage = gerenciar ›

browser.popup.notadded = não adicionado

browser.popup.nottakenin = não é recebido agora

browser.popup.pauseall = { $phase ->
   *[running] pausar todos
    [paused] retomar
}

browser.popup.reloadtab = recarregue esta aba para começar

browser.popup.removehost = remover { $arg1 }

browser.popup.removethis = remover este site

browser.popup.settings = configurações ›

browser.popup.sharing = compartilhando

browser.popup.sitecountallon = { $count ->
    [one] { $count } site, ativado
    [many] { $count } de sites, todos ativados
   *[other] { $count } sites, todos ativados
}

browser.popup.sitecountallpaused = { $count ->
    [one] { $count } site, em pausa
    [many] { $count } de sites, todos em pausa
   *[other] { $count } sites, todos em pausa
}

browser.popup.sitecountmixed = { $count ->
    [one] { $count } site, ativados: { $on }
    [many] { $count } de sites, ativados: { $on }
   *[other] { $count } sites, ativados: { $on }
}

browser.popup.sitecountonly = { $count ->
    [one] { $count } site
    [many] { $count } de sites
   *[other] { $count } sites
}

browser.popup.stopleavinghostout = parar de deixar { $value1 } de fora

browser.popup.stopleavingsiteout = parar de deixar este site de fora

browser.popup.thispage = esta página

browser.popup.whattakes = o que é recebido

browser.status.apppausedheadline = { $surface ->
   *[desktop] o app solstone está em pausa
    [mobile] o Safari está em pausa no app solstone
}

browser.status.apppausednote = { $place ->
   *[computer] o app solstone está em pausa neste computador
    [iphone] o app solstone está em pausa neste iphone
    [ipad] o app solstone está em pausa neste ipad
}

browser.status.apppausedreason = { $surface ->
   *[desktop] pausar não retém o que já foi recebido. retome no app solstone.
    [mobile] pausar não retém o que já foi recebido. retome o Safari no app solstone.
}

browser.status.cantreach = não conecta ao app solstone

browser.status.cantreachanswering = { $place ->
   *[computer] o app solstone neste computador não está respondendo. abra-o para seguir.
    [iphone] o app solstone neste iphone não está respondendo agora. esta extensão tenta novamente sozinha.
    [ipad] o app solstone neste ipad não está respondendo agora. esta extensão tenta novamente sozinha.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] a extensão solstone funciona com o app solstone neste computador. se o app solstone ainda não está neste computador, obtenha-o em { $site }.
    [iphone] a extensão solstone funciona com o app solstone neste iphone. se o app solstone ainda não está neste iphone, obtenha-o em { $site }.
    [ipad] a extensão solstone funciona com o app solstone neste ipad. se o app solstone ainda não está neste ipad, obtenha-o em { $site }.
}

browser.status.cantreachreopen = { $place ->
   *[computer] abra o app solstone neste computador. se ele já estiver aberto, veja em fontes nas configurações dele.
    [iphone] o app solstone neste iphone não está respondendo agora. esta extensão tenta novamente sozinha.
    [ipad] o app solstone neste ipad não está respondendo agora. esta extensão tenta novamente sozinha.
}

browser.status.changingsites = alterando os seus sites

browser.status.connecting = conectando ao app solstone

browser.status.finishsetup = concluir a configuração

browser.status.foundsolstoneapp = app solstone encontrado

browser.status.foundsolstoneapps = o app solstone foi encontrado. ele está em pausa agora.

browser.status.getapp = obter o app solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] nenhum dos seus sites está aberto agora.
    [all] nenhum dos sites que você compartilha está aberto agora.
}

browser.status.intakeheld = { $place ->
   *[computer] o app solstone neste computador não está recebendo páginas novas agora.
    [iphone] o app solstone neste iphone não está recebendo páginas novas agora.
    [ipad] o app solstone neste ipad não está recebendo páginas novas agora.
}

browser.status.keptfornow = { $place ->
   *[computer] guardado neste computador por enquanto
    [iphone] guardado neste iphone por enquanto
    [ipad] guardado neste ipad por enquanto
}

browser.status.keptfornowreason = { $place ->
   *[computer] o que você compartilha deste navegador fica guardado neste computador por enquanto. o app solstone tem os detalhes.
    [iphone] o que você compartilha deste navegador fica guardado neste iphone por enquanto. o app solstone tem os detalhes.
    [ipad] o que você compartilha deste navegador fica guardado neste ipad por enquanto. o app solstone tem os detalhes.
}

browser.status.keptwaiting = { $place ->
   *[computer] guardado neste computador, aguardando envio ao seu diário
    [iphone] guardado neste iphone, aguardando envio ao seu diário
    [ipad] guardado neste ipad, aguardando envio ao seu diário
}

browser.status.lastpages = as últimas páginas chegaram ao seu diário

browser.status.lostbrowsers = parte do que você compartilhou dos seus navegadores não pôde ser guardada, então não vai para o seu diário. o app solstone tem os detalhes.

browser.status.lostthis = parte do que você compartilhou deste navegador não pôde ser guardada, então não vai para o seu diário.

browser.status.noroom = não há mais espaço agora

browser.status.nosites = ainda não há sites

browser.status.nothingfrombrowser = nada novo é recebido deste navegador

browser.status.nothingnew = nada novo é recebido

browser.status.nothingrightnow = nada novo é recebido agora

browser.status.nothingwaiting = nada aguardando para ir ao seu diário

browser.status.notpaired = { $place ->
   *[computer] pareie o app solstone neste computador com o seu diário e depois volte.
    [iphone] pareie o app solstone neste iphone com o seu diário, confirme a marca do seu diário e depois volte.
    [ipad] pareie o app solstone neste ipad com o seu diário, confirme a marca do seu diário e depois volte.
}

browser.status.notpairedheadline = o app solstone ainda não está pareado

browser.status.notreaching = não chega ao seu diário

browser.status.nowordyet = ainda não se sabe se está chegando ao seu diário

browser.status.openandadd = abra um site que você quer compartilhar e escolha adicionar este site.

browser.status.pagesoff = as páginas do navegador estão desativadas no app solstone

browser.status.pausedhere = em pausa neste navegador

browser.status.pausedoesnthold = pausar não retém o que já foi recebido.

browser.status.pressure = o que você compartilhou deste navegador está aguardando o app solstone aceitar. páginas novas voltam a ser recebidas quando houver espaço.

browser.status.reaching = chegando ao seu diário

browser.status.readthenchoose = leia o que a extensão solstone recebe e depois escolha o primeiro site.

browser.status.sitesneedattention = { $count ->
    [one] { $count } site precisa de atenção
    [many] { $count } de sites precisam de atenção
   *[other] { $count } sites precisam de atenção
}

browser.status.somecouldnt = algumas páginas não puderam ser guardadas

browser.status.stopleavinghostout = parar de deixar { $value1 } de fora

browser.status.storefull = { $place ->
   *[computer] o espaço neste computador para o que você compartilha dos seus navegadores está cheio. páginas novas voltam a ser recebidas quando houver espaço. o app solstone tem os detalhes.
    [iphone] o espaço neste iphone para páginas do Safari está cheio. abra o app solstone para liberar espaço.
    [ipad] o espaço neste ipad para páginas do Safari está cheio. abra o app solstone para liberar espaço.
}

browser.status.turnpageson = ative de novo as páginas do navegador em fontes, nas configurações do app solstone.

browser.status.unavailable = estado indisponível

browser.status.unavailablereason = a extensão solstone não consegue mostrar o estado agora.

browser.status.untilanswers = nada é recebido até ele responder

browser.status.untilpaired = nada é recebido até estar pareado

browser.status.untilroom = nada novo é recebido até haver espaço

browser.status.untilsaved = nada novo é recebido até isto ser salvo

browser.status.untilupdated = nada novo é recebido até ser atualizado

browser.status.untilyouadd = nada é recebido até você adicionar um site

browser.status.untilyoudo = nada é recebido até você fazer isso

browser.status.updateapp = { $place ->
   *[computer] esta extensão precisa de uma versão mais nova do app solstone neste computador. veja em atualizações nas configurações do app solstone.
    [iphone] atualize o app solstone neste iphone.
    [ipad] atualize o app solstone neste ipad.
}

browser.status.updateappheadline = atualize o app solstone

browser.status.updatechecking = { $place ->
   *[computer] o app solstone neste computador precisa de uma versão mais nova desta extensão. o { $browser } está verificando agora.
    [iphone] o app solstone neste iphone precisa de uma versão mais nova desta extensão. o { $browser } está verificando agora.
    [ipad] o app solstone neste ipad precisa de uma versão mais nova desta extensão. o { $browser } está verificando agora.
}

browser.status.updateextension = atualize a extensão solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] o app solstone neste computador precisa de uma versão mais nova desta extensão. no Firefox, abra "Extensões e temas" e escolha "Verificar se há atualizações" no menu de engrenagem.
    [iphone] o app solstone neste iphone precisa de uma versão mais nova desta extensão. no Firefox, abra "Extensões e temas" e escolha "Verificar se há atualizações" no menu de engrenagem.
    [ipad] o app solstone neste ipad precisa de uma versão mais nova desta extensão. no Firefox, abra "Extensões e temas" e escolha "Verificar se há atualizações" no menu de engrenagem.
}

browser.status.updatepending = { $place ->
   *[computer] o app solstone neste computador precisa de uma versão mais nova desta extensão. o { $browser } ainda não encontrou; verifica de novo sozinho.
    [iphone] o app solstone neste iphone precisa de uma versão mais nova desta extensão. o { $browser } ainda não encontrou; verifica de novo sozinho.
    [ipad] o app solstone neste ipad precisa de uma versão mais nova desta extensão. o { $browser } ainda não encontrou; verifica de novo sozinho.
}

browser.status.updateready = a atualização está pronta.

browser.status.updatesafarimanual = { $place ->
   *[computer] o app solstone neste computador precisa de uma versão mais nova desta extensão. no Safari ela vem com o app solstone, então atualize o app solstone.
    [iphone] o app solstone neste iphone precisa de uma versão mais nova desta extensão. no Safari ela vem com o app solstone, então atualize o app solstone.
    [ipad] o app solstone neste ipad precisa de uma versão mais nova desta extensão. no Safari ela vem com o app solstone, então atualize o app solstone.
}

browser.status.waitedweek = { $place ->
   *[computer] algumas páginas dos seus navegadores esperam há mais de uma semana para ir ao seu diário. elas ainda estão guardadas neste computador. o app solstone tem os detalhes.
    [iphone] algumas páginas do Safari esperam há mais de uma semana para ir ao seu diário. elas ainda estão guardadas neste iphone. abra o app solstone para vê-las.
    [ipad] algumas páginas do Safari esperam há mais de uma semana para ir ao seu diário. elas ainda estão guardadas neste ipad. abra o app solstone para vê-las.
}

browser.status.waitedweekheadline = algumas páginas esperam há mais de uma semana

browser.copy.declineddesktop = { $browser ->
    [firefox] permissão recusada. só os sites que o Firefox já permite estão ativados. para adicionar um site, abra-o, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site.
    [edge] permissão recusada. só os sites que o Edge já permite estão ativados. para adicionar um site, abra-o, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site.
    [chrome] permissão recusada. só os sites que o Chrome já permite estão ativados. para adicionar um site, abra-o, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site.
    [safari] permissão recusada. só os sites que o Safari já permite estão ativados. para adicionar um site, abra-o, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site.
   *[other] permissão recusada. só os sites que o seu navegador já permite estão ativados. para adicionar um site, abra-o, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site.
    }

browser.copy.declinedipad = permissão recusada. só os sites que o Safari já permite estão ativados. para adicionar um site, abra-o, abra o solstone pelo botão de extensões na barra de endereços do Safari e escolha adicionar este site.

browser.copy.declinediphone = permissão recusada. só os sites que o Safari já permite estão ativados. para adicionar um site, abra-o, abra o solstone pelo menu da página do Safari e escolha adicionar este site.

browser.copy.everysiteexcluded = { $count ->
    [one] todos os sites · { $count } de fora
    [many] todos os sites · { $count } de fora
   *[other] todos os sites · { $count } de fora
    }

browser.copy.step3desktop = { $browser ->
    [firefox] abra um site que você quer compartilhar, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site. o Firefox vai pedir que você permita.
    [edge] abra um site que você quer compartilhar, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site. o Edge vai pedir que você permita.
    [chrome] abra um site que você quer compartilhar, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site. o Chrome vai pedir que você permita.
    [safari] abra um site que você quer compartilhar, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site. o Safari vai pedir que você permita.
   *[other] abra um site que você quer compartilhar, abra o solstone pela barra de ferramentas ou pelo menu de extensões do seu navegador e escolha adicionar este site. o seu navegador vai pedir que você permita.
    }

browser.copy.step3ipad = abra um site que você quer compartilhar, abra o solstone pelo botão de extensões na barra de endereços do Safari e escolha adicionar este site. o Safari vai pedir que você permita.

browser.copy.step3iphone = abra um site que você quer compartilhar, abra o solstone pelo menu da página do Safari e escolha adicionar este site. o Safari vai pedir que você permita.

browser.status.fencednotgranted = { $surface ->
   *[default] nenhum dos sites da sua lista tem permissão própria neste navegador ainda. permita-os nas configurações do navegador ou abra um novo site que você quer compartilhar e escolha adicionar este site.
    [safari-mobile] nenhum dos sites da sua lista tem permissão própria neste navegador ainda. permita-os em Ajustes, em Apps, Safari, Extensões, solstone, ou abra um novo site que você quer compartilhar e escolha adicionar este site.
}

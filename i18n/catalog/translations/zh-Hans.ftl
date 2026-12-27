browser.about.block = solstone 扩展 { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
        *[other] { $count } 天前
    }

browser.about.extensionversion = solstone 扩展 { $value1 }

browser.about.hoursago = { $count ->
        *[other] { $count } 小时前
    }

browser.about.journalunknown = journal 版本未知

browser.about.justnow = 刚刚

browser.about.lastseen = { $space }· 上次连上 { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
        *[other] { $count } 分钟前
    }

browser.brand.name = solstone

browser.chrome.addthissite = 添加此网站

browser.chrome.dismiss = 关闭

browser.chrome.inyourbrowser = 在你的浏览器中

browser.chrome.itgoesto = 去向

browser.copy.accessdeniedhelp = { $surface ->
       *[safari-desktop] 要纳入一个网站，在 Safari 为 solstone 提供的网站设置里把它设为“允许”。
        [safari-mobile] 要纳入一个网站，在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中把它设为“允许”。
    }

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
       *[safari-desktop] 在 Safari 的网站设置中设为“拒绝”的网站会保持关闭。
        [safari-mobile] 在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中设为“拒绝”的网站会保持关闭。
    }

browser.copy.addblockedbelow = Safari 允许 { $under } 时，不会再询问 { $arg1 }。要添加 { $arg3 }，在 Safari 的网站设置中把它设为“允许”。

browser.copy.adddenied = 权限被拒绝。没有添加任何内容。

browser.copy.added = { $scope ->
       *[exact] 已添加 { $host }。
        [whole] 已添加全部 { $host } 网站和页面。
    }

browser.copy.addedjoined = { $scope ->
       *[exact] 已添加 { $host }。
        [whole] 已添加全部 { $host } 网站和页面。
    }

browser.copy.addhelp = 添加 bank.com 会分享每一个 bank.com 网站和页面，例如 www.bank.com 和 login.bank.com。若只分享一部分，添加那个地址，例如 mail.google.com。

browser.copy.addhelpjoined = { $browser ->
        [firefox] 你在 Firefox 自己的设置里允许的网站，这里也会开启。
        [edge] 你在 Edge 自己的设置里允许的网站，这里也会开启。
        [chrome] 你在 Chrome 自己的设置里允许的网站，这里也会开启。
        [safari] 你在 Safari 自己的设置里允许的网站，这里也会开启。
       *[other] 你在浏览器设置里允许的网站，这里也会开启。
    }

browser.copy.addhelpsuffix = { $browser ->
        [firefox] 你在 Firefox 自己的设置里允许的网站，也会添加到这里。
        [edge] 你在 Edge 自己的设置里允许的网站，也会添加到这里。
        [chrome] 你在 Chrome 自己的设置里允许的网站，也会添加到这里。
        [safari] 你在 Safari 自己的设置里允许的网站，也会添加到这里。
       *[other] 你在浏览器设置里允许的网站，也会添加到这里。
    }

browser.copy.addnotnow = 现在无法添加网站。原因见上方状态。

browser.copy.allowin = { $browser ->
        [firefox] 在 Firefox 中允许
        [edge] 在 Edge 中允许
        [chrome] 在 Chrome 中允许
        [safari] 在 Safari 中允许
       *[other] 在你的浏览器中允许
    }

browser.copy.allowsallofbutthe = { $value1 } 允许了 { $value2 } 的全部，但 solstone 扩展只收下你添加的那一部分。分享全部可能包括邮件和聊天网站上的消息，以及你已输入但尚未发送的文字，并且全部进入你的 journal。

browser.copy.allowseverywebsitesoevery = { $value1 } 允许了每一个网站，因此每一个网站都已开启，你排除的除外。

browser.copy.allowsmoreofsomesites = { $value1 } 对你添加的某些网站允许了更大范围，例如 { $value2 }，但 solstone 扩展只收下你添加的那些部分。分享它们的全部可能包括邮件和聊天网站上的消息，以及你已输入但尚未发送的文字，并且全部进入你的 journal。

browser.copy.allowsmorethanyoursites = { $value1 } 允许的范围超出了你的网站。{ $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } 允许 solstone 扩展在每一个网站上运行，但只会收下你添加的网站。分享每一个网站会包括邮件和聊天网站上的消息，以及你已输入但尚未发送的文字，并且全部进入你的 journal。

browser.copy.allowsthesolstoneextensionon2 = { $value1 } 允许 solstone 扩展在你没有添加的网站上运行，例如 { $value2 }，但只会收下你添加的网站。分享它们可能包括邮件和聊天网站上的消息，以及你已输入但尚未发送的文字，并且全部进入你的 journal。

browser.copy.allsitesandpagesare = 全部 { $value1 } 网站和页面不再被排除。

browser.copy.alreadyallowseverywebsiteso = { $value1 } 已经允许每一个网站，因此同意就会分享所有网站。若要改为逐个选择网站，先在 { $value2 } 里更改。

browser.copy.appleftoutaway = solstone 应用也会排除它。

browser.copy.appleftoutsiteson = 不会进入你的 journal，屏幕画面和活动也不包含这个浏览器窗口。

browser.copy.appleftoutunreadable = solstone 扩展会排除它。solstone 应用目前无法读取 { $value1 } 的页面地址，因此在能够读取之前，应用从你的屏幕收下的内容不会包括 { $value1 }。

browser.copy.apponlyleftout = 在 solstone 应用中已排除

browser.copy.browsername = { $brand ->
        [firefox] Firefox
        [edge] Edge
        [chrome] Chrome
        [safari] Safari
       *[other] 你的浏览器
    }

browser.copy.checkagain = 再次检查

browser.copy.checking = { $browser ->
        [firefox] 正在检查 Firefox…
        [edge] 正在检查 Edge…
        [chrome] 正在检查 Chrome…
        [safari] 正在检查 Safari…
       *[other] 正在检查你的浏览器…
    }

browser.copy.couldntcheck = { $browser ->
        [firefox] 无法检查 Firefox 允许了什么。重试。
        [edge] 无法检查 Edge 允许了什么。重试。
        [chrome] 无法检查 Chrome 允许了什么。重试。
        [safari] 无法检查 Safari 允许了什么。重试。
       *[other] 无法检查你的浏览器允许了什么。重试。
    }

browser.copy.couldntstart = 无法在你的网站上开始

browser.copy.deniednote = { $surface ->
       *[safari-desktop] 要纳入它，在 Safari 的网站设置中把它设为“允许”。
        [safari-mobile] 要纳入它，在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中把它设为“允许”。
    }

browser.copy.deniedtitle = { $browser ->
        [firefox] Firefox 不允许此扩展收下这些网站：
        [edge] Edge 不允许此扩展收下这些网站：
        [chrome] Chrome 不允许此扩展收下这些网站：
        [safari] Safari 正在拒绝这些网站，因此不会收下：
       *[other] 你的浏览器不允许此扩展收下这些网站：
    }

browser.copy.denyingsite = { $browser ->
        [firefox] Firefox 正在拒绝此网站
        [edge] Edge 正在拒绝此网站
        [chrome] Chrome 正在拒绝此网站
        [safari] Safari 正在拒绝此网站
       *[other] 你的浏览器正在拒绝此网站
    }

browser.copy.desktopactivityon = solstone 扩展没有在收下此网站。此浏览器的活动仍会进入你的 journal。

browser.copy.desktopscreenon = solstone 扩展没有在收下此网站。你的屏幕仍会进入你的 journal。

browser.copy.disclosure = { $place ->
       *[computer] 去向：内容从此浏览器只会交给这台电脑上的 solstone 应用。再通过 solstone 应用已经在用的连接进入你的 journal。
        [iphone] 去向：内容从此浏览器只会交给这台 iphone 上的 solstone 应用。再通过 solstone 应用已经在用的连接进入你的 journal。solstone 应用关闭时，solstone 扩展仍会继续收下你允许的网站。收下的内容会留在这台 iphone 上，等你下次打开 solstone 应用时进入你的 journal。
        [ipad] 去向：内容从此浏览器只会交给这台 ipad 上的 solstone 应用。再通过 solstone 应用已经在用的连接进入你的 journal。solstone 应用关闭时，solstone 扩展仍会继续收下你允许的网站。收下的内容会留在这台 ipad 上，等你下次打开 solstone 应用时进入你的 journal。
    }

browser.copy.disclosurepause = { $surface ->
       *[desktop] 你可以随时在 solstone 扩展里暂停。暂停 solstone 应用也会让此扩展暂停，除非你在设置里关掉这一项。暂停不会拦下已经收下的内容。如果你移除一个网站，就不会再有新内容从它而来；已经在你的 journal 里的内容会留在那里。
        [mobile] 你可以随时在 solstone 扩展里暂停。暂停不会拦下已经收下的内容。如果你移除一个网站，就不会再有新内容从它而来；已经在你的 journal 里的内容会留在那里。
    }

browser.copy.disclosureprivate = { $surface ->
       *[desktop] solstone 扩展不会从隐私窗口收下任何内容，即使你的浏览器允许它在那里运行。这只涵盖此扩展。
        [mobile] solstone 扩展不会从无痕浏览收下任何内容，即使 Safari 允许它在那里运行。这只涵盖此扩展。
    }

browser.copy.disclosurerest = 你在浏览器中允许的网站，就是 solstone 扩展收下的网站，其中可以包括每一个网站。在这些网站上，只要标签页开着，它就收下页面的文字和大致布局，并且全部进入你的 journal：
    - 你能看到的文字、滚动才能看到的文字、后台标签页中的文字、页面提供给屏幕阅读器和工具提示的一些标签，以及页面里有但没有显示给你的文字
    - 每个页面的地址（去掉 ? 或 # 之后的部分）、标题、你访问页面的时间，以及链接指向的网站
    - 标签页是否在前台、所在窗口是否获得焦点、是否正在播放音频或视频、页面语言、是哪个浏览器，以及标签页打开了多久
    - 在邮件或聊天网站上，你的消息
    - 一些你已经输入但还没有发送的文字，以及网站显示的任何内容，哪怕是你认为要保密的，例如邮件里的一串代码{ $blank }绝不收下像素。绝不收下原始 HTML。你排除的网站不会被收下，但这些页面中显示的其他网站仍会被收下。{ $blank }不做数据统计分析（analytics）。没有遥测。不会主动向服务方回传数据。也不统计人数。

browser.copy.extensionleftout = solstone 扩展会排除它。

browser.copy.failadd = 无法添加该网站。重试。

browser.copy.failedbody = { $browser ->
        [firefox] 在 Firefox 中开启每一个网站时出了问题。
        [edge] 在 Edge 中开启每一个网站时出了问题。
        [chrome] 在 Chrome 中开启每一个网站时出了问题。
        [safari] 在 Safari 中开启每一个网站时出了问题。
       *[other] 在你的浏览器中开启每一个网站时出了问题。
    }

browser.copy.failgeneric = 出了问题。重试。

browser.copy.failleftout = 此网站已排除。先不要再排除它。

browser.copy.failpage = 此网站的一个页面未能保留

browser.copy.failpageretry = 此网站的一个页面未能保留。页面变化时，扩展会重试。

browser.copy.failrestartsite = 无法在此网站上开始。移除它，然后重新添加。

browser.copy.failsave = 无法保存这项。重试。

browser.copy.failsetupfirst = 先完成设置。

browser.copy.failsite = 此网站上出了问题

browser.copy.failsitefull = 目前没有空间保留此网站的更多内容

browser.copy.fielderror = 输入网站地址，例如 mail.google.com。

browser.copy.hostalready = { $host } 已在你的列表中。

browser.copy.hostremoved = 已移除 { $host }。不会再有新内容从它而来；已经在你的 journal 里的内容会留在那里。

browser.copy.isleftoutstopleaving = { $value1 } 已排除。先不要再排除它。

browser.copy.isnolongerleftout = { $value1 } 不再被排除。

browser.copy.isntallowingeverywebsite = { $value1 } 没有允许每一个网站

browser.copy.leaveouthelp = 排除 bank.com 会排除所有 bank.com 网站和页面，例如 www.bank.com 和 login.bank.com，即使它们嵌在另一个页面里。它的页面里显示的其他网站仍会分享，除非你也排除那些网站。

browser.copy.leaveoutneedsaccess = 要排除网站，在 solstone 应用的设置中允许“辅助功能”。

browser.copy.leaveoutnote = { $scope ->
       *[exact] 排除它会涵盖 { $host }。它的页面里显示的其他网站仍会分享。
        [whole] 排除它会涵盖全部 { $host } 网站和页面。里面显示的其他网站仍会分享。
    }

browser.copy.leftoutannouncement = { $scope ->
       *[exact] 已排除 { $host }。它的页面里显示的其他网站仍会分享。
        [whole] 已排除全部 { $host } 网站和页面。里面显示的其他网站仍会分享。
    }

browser.copy.leftoutsummary = { $count ->
        *[other] 已排除 { $count } 个网站
    }

browser.copy.linuxcantreach = { $place ->
       *[computer] 启动这台电脑上的 solstone 应用。如果它已在运行，{ $doctor } 会说明哪里有问题。
        [iphone] 启动这台 iphone 上的 solstone 应用。如果它已在运行，{ $doctor } 会说明哪里有问题。
        [ipad] 启动这台 ipad 上的 solstone 应用。如果它已在运行，{ $doctor } 会说明哪里有问题。
    }

browser.copy.linuxintakeoff = 用 { $cmd } 重新开启它们。

browser.copy.linuxstep1intake = 用 { $cmd } 开启它们。

browser.copy.linuxupdate = { $place ->
       *[computer] 此扩展需要这台电脑上更新版本的 solstone 应用。运行 { $cmd } 获取。
        [iphone] 此扩展需要这台 iphone 上更新版本的 solstone 应用。运行 { $cmd } 获取。
        [ipad] 此扩展需要这台 ipad 上更新版本的 solstone 应用。运行 { $cmd } 获取。
    }

browser.copy.nowallowseverywebsiteevery = { $value1 } 现在允许每一个网站。每一个网站都已开启，你排除的除外。

browser.copy.onlythesitesalreadyallows = 只有 { $value1 } 已经允许的网站是开启的。

browser.copy.permissionschanged = { $browser ->
        [firefox] 保存时，Firefox 的权限变了。重试。
        [edge] 保存时，Edge 的权限变了。重试。
        [chrome] 保存时，Chrome 的权限变了。重试。
        [safari] 保存时，Safari 的权限变了。重试。
       *[other] 保存时，你的浏览器的权限变了。重试。
    }

browser.copy.privatenote = { $surface ->
       *[desktop] 此扩展不会从隐私浏览收下任何内容。
        [mobile] 此扩展不会从隐私浏览收下任何内容。
    }

browser.copy.privatestate = { $surface ->
       *[desktop] 隐私窗口
        [mobile] 隐私浏览
    }

browser.copy.restricted = { $browser ->
        [firefox] Firefox 不允许扩展在此页面上运行
        [edge] Edge 不允许扩展在此页面上运行
        [chrome] Chrome 不允许扩展在此页面上运行
        [safari] Safari 不允许扩展在此页面上运行
       *[other] 你的浏览器不允许扩展在此页面上运行
    }

browser.copy.returnnote = 你回到此页面时，它会再次检查。

browser.copy.sharegoesin = { $arg1 }你在那里分享的内容，现在会进入你的 journal。

browser.copy.sharegoesinnow = { $arg1 }你在那里分享的内容，现在会进入你的 journal。

browser.copy.sharingallcount = { $count ->
        *[other] 已排除 { $count } 个网站
    }

browser.copy.sharingevery = 所有网站

browser.copy.sheettitle = { $scope ->
       *[exact] 添加 { $host }？
        [whole] 添加全部 { $host } 网站和页面？
    }

browser.copy.sownsettingsdont = { $value1 } 自己的设置不会显示你排除的网站。它们在 solstone 自己的列表里。

browser.copy.step1cantreach = { $place ->
       *[computer] solstone 扩展与这台电脑上的 solstone 应用配合工作，没有它就不会收下任何内容。如果这台电脑上还没有 solstone 应用，到 { $site } 获取。solstone 应用一应答，此页面会自动进入下一步。
        [iphone] solstone 扩展与这台 iphone 上的 solstone 应用配合工作，没有它就不会收下任何内容。如果这台 iphone 上还没有 solstone 应用，到 { $site } 获取。solstone 应用一应答，此页面会自动进入下一步。
        [ipad] solstone 扩展与这台 ipad 上的 solstone 应用配合工作，没有它就不会收下任何内容。如果这台 ipad 上还没有 solstone 应用，到 { $site } 获取。solstone 应用一应答，此页面会自动进入下一步。
    }

browser.copy.step1intakeoff = 在 solstone 应用的设置里，到来源下面开启它们。此页面会自动进入下一步。

browser.copy.step1notpaired = { $place ->
       *[computer] 把这台电脑上的 solstone 应用与你的 journal 配对。配对完成后，此页面会自动进入下一步。
        [iphone] 把这台 iphone 上的 solstone 应用与你的 journal 配对，并确认你的 journal 的标记。你完成后，此页面会自动进入下一步。
        [ipad] 把这台 ipad 上的 solstone 应用与你的 journal 配对，并确认你的 journal 的标记。你完成后，此页面会自动进入下一步。
    }

browser.copy.step1openapp = { $place ->
       *[computer] solstone 扩展与这台电脑上的 solstone 应用配合工作，没有它就不会收下任何内容。打开 solstone 应用以继续。它一应答，此页面会自动进入下一步。
        [iphone] solstone 扩展与这台 iphone 上的 solstone 应用配合工作，没有它就不会收下任何内容。solstone 应用目前没有应答。此扩展会自行重试，它一应答，此页面会自动进入下一步。
        [ipad] solstone 扩展与这台 ipad 上的 solstone 应用配合工作，没有它就不会收下任何内容。solstone 应用目前没有应答。此扩展会自行重试，它一应答，此页面会自动进入下一步。
    }

browser.copy.step2pending = 完成上一步后，就可以在这里选择是否同意。

browser.copy.stepextensionsleft = 在左侧的“扩展”下，选择 solstone。

browser.copy.stepforother = 将“对于其他网站”设为“允许”。

browser.copy.stepotherwebsites = 将“对于其他网站”设为“允许”。

browser.copy.stepsafariwebsites = 在 Safari 浏览器中，选取“Safari 浏览器”>“设置”，然后点按“网站”。

browser.copy.stepsettingsapps = 打开“设置”，依次选择“App”>“Safari 浏览器”>“扩展”> solstone。

browser.copy.stillallowseverywebsite = { $value1 } 仍然允许每一个网站。

browser.copy.stillisntallowingevery = { $value1 } 仍然没有允许每一个网站。

browser.copy.thesolstoneextensionleavesit = solstone 扩展会排除它。solstone 应用不会查看你屏幕上的 { $value1 } 窗口。

browser.copy.truncation = 你在此网站分享的部分内容过长，未能保留

browser.copy.tryagain = 重试

browser.copy.unknownnote = { $surface ->
       *[safari-desktop] 如果它在 Safari 的网站设置中被设为“拒绝”，就不会被收下。
        [safari-mobile] 如果它在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中被设为“拒绝”，就不会被收下。
    }

browser.copy.unknownstate = 此扩展目前无法访问此页面

browser.copy.warm1 = 欢迎使用 solstone。

browser.copy.warm2 = solstone 应用收下你分享给它的内容，全部进入你的 journal。

browser.copy.warm3 = 你的 journal 始终是私密的，而且只属于你。

browser.extension.addingsitecoversevery = 添加一个网站会涵盖它下面的每一个网站和页面。

browser.extension.clearedextensionsstorage = 你清除了此扩展的存储，所以它已暂停，你排除过的网站也不再排除。继续之后，Safari 允许的每一个网站都会进入你的 journal。

browser.extension.clearedextensionsstorage2 = 你清除了此扩展的存储，所以它已暂停。继续之后，Safari 允许的每一个网站都会进入你的 journal，但你在 solstone 应用里排除的除外。

browser.extension.enterwebsiteaddresslike = 输入网站地址，例如 bank.com。

browser.extension.everysiteoffexcept = 每一个网站都已关闭，你逐个添加的网站除外。

browser.extension.everysiteoffincluding = 每一个网站都已关闭，包括你逐个添加的网站。添加一个网站，即可再次分享它。

browser.extension.everywebsiteincludingones = 每一个网站，包括你之后访问的，只要你的浏览器允许。你可以排除网站。

browser.extension.extensiontakesnothingfrom = 此扩展不会从隐私窗口收下任何内容。

browser.extension.extensiontakesonlysites = 此扩展只收下你添加的网站，并且全部进入你的 journal。

browser.extension.onlysitesallowopen = 只有你允许的网站。打开一个网站，从你的浏览器的工具栏或扩展程序菜单打开 solstone，然后选择“添加此网站”。

browser.extension.onlysitessafarialready = 只有 Safari 已经允许的网站是开启的。要分享每一个网站：

browser.extension.safaristillisnt = Safari 仍然没有允许每一个网站。将“所有网站”（或“其他网站”）设为“允许”。

browser.extension.safaristillisnt2 = Safari 仍然没有允许每一个网站。将“对于其他网站”设为“允许”。

browser.extension.setallwebsitesother = 将“所有网站”（或“其他网站”）设为“允许”。

browser.extension.shareall = 分享全部

browser.extension.sharethemtoo = 也分享它们

browser.extension.sharingeverysiteincludes = 分享每一个网站会包括邮件和聊天网站上的消息，以及你已输入但尚未发送的文字，并且全部进入你的 journal。

browser.extension.sitesetdenythere = 在那里设为“拒绝”的网站会保持关闭。

browser.extension.solstoneextensionleavesout = solstone 扩展会排除它。在获得“辅助功能”之前，solstone 应用无法排除网站。

browser.extension.stopsharingeverysite = 停止分享每一个网站

browser.extension.stopsharingeverysite2 = 要停止分享每一个网站，在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中，将“所有网站”（或“其他网站”）设为“询问”。

browser.extension.stopsharingeverysite3 = 要停止分享每一个网站，在 Safari 的网站设置中将“对于其他网站”设为“询问”。

browser.failure.raw = 出了问题：{ $raw }

browser.labels.onnow = 当前已开启

browser.labels.opensettings = 打开设置

browser.labels.updatenow = 立即更新

browser.manifest.description = 在你允许的网站上，solstone 扩展会收下页面文字、地址和大致布局，并且全部进入你的 journal。

browser.manifest.safaridescription = 在你允许的网站上，它会收下页面文字、地址和大致布局，并且全部进入你的 journal。

browser.options.addasite = 添加网站

browser.options.addsitesoneat = 逐个添加网站

browser.options.agreeaddsitesone = 同意并逐个添加网站

browser.options.agreegoon = 同意并继续

browser.options.agreeshareeverysite = 同意并分享每一个网站

browser.options.choosefirst = 选择你的第一个网站

browser.options.documenttitle = solstone 设置

browser.options.keepmysites = 保留我的网站

browser.options.leaveout = 排除

browser.options.leaveoutasite = 排除网站

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
       *[computer] 正在寻找这台电脑上的 solstone 应用…
        [iphone] 正在寻找这台 iphone 上的 solstone 应用…
        [ipad] 正在寻找这台 ipad 上的 solstone 应用…
    }

browser.options.mobileplaceholder = eff.org

browser.options.pause = 暂停

browser.options.pauseheading = 随 solstone 应用一起暂停

browser.options.pausehelp = 开：这台电脑上的 solstone 应用暂停时，此扩展也一起暂停。关：你暂停 solstone 应用时，此扩展会继续收下你分享的网站，并且全部进入你的 journal。

browser.options.pauselabel = solstone 应用暂停时暂停此扩展

browser.options.placeholder = mail.google.com

browser.options.readagain = 再读一次

browser.options.remove = 移除

browser.options.shareeverysite = 分享每个网站

browser.options.siterowaria = { $action ->
       *[remove] 移除 { $host }
        [include] 重新纳入 { $host }
    }

browser.options.stopleavingout = 停止排除

browser.options.takesin = solstone 扩展收下的内容

browser.options.version = v{ $version }

browser.options.whatyoushare = 你分享的内容

browser.options.whichsitesdowant = 你想把哪些网站放进你的 journal？

browser.options.yoursites = 你的网站

browser.page.markerstate = { $phase ->
       *[on] 已开启
        [paused] 已暂停
    }

browser.popup.about = 关于

browser.popup.added = 已添加

browser.popup.addedidle = 已添加。打开或重新加载一个标签页

browser.popup.attentionheading = 需要处理的网站

browser.popup.cantadd = 此页面无法添加

browser.popup.copybutton = { $phase ->
       *[copy] 复制
        [copied] 已复制
    }

browser.popup.copyfailed = 无法复制。选中文本再复制。

browser.popup.included = 已包含

browser.popup.leaveoutthis = 排除此网站

browser.popup.leftout = 已排除

browser.popup.manage = 管理 ›

browser.popup.notadded = 未添加

browser.popup.nottakenin = 目前未收下

browser.popup.pauseall = { $phase ->
       *[running] 全部暂停
        [paused] 继续
    }

browser.popup.reloadtab = 重新加载此标签页以开始

browser.popup.removehost = 移除 { $arg1 }

browser.popup.removethis = 移除此网站

browser.popup.settings = 设置 ›

browser.popup.sharing = 分享

browser.popup.sitecountallon = { $count ->
        *[other] { $count } 个网站，全部开启
    }

browser.popup.sitecountallpaused = { $count ->
        *[other] { $count } 个网站，全部已暂停
    }

browser.popup.sitecountmixed = { $count ->
        *[other] { $count } 个网站，{ $on } 个开启
    }

browser.popup.sitecountonly = { $count ->
        *[other] { $count } 个网站
    }

browser.popup.stopleavinghostout = 不要再排除 { $value1 }

browser.popup.stopleavingsiteout = 不要再排除此网站

browser.popup.thispage = 此页面

browser.popup.whattakes = 它收下的内容

browser.status.apppausedheadline = { $surface ->
       *[desktop] solstone 应用已暂停
        [mobile] Safari 已在 solstone 应用中暂停
    }

browser.status.apppausednote = { $place ->
       *[computer] 这台电脑上的 solstone 应用已暂停
        [iphone] 这台 iphone 上的 solstone 应用已暂停
        [ipad] 这台 ipad 上的 solstone 应用已暂停
    }

browser.status.apppausedreason = { $surface ->
       *[desktop] 暂停不会拦下已经收下的内容。从 solstone 应用继续。
        [mobile] 暂停不会拦下已经收下的内容。在 solstone 应用中继续 Safari。
    }

browser.status.cantreach = 无法连接到 solstone 应用

browser.status.cantreachanswering = { $place ->
       *[computer] 这台电脑上的 solstone 应用没有应答。打开它以继续。
        [iphone] 这台 iphone 上的 solstone 应用目前没有应答。此扩展会自行重试。
        [ipad] 这台 ipad 上的 solstone 应用目前没有应答。此扩展会自行重试。
    }

browser.status.cantreachgetapp = { $place ->
       *[computer] solstone 扩展与这台电脑上的 solstone 应用配合工作。如果这台电脑上还没有 solstone 应用，到 { $site } 获取。
        [iphone] solstone 扩展与这台 iphone 上的 solstone 应用配合工作。如果这台 iphone 上还没有 solstone 应用，到 { $site } 获取。
        [ipad] solstone 扩展与这台 ipad 上的 solstone 应用配合工作。如果这台 ipad 上还没有 solstone 应用，到 { $site } 获取。
    }

browser.status.cantreachreopen = { $place ->
       *[computer] 打开这台电脑上的 solstone 应用。如果已经打开，到它的设置里，在来源下面查看。
        [iphone] 这台 iphone 上的 solstone 应用目前没有应答。此扩展会自行重试。
        [ipad] 这台 ipad 上的 solstone 应用目前没有应答。此扩展会自行重试。
    }

browser.status.changingsites = 正在更改你的网站

browser.status.connecting = 正在连接 solstone 应用

browser.status.finishsetup = 完成设置

browser.status.foundsolstoneapp = 已找到 solstone 应用

browser.status.foundsolstoneapps = 已找到 solstone 应用。它目前已暂停。

browser.status.getapp = 获取 solstone 应用

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
       *[selected] 你的网站目前都没有打开。
        [all] 你分享的网站目前都没有打开。
    }

browser.status.intakeheld = { $place ->
       *[computer] 这台电脑上的 solstone 应用目前没有在收下新页面。
        [iphone] 这台 iphone 上的 solstone 应用目前没有在收下新页面。
        [ipad] 这台 ipad 上的 solstone 应用目前没有在收下新页面。
    }

browser.status.keptfornow = { $place ->
       *[computer] 暂时留在这台电脑上
        [iphone] 暂时留在这台 iphone 上
        [ipad] 暂时留在这台 ipad 上
    }

browser.status.keptfornowreason = { $place ->
       *[computer] 你从此浏览器分享的内容暂时留在这台电脑上。详细信息在 solstone 应用里。
        [iphone] 你从此浏览器分享的内容暂时留在这台 iphone 上。详细信息在 solstone 应用里。
        [ipad] 你从此浏览器分享的内容暂时留在这台 ipad 上。详细信息在 solstone 应用里。
    }

browser.status.keptwaiting = { $place ->
       *[computer] 留在这台电脑上，等待进入你的 journal
        [iphone] 留在这台 iphone 上，等待进入你的 journal
        [ipad] 留在这台 ipad 上，等待进入你的 journal
    }

browser.status.lastpages = 最近的页面已进入你的 journal

browser.status.lostbrowsers = 你从浏览器分享的部分内容未能保留，因此不会进入你的 journal。详细信息在 solstone 应用里。

browser.status.lostthis = 你从此浏览器分享的部分内容未能保留，因此不会进入你的 journal。

browser.status.noroom = 目前没有更多空间

browser.status.nosites = 还没有网站

browser.status.nothingfrombrowser = 不会从此浏览器收下新内容

browser.status.nothingnew = 不会收下新内容

browser.status.nothingrightnow = 目前不会收下新内容

browser.status.nothingwaiting = 没有内容在等待进入你的 journal

browser.status.notpaired = { $place ->
       *[computer] 把这台电脑上的 solstone 应用与你的 journal 配对，然后回来。
        [iphone] 把这台 iphone 上的 solstone 应用与你的 journal 配对，并确认你的 journal 的标记，然后回来。
        [ipad] 把这台 ipad 上的 solstone 应用与你的 journal 配对，并确认你的 journal 的标记，然后回来。
    }

browser.status.notpairedheadline = solstone 应用尚未配对

browser.status.notreaching = 内容未能送达你的 journal

browser.status.nowordyet = 尚未确认内容能否送达你的 journal

browser.status.openandadd = 打开一个你想分享的网站，然后选择“添加此网站”。

browser.status.pagesoff = solstone 应用中的浏览器页面已关闭

browser.status.pausedhere = 已在此浏览器中暂停

browser.status.pausedoesnthold = 暂停不会拦下已经收下的内容。

browser.status.pressure = 你从此浏览器分享的内容正在等待 solstone 应用接受。一旦有空间，就会再次收下新页面。

browser.status.reaching = 内容可以送达你的 journal

browser.status.readthenchoose = 先阅读 solstone 扩展收下的内容，然后选择你的第一个网站。

browser.status.sitesneedattention = { $count ->
        *[other] { $count } 个网站需要处理
    }

browser.status.somecouldnt = 有些页面未能保留

browser.status.stopleavinghostout = 不要再排除 { $value1 }

browser.status.storefull = { $place ->
       *[computer] 这台电脑上存放你从浏览器分享的内容的空间已满。一旦有空间，就会再次收下新页面。详细信息在 solstone 应用里。
        [iphone] 这台 iphone 上存放 Safari 页面的空间已满。打开 solstone 应用以腾出空间。
        [ipad] 这台 ipad 上存放 Safari 页面的空间已满。打开 solstone 应用以腾出空间。
    }

browser.status.turnpageson = 在 solstone 应用的设置里，到来源下面重新开启浏览器页面。

browser.status.unavailable = 没有数据

browser.status.unavailablereason = solstone 扩展目前无法显示状态。

browser.status.untilanswers = 在它应答之前，不会收下任何内容

browser.status.untilpaired = 在配对完成之前，不会收下任何内容

browser.status.untilroom = 在有空间之前，不会收下新内容

browser.status.untilsaved = 在此项保存之前，不会收下新内容

browser.status.untilupdated = 在更新之前，不会收下新内容

browser.status.untilyouadd = 在你添加网站之前，不会收下任何内容

browser.status.untilyoudo = 在你完成之前，不会收下任何内容

browser.status.updateapp = { $place ->
       *[computer] 此扩展需要这台电脑上更新版本的 solstone 应用。到 solstone 应用的设置里，在更新下面查看。
        [iphone] 更新这台 iphone 上的 solstone 应用。
        [ipad] 更新这台 ipad 上的 solstone 应用。
    }

browser.status.updateappheadline = 更新 solstone 应用

browser.status.updatechecking = { $place ->
       *[computer] 这台电脑上的 solstone 应用需要此扩展的更新版本。{ $browser } 正在检查。
        [iphone] 这台 iphone 上的 solstone 应用需要此扩展的更新版本。{ $browser } 正在检查。
        [ipad] 这台 ipad 上的 solstone 应用需要此扩展的更新版本。{ $browser } 正在检查。
    }

browser.status.updateextension = 更新 solstone 扩展

browser.status.updatefirefoxmanual = { $place ->
       *[computer] 这台电脑上的 solstone 应用需要此扩展的更新版本。在 Firefox 中打开“扩展和主题”，然后从齿轮菜单选择“检查更新”。
        [iphone] 这台 iphone 上的 solstone 应用需要此扩展的更新版本。在 Firefox 中打开“扩展和主题”，然后从齿轮菜单选择“检查更新”。
        [ipad] 这台 ipad 上的 solstone 应用需要此扩展的更新版本。在 Firefox 中打开“扩展和主题”，然后从齿轮菜单选择“检查更新”。
    }

browser.status.updatepending = { $place ->
       *[computer] 这台电脑上的 solstone 应用需要此扩展的更新版本。{ $browser } 还没有找到；它会自行再次检查。
        [iphone] 这台 iphone 上的 solstone 应用需要此扩展的更新版本。{ $browser } 还没有找到；它会自行再次检查。
        [ipad] 这台 ipad 上的 solstone 应用需要此扩展的更新版本。{ $browser } 还没有找到；它会自行再次检查。
    }

browser.status.updateready = 更新已经就绪。

browser.status.updatesafarimanual = { $place ->
       *[computer] 这台电脑上的 solstone 应用需要此扩展的更新版本。在 Safari 中它随 solstone 应用提供，所以要更新 solstone 应用。
        [iphone] 这台 iphone 上的 solstone 应用需要此扩展的更新版本。在 Safari 中它随 solstone 应用提供，所以要更新 solstone 应用。
        [ipad] 这台 ipad 上的 solstone 应用需要此扩展的更新版本。在 Safari 中它随 solstone 应用提供，所以要更新 solstone 应用。
    }

browser.status.waitedweek = { $place ->
   *[computer] 有些来自你的浏览器的页面已等了超过一周，还没进入你的 journal。它们目前仍留在这台电脑上。详细信息在 solstone 应用里。
    [iphone] 有些来自 Safari 的页面已等了超过一周，还没进入你的 journal。它们目前仍留在这台 iphone 上。打开 solstone 应用即可查看。
    [ipad] 有些来自 Safari 的页面已等了超过一周，还没进入你的 journal。它们目前仍留在这台 ipad 上。打开 solstone 应用即可查看。
}

browser.status.waitedweekheadline = 有些页面已等待超过一周

browser.copy.declineddesktop = { $browser ->
    [firefox] 已拒绝权限。目前仅开启了 Firefox 已允许的网站。要添加网站，先打开它，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。
    [edge] 已拒绝权限。目前仅开启了 Edge 已允许的网站。要添加网站，先打开它，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。
    [chrome] 已拒绝权限。目前仅开启了 Chrome 已允许的网站。要添加网站，先打开它，从浏览器工具栏或扩展程序菜单打开 solstone，然后选择“添加此网站”。
    [safari] 已拒绝权限。目前仅开启了 Safari 已允许的网站。要添加网站，先打开它，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。
   *[other] 已拒绝权限。目前仅开启了你的浏览器已允许的网站。要添加网站，先打开它，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。
    }

browser.copy.declinedipad = 已拒绝权限。目前仅开启了 Safari 已允许的网站。要添加网站，先打开它，从 Safari 地址栏中的扩展按钮打开 solstone，然后选择“添加此网站”。

browser.copy.declinediphone = 已拒绝权限。目前仅开启了 Safari 已允许的网站。要添加网站，先打开它，从 Safari 的页面菜单打开 solstone，然后选择“添加此网站”。

browser.copy.everysiteexcluded = { $count ->
   *[other] 所有网站 · 已排除 { $count } 个
    }

browser.copy.step3desktop = { $browser ->
    [firefox] 打开你想分享的网站，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。Firefox 会要求你允许它。
    [edge] 打开你想分享的网站，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。Edge 会要求你允许它。
    [chrome] 打开你想分享的网站，从浏览器工具栏或扩展程序菜单打开 solstone，然后选择“添加此网站”。Chrome 会要求你允许它。
    [safari] 打开你想分享的网站，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。Safari 会要求你允许它。
   *[other] 打开你想分享的网站，从浏览器工具栏或扩展菜单打开 solstone，然后选择“添加此网站”。你的浏览器会要求你允许它。
    }

browser.copy.step3ipad = 打开你想分享的网站，从 Safari 地址栏中的扩展按钮打开 solstone，然后选择“添加此网站”。Safari 会要求你允许它。

browser.copy.step3iphone = 打开你想分享的网站，从 Safari 的页面菜单打开 solstone，然后选择“添加此网站”。Safari 会要求你允许它。

browser.status.fencednotgranted = { $surface ->
   *[default] 你列表中的网站还没有在当前浏览器里获得各自的权限。在浏览器设置中允许它们，或打开你想分享的新网站并选择“添加此网站”。
    [safari-mobile] 你列表中的网站还没有在当前浏览器里获得各自的权限。在“设置”>“App”>“Safari 浏览器”>“扩展”> solstone 中允许它们，或打开你想分享的新网站并选择“添加此网站”。
}

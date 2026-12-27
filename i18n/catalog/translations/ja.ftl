browser.about.block = solstoneの拡張機能 { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
   *[other] { $count }日前
}

browser.about.extensionversion = solstoneの拡張機能 { $value1 }

browser.about.hoursago = { $count ->
   *[other] { $count }時間前
}

browser.about.journalunknown = ジャーナルのバージョン不明

browser.about.justnow = たった今

browser.about.lastseen = { $space }· 最後に確認: { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
   *[other] { $count }分前
}

browser.brand.name = solstone

browser.chrome.addthissite = このサイトを追加

browser.chrome.dismiss = 閉じる

browser.chrome.inyourbrowser = ブラウザ内

browser.chrome.itgoesto = 送り先

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] サイトを含めるには、Safariのsolstone用の「ウェブサイト」設定で、そのサイトを「許可」にしてください。
    [safari-mobile] サイトを含めるには、設定で「アプリ」、「Safari」、「機能拡張」、「solstone」の順に開き、そのサイトを「許可」にしてください。
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] Safariの「ウェブサイト」設定で「拒否」にしたサイトは、オフのままです。
    [safari-mobile] 設定の「アプリ」、「Safari」、「機能拡張」、「solstone」で「拒否」にしたサイトは、オフのままです。
}

browser.copy.addblockedbelow = Safariは、{ $under }を許可している間、{ $arg1 }について確認を求めません。{ $arg3 }を追加するには、Safariの「ウェブサイト」設定で「許可」にしてください。

browser.copy.adddenied = 許可されませんでした。何も追加していません。

browser.copy.added = { $scope ->
   *[exact] { $host }を追加しました。
    [whole] { $host }のすべてのサイトとページを追加しました。
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host }を追加しました。
    [whole] { $host }のすべてのサイトとページを追加しました。
}

browser.copy.addhelp = bank.comを追加すると、www.bank.comやlogin.bank.comなど、bank.comのすべてのサイトとページを共有します。一部だけを共有するには、mail.google.comのように、そのアドレスを追加してください。

browser.copy.addhelpjoined = { $browser ->
    [firefox] Firefox自体の設定で許可したサイトもオンになります。
    [edge] Edge自体の設定で許可したサイトもオンになります。
    [chrome] Chrome自体の設定で許可したサイトもオンになります。
    [safari] Safari自体の設定で許可したサイトもオンになります。
   *[other] お使いのブラウザ自体の設定で許可したサイトもオンになります。
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] Firefox自体の設定で許可したサイトは、ここにも追加されます。
    [edge] Edge自体の設定で許可したサイトは、ここにも追加されます。
    [chrome] Chrome自体の設定で許可したサイトは、ここにも追加されます。
    [safari] Safari自体の設定で許可したサイトは、ここにも追加されます。
   *[other] お使いのブラウザ自体の設定で許可したサイトは、ここにも追加されます。
}

browser.copy.addnotnow = 現在、サイトを追加できません。上のステータスに理由が表示されています。

browser.copy.allowin = { $browser ->
    [firefox] Firefoxで許可
    [edge] Edgeで許可
    [chrome] Chromeで許可
    [safari] Safariで許可
   *[other] お使いのブラウザで許可
}

browser.copy.allowsallofbutthe = { $value1 }は{ $value2 }全体を許可していますが、solstoneの拡張機能が受け取るのは、そのうち追加した部分だけです。全体を共有すると、メールサイトとチャットサイトのメッセージと、入力してまだ送信していない言葉が含まれることがあり、そのすべてがジャーナルに入ります。

browser.copy.allowseverywebsitesoevery = { $value1 }はすべてのウェブサイトを許可しているため、除外したサイト以外はすべてオンです。

browser.copy.allowsmoreofsomesites = { $value1 }は、{ $value2 }など、追加したサイトの一部について、追加した範囲より広く許可していますが、solstoneの拡張機能が受け取るのは、そのうち追加した部分だけです。広く許可されているサイト全体を共有すると、メールサイトとチャットサイトのメッセージと、入力してまだ送信していない言葉が含まれることがあり、そのすべてがジャーナルに入ります。

browser.copy.allowsmorethanyoursites = { $value1 }は、追加したサイト以外も許可しています。{ $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 }はすべてのウェブサイトでsolstoneの拡張機能を許可していますが、受け取るのは追加したサイトだけです。すべてのサイトを共有すると、メールサイトとチャットサイトのメッセージと、入力してまだ送信していない言葉も含まれ、そのすべてがジャーナルに入ります。

browser.copy.allowsthesolstoneextensionon2 = { $value1 }は、{ $value2 }など、追加していないサイトでもsolstoneの拡張機能を許可していますが、受け取るのは追加したサイトだけです。追加していないサイトを共有すると、メールサイトとチャットサイトのメッセージと、入力してまだ送信していない言葉が含まれることがあり、そのすべてがジャーナルに入ります。

browser.copy.allsitesandpagesare = { $value1 }のすべてのサイトとページは、除外されなくなりました。

browser.copy.alreadyallowseverywebsiteso = { $value1 }はすでにすべてのウェブサイトを許可しているため、同意するとすべてのサイトを共有します。代わりにサイトを1つずつ選ぶには、先に{ $value2 }でその設定を変更してください。

browser.copy.appleftoutaway = solstoneアプリも、このページを除外しています。

browser.copy.appleftoutsiteson = ジャーナルに入りません。画面とアクティビティでも、このブラウザのウィンドウは入りません。

browser.copy.appleftoutunreadable = solstoneの拡張機能は、このページを除外しています。現在、solstoneアプリは{ $value1 }のページのアドレスを読み取れません。読み取れるようになるまで、{ $value1 }は、アプリが画面から受け取るものから除外されます。

browser.copy.apponlyleftout = solstoneアプリで除外中

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] お使いのブラウザ
}

browser.copy.checkagain = もう一度確認

browser.copy.checking = { $browser ->
    [firefox] Firefoxを確認しています…
    [edge] Edgeを確認しています…
    [chrome] Chromeを確認しています…
    [safari] Safariを確認しています…
   *[other] お使いのブラウザを確認しています…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] Firefoxで許可されている内容を確認できませんでした。もう一度お試しください。
    [edge] Edgeで許可されている内容を確認できませんでした。もう一度お試しください。
    [chrome] Chromeで許可されている内容を確認できませんでした。もう一度お試しください。
    [safari] Safariで許可されている内容を確認できませんでした。もう一度お試しください。
   *[other] お使いのブラウザで許可されている内容を確認できませんでした。もう一度お試しください。
}

browser.copy.couldntstart = サイトでの受け取りを開始できませんでした

browser.copy.declineddesktop = { $browser ->
    [firefox] 許可されませんでした。オンになっているのは、Firefoxがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。
    [edge] 許可されませんでした。オンになっているのは、Edgeがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。
    [chrome] 許可されませんでした。オンになっているのは、Chromeがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。
    [safari] 許可されませんでした。オンになっているのは、Safariがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、ブラウザのツールバーまたは機能拡張メニューからsolstoneを開いて、「このサイトを追加」を選んでください。
   *[other] 許可されませんでした。オンになっているのは、お使いのブラウザがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。
}

browser.copy.declinedipad = 許可されませんでした。オンになっているのは、Safariがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、Safariのアドレスバーにある機能拡張ボタンからsolstoneを開いて、「このサイトを追加」を選んでください。

browser.copy.declinediphone = 許可されませんでした。オンになっているのは、Safariがすでに許可しているサイトだけです。サイトを追加するには、そのサイトを開き、Safariのページメニューからsolstoneを開いて、「このサイトを追加」を選んでください。

browser.copy.deniednote = { $surface ->
   *[safari-desktop] このサイトを含めるには、Safariの「ウェブサイト」設定で「許可」にしてください。
    [safari-mobile] このサイトを含めるには、設定で「アプリ」、「Safari」、「機能拡張」、「solstone」の順に開き、「許可」にしてください。
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefoxは、この拡張機能が次のサイトを受け取ることを許可していません:
    [edge] Edgeは、この拡張機能が次のサイトを受け取ることを許可していません:
    [chrome] Chromeは、この拡張機能が次のサイトを受け取ることを許可していません:
    [safari] Safariが次のサイトを拒否しているため、受け取っていません:
   *[other] お使いのブラウザは、この拡張機能が次のサイトを受け取ることを許可していません:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefoxがこのサイトを拒否しています
    [edge] Edgeがこのサイトを拒否しています
    [chrome] Chromeがこのサイトを拒否しています
    [safari] Safariがこのサイトを拒否しています
   *[other] お使いのブラウザがこのサイトを拒否しています
}

browser.copy.desktopactivityon = solstoneの拡張機能は、このサイトを受け取っていません。このブラウザのアクティビティは、引き続きジャーナルに入ります。

browser.copy.desktopscreenon = solstoneの拡張機能は、このサイトを受け取っていません。画面は、引き続きジャーナルに入ります。

browser.copy.disclosure = { $place ->
   *[computer] 行き先: このコンピューターのsolstoneアプリに渡すもの以外、このブラウザから外に出るものはありません。そこからは、solstoneアプリがすでに使っている接続を通って、ジャーナルに入ります。
    [iphone] 行き先: このiphoneのsolstoneアプリに渡すもの以外、このブラウザから外に出るものはありません。そこからは、solstoneアプリがすでに使っている接続を通って、ジャーナルに入ります。solstoneアプリを閉じている間も、solstoneの拡張機能は、許可したサイトを受け取り続けます。受け取ったものはこのiphoneで待機し、次にsolstoneアプリを開いたときにジャーナルに入ります。
    [ipad] 行き先: このipadのsolstoneアプリに渡すもの以外、このブラウザから外に出るものはありません。そこからは、solstoneアプリがすでに使っている接続を通って、ジャーナルに入ります。solstoneアプリを閉じている間も、solstoneの拡張機能は、許可したサイトを受け取り続けます。受け取ったものはこのipadで待機し、次にsolstoneアプリを開いたときにジャーナルに入ります。
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] 一時停止は、solstoneの拡張機能でいつでもできます。solstoneアプリを一時停止すると、設定でオフにしていない限り、この拡張機能も止まります。一時停止しても、すでに受け取ったものが保留されることはありません。サイトを外すと、そこから新しく入るものはなくなります。すでにジャーナルにあるものは、そのまま残ります。
    [mobile] 一時停止は、solstoneの拡張機能でいつでもできます。一時停止しても、すでに受け取ったものが保留されることはありません。サイトを外すと、そこから新しく入るものはなくなります。すでにジャーナルにあるものは、そのまま残ります。
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] solstoneの拡張機能は、ブラウザがプライベートウィンドウでの動作を許可していても、プライベートウィンドウからは何も受け取りません。これは、この拡張機能だけに当てはまります。
    [mobile] solstoneの拡張機能は、Safariがプライベートブラウジングでの動作を許可していても、プライベートブラウジングからは何も受け取りません。これは、この拡張機能だけに当てはまります。
}

browser.copy.disclosurerest = ブラウザで許可したサイトが、solstoneの拡張機能の受け取るサイトです。すべてのサイトになることもあります。これらのサイトでは、タブが開いているときはいつでも、ページのテキストとおおまかなレイアウトを受け取り、そのすべてがジャーナルに入ります:
    - 見えているテキスト、スクロールすると見えるテキスト、バックグラウンドのタブのテキスト、ページがスクリーンリーダーとツールチップのために用意しているラベルの一部、ページにあっても表示されていないテキスト
    - 各ページのアドレス（?または#以降は含みません）、タイトル、ページを開いていた日時、ページのリンク先のサイト
    - タブが手前にあったかどうか、ウィンドウにフォーカスがあったかどうか、音声または動画が再生中だったかどうか、ページの言語、どのブラウザか、タブを開いていた時間の長さ
    - メールまたはチャットのサイトでは、メッセージ
    - 入力してまだ送信していない言葉の一部と、サイトが表示するすべてのもの（メールに書かれたコードのように、秘密だと思うものも含みます）{ $blank }ピクセルは決して受け取りません。生のHTMLも決して受け取りません。除外したサイトは受け取りませんが、そのページの中に表示されるほかのサイトは、引き続き受け取ります。{ $blank }アナリティクスは使っていません。テレメトリはありません。開発元への通信はしません。人数も数えていません。

browser.copy.everysiteexcluded = { $count ->
   *[other] すべてのサイト · { $count }件を除外中
}

browser.copy.extensionleftout = solstoneの拡張機能は、このページを除外しています。

browser.copy.failadd = サイトを追加できませんでした。もう一度お試しください。

browser.copy.failedbody = { $browser ->
    [firefox] Firefoxですべてのサイトをオンにするときに、問題が発生しました。
    [edge] Edgeですべてのサイトをオンにするときに、問題が発生しました。
    [chrome] Chromeですべてのサイトをオンにするときに、問題が発生しました。
    [safari] Safariですべてのサイトをオンにするときに、問題が発生しました。
   *[other] お使いのブラウザですべてのサイトをオンにするときに、問題が発生しました。
}

browser.copy.failgeneric = 問題が発生しました。もう一度お試しください。

browser.copy.failleftout = このサイトは除外中です。先に除外をやめてください。

browser.copy.failpage = このサイトのページを残せませんでした

browser.copy.failpageretry = このサイトのページを残せませんでした。ページが変わると、拡張機能がもう一度試します。

browser.copy.failrestartsite = このサイトで開始できませんでした。サイトを外してから、もう一度追加してください。

browser.copy.failsave = 保存できませんでした。もう一度お試しください。

browser.copy.failsetupfirst = 先にセットアップを完了してください。

browser.copy.failsite = このサイトで問題が発生しました

browser.copy.failsitefull = 現在、このサイトからこれ以上受け取る空きがありません

browser.copy.fielderror = mail.google.comのようなウェブサイトのアドレスを入力してください。

browser.copy.hostalready = { $host }はすでにリストにあります。

browser.copy.hostremoved = { $host }を外しました。そこから新しく入るものはなくなります。すでにジャーナルにあるものは、そのまま残ります。

browser.copy.isleftoutstopleaving = { $value1 }は除外中です。先に除外をやめてください。

browser.copy.isnolongerleftout = { $value1 }は除外されなくなりました。

browser.copy.isntallowingeverywebsite = { $value1 }は、すべてのウェブサイトを許可する設定になっていません

browser.copy.leaveouthelp = bank.comを除外すると、www.bank.comやlogin.bank.comなど、bank.comのすべてのサイトとページが、別のページの中にある場合も含めて除外されます。除外したページの中に表示されるほかのサイトは、それも除外しない限り、引き続き共有されます。

browser.copy.leaveoutneedsaccess = サイトを除外するには、solstoneアプリの設定で「アクセシビリティ」を許可してください。

browser.copy.leaveoutnote = { $scope ->
   *[exact] 除外の対象は{ $host }です。そのページの中に表示されるほかのサイトは、引き続き共有されます。
    [whole] 除外の対象は、{ $host }のすべてのサイトとページです。その中に表示されるほかのサイトは、引き続き共有されます。
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host }を除外しました。そのページの中に表示されるほかのサイトは、引き続き共有されます。
    [whole] { $host }のすべてのサイトとページを除外しました。その中に表示されるほかのサイトは、引き続き共有されます。
}

browser.copy.leftoutsummary = { $count ->
   *[other] 除外したサイト{ $count }件
}

browser.copy.linuxcantreach = { $place ->
   *[computer] このコンピューターでsolstoneアプリを起動してください。すでに実行中の場合は、{ $doctor }で何が問題なのかを確認できます。
    [iphone] このiphoneでsolstoneアプリを起動してください。すでに実行中の場合は、{ $doctor }で何が問題なのかを確認できます。
    [ipad] このipadでsolstoneアプリを起動してください。すでに実行中の場合は、{ $doctor }で何が問題なのかを確認できます。
}

browser.copy.linuxintakeoff = { $cmd }でオンに戻してください。

browser.copy.linuxstep1intake = { $cmd }でオンにしてください。

browser.copy.linuxupdate = { $place ->
   *[computer] この拡張機能を使うには、このコンピューターのsolstoneアプリを、より新しいバージョンにする必要があります。入手するには、{ $cmd }を実行してください。
    [iphone] この拡張機能を使うには、このiphoneのsolstoneアプリを、より新しいバージョンにする必要があります。入手するには、{ $cmd }を実行してください。
    [ipad] この拡張機能を使うには、このipadのsolstoneアプリを、より新しいバージョンにする必要があります。入手するには、{ $cmd }を実行してください。
}

browser.copy.nowallowseverywebsiteevery = { $value1 }がすべてのウェブサイトを許可するようになりました。除外したサイト以外はすべてオンです。

browser.copy.onlythesitesalreadyallows = オンになっているのは、{ $value1 }がすでに許可しているサイトだけです。

browser.copy.permissionschanged = { $browser ->
    [firefox] 保存中にFirefoxの権限が変わりました。もう一度お試しください。
    [edge] 保存中にEdgeの権限が変わりました。もう一度お試しください。
    [chrome] 保存中にChromeの権限が変わりました。もう一度お試しください。
    [safari] 保存中にSafariの権限が変わりました。もう一度お試しください。
   *[other] 保存中にお使いのブラウザの権限が変わりました。もう一度お試しください。
}

browser.copy.privatenote = { $surface ->
   *[desktop] この拡張機能は、プライベートブラウジングからは何も受け取りません。
    [mobile] この拡張機能は、プライベートブラウジングからは何も受け取りません。
}

browser.copy.privatestate = { $surface ->
   *[desktop] プライベートウィンドウ
    [mobile] プライベートブラウジング
}

browser.copy.restricted = { $browser ->
    [firefox] Firefoxは、このページでの拡張機能の動作を許可していません
    [edge] Edgeは、このページでの拡張機能の動作を許可していません
    [chrome] Chromeは、このページでの拡張機能の動作を許可していません
    [safari] Safariは、このページでの拡張機能の動作を許可していません
   *[other] お使いのブラウザは、このページでの拡張機能の動作を許可していません
}

browser.copy.returnnote = このページは、戻ってきたときにもう一度確認します。

browser.copy.sharegoesin = { $arg1 }これからは、そこで共有するものがジャーナルに入ります。

browser.copy.sharegoesinnow = { $arg1 }これからは、そこで共有するものがジャーナルに入ります。

browser.copy.sharingallcount = { $count ->
   *[other] 除外したサイト{ $count }件
}

browser.copy.sharingevery = すべてのサイト

browser.copy.sheettitle = { $scope ->
   *[exact] { $host }を追加しますか？
    [whole] { $host }のすべてのサイトとページを追加しますか？
}

browser.copy.sownsettingsdont = 除外したサイトは、{ $value1 }自体の設定には表示されません。solstone側のリストにあります。

browser.copy.step1cantreach = { $place ->
   *[computer] solstoneの拡張機能はこのコンピューターのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。このコンピューターにまだsolstoneアプリがない場合は、{ $site }で入手してください。solstoneアプリが応答すると、このページは自動的に先へ進みます。
    [iphone] solstoneの拡張機能はこのiphoneのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。このiphoneにまだsolstoneアプリがない場合は、{ $site }で入手してください。solstoneアプリが応答すると、このページは自動的に先へ進みます。
    [ipad] solstoneの拡張機能はこのipadのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。このipadにまだsolstoneアプリがない場合は、{ $site }で入手してください。solstoneアプリが応答すると、このページは自動的に先へ進みます。
}

browser.copy.step1intakeoff = solstoneアプリの設定の「ソース」で、ブラウザのページをオンにしてください。このページは自動的に先へ進みます。

browser.copy.step1notpaired = { $place ->
   *[computer] このコンピューターのsolstoneアプリを、ジャーナルとペアリングしてください。ペアリングが終わると、このページは自動的に先へ進みます。
    [iphone] このiphoneのsolstoneアプリをジャーナルとペアリングし、ジャーナルのしるしを確認してください。両方が終わると、このページは自動的に先へ進みます。
    [ipad] このipadのsolstoneアプリをジャーナルとペアリングし、ジャーナルのしるしを確認してください。両方が終わると、このページは自動的に先へ進みます。
}

browser.copy.step1openapp = { $place ->
   *[computer] solstoneの拡張機能はこのコンピューターのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。続けるには、solstoneアプリを開いてください。アプリが応答すると、このページは自動的に先へ進みます。
    [iphone] solstoneの拡張機能はこのiphoneのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。現在、solstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。アプリが応答すると、このページは自動的に先へ進みます。
    [ipad] solstoneの拡張機能はこのipadのsolstoneアプリと一緒に動作し、アプリがないと何も受け取りません。現在、solstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。アプリが応答すると、このページは自動的に先へ進みます。
}

browser.copy.step2pending = 上の手順が終わったら、ここで同意します。

browser.copy.step3desktop = { $browser ->
    [firefox] 共有したいサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。Firefoxが許可を求めます。
    [edge] 共有したいサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。Edgeが許可を求めます。
    [chrome] 共有したいサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。Chromeが許可を求めます。
    [safari] 共有したいサイトを開き、ブラウザのツールバーまたは機能拡張メニューからsolstoneを開いて、「このサイトを追加」を選んでください。Safariが許可を求めます。
   *[other] 共有したいサイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。お使いのブラウザが許可を求めます。
}

browser.copy.step3ipad = 共有したいサイトを開き、Safariのアドレスバーにある機能拡張ボタンからsolstoneを開いて、「このサイトを追加」を選んでください。Safariが許可を求めます。

browser.copy.step3iphone = 共有したいサイトを開き、Safariのページメニューからsolstoneを開いて、「このサイトを追加」を選んでください。Safariが許可を求めます。

browser.copy.stepextensionsleft = 左側の「機能拡張」の下にある「solstone」を選びます。

browser.copy.stepforother = 「その他のウェブサイト」を「許可」にします。

browser.copy.stepotherwebsites = 「その他のウェブサイト」を「許可」にします。

browser.copy.stepsafariwebsites = Safariで「Safari」 › 「設定」を選び、「ウェブサイト」を開きます。

browser.copy.stepsettingsapps = 設定で「アプリ」、「Safari」、「機能拡張」、「solstone」の順に開きます。

browser.copy.stillallowseverywebsite = { $value1 }は、引き続きすべてのウェブサイトを許可しています。

browser.copy.stillisntallowingevery = { $value1 }は、まだすべてのウェブサイトを許可する設定になっていません。

browser.copy.thesolstoneextensionleavesit = solstoneの拡張機能は、このページを除外しています。solstoneアプリは、画面上の{ $value1 }のウィンドウを確認しません。

browser.copy.truncation = このサイトで共有したものの一部は、長すぎて残せませんでした

browser.copy.tryagain = 再試行

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] Safariの「ウェブサイト」設定で「拒否」になっている場合は、受け取りません。
    [safari-mobile] 設定の「アプリ」、「Safari」、「機能拡張」、「solstone」で「拒否」になっている場合は、受け取りません。
}

browser.copy.unknownstate = この拡張機能はこのページにアクセスできません

browser.copy.warm1 = solstoneへようこそ。

browser.copy.warm2 = 共有したものをsolstoneアプリが受け取り、そのすべてがジャーナルに入ります。

browser.copy.warm3 = ジャーナルはいつも非公開で、自分だけのものです。

browser.extension.addingsitecoversevery = サイトを追加すると、その下にあるすべてのサイトとページが対象になります。

browser.extension.clearedextensionsstorage = この拡張機能のストレージを消去したため、一時停止中です。除外していたサイトも、除外されなくなりました。再開すると、Safariが許可しているすべてのサイトがジャーナルに入ります。

browser.extension.clearedextensionsstorage2 = この拡張機能のストレージを消去したため、一時停止中です。再開すると、solstoneアプリで除外したものを除き、Safariが許可しているすべてのサイトがジャーナルに入ります。

browser.extension.enterwebsiteaddresslike = bank.comのようなウェブサイトのアドレスを入力してください。

browser.extension.everysiteoffexcept = 1つずつ追加したサイトを除き、すべてのサイトがオフです。

browser.extension.everysiteoffincluding = 1つずつ追加したサイトも含めて、すべてのサイトがオフです。もう一度共有するには、サイトを追加してください。

browser.extension.everywebsiteincludingones = ブラウザが許可すると、あとでアクセスするサイトも含めた、すべてのウェブサイトが対象になります。サイトは除外できます。

browser.extension.extensiontakesnothingfrom = この拡張機能は、プライベートウィンドウからは何も受け取りません。

browser.extension.extensiontakesonlysites = この拡張機能が受け取るのは追加したサイトだけで、そのすべてがジャーナルに入ります。

browser.extension.onlysitesallowopen = 許可したサイトだけです。サイトを開き、ブラウザのツールバーまたは拡張機能メニューからsolstoneを開いて、「このサイトを追加」を選んでください。

browser.extension.onlysitessafarialready = オンになっているのは、Safariがすでに許可しているサイトだけです。すべてのサイトを共有するには:

browser.extension.safaristillisnt = Safariは、まだすべてのウェブサイトを許可する設定になっていません。「すべてのウェブサイト」（または「ほかのウェブサイト」）を「許可」にしてください。

browser.extension.safaristillisnt2 = Safariは、まだすべてのウェブサイトを許可する設定になっていません。「その他のウェブサイト」を「許可」にしてください。

browser.extension.setallwebsitesother = 「すべてのウェブサイト」（または「ほかのウェブサイト」）を「許可」にします。

browser.extension.shareall = 全体を共有

browser.extension.sharethemtoo = 許可されているサイトも共有

browser.extension.sharingeverysiteincludes = すべてのサイトを共有すると、メールサイトとチャットサイトのメッセージと、入力してまだ送信していない言葉も含まれ、そのすべてがジャーナルに入ります。

browser.extension.sitesetdenythere = そこで「拒否」にしたサイトは、オフのままです。

browser.extension.solstoneextensionleavesout = solstoneの拡張機能は、このページを除外しています。solstoneアプリは、「アクセシビリティ」が許可されるまで、ウェブサイトを除外できません。

browser.extension.stopsharingeverysite = すべてのサイトの共有をやめる

browser.extension.stopsharingeverysite2 = すべてのサイトの共有をやめるには、設定で「アプリ」、「Safari」、「機能拡張」、「solstone」の順に開き、「すべてのウェブサイト」（または「ほかのウェブサイト」）を「確認」にしてください。

browser.extension.stopsharingeverysite3 = すべてのサイトの共有をやめるには、Safariの「ウェブサイト」設定で、「その他のウェブサイト」を「確認」にしてください。

browser.failure.raw = 問題が発生しました: { $raw }

browser.labels.onnow = 現在オン

browser.labels.opensettings = 設定を開く

browser.labels.updatenow = 今すぐアップデート

browser.manifest.description = 許可したサイトでは、solstoneの拡張機能がページのテキスト、アドレス、おおまかなレイアウトを受け取り、そのすべてがジャーナルに入ります。

browser.manifest.safaridescription = 許可したサイトで、ページのテキスト、アドレス、おおまかなレイアウトを受け取り、そのすべてがジャーナルに入ります。

browser.options.addasite = サイトを追加

browser.options.addsitesoneat = サイトを1つずつ追加

browser.options.agreeaddsitesone = 同意してサイトを1つずつ追加

browser.options.agreegoon = 同意して続ける

browser.options.agreeshareeverysite = 同意してすべてのサイトを共有

browser.options.choosefirst = 最初のサイトを選択

browser.options.documenttitle = solstoneの設定

browser.options.keepmysites = 追加したサイトのままにする

browser.options.leaveout = 除外

browser.options.leaveoutasite = サイトを除外

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] このコンピューターでsolstoneアプリを探しています…
    [iphone] このiphoneでsolstoneアプリを探しています…
    [ipad] このipadでsolstoneアプリを探しています…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = 一時停止

browser.options.pauseheading = solstoneアプリと一緒に一時停止

browser.options.pausehelp = オン: このコンピューターのsolstoneアプリが一時停止すると、この拡張機能も一時停止します。オフ: solstoneアプリを一時停止しても、この拡張機能は共有したサイトを受け取り続け、そのすべてがジャーナルに入ります。

browser.options.pauselabel = solstoneアプリが一時停止したら、この拡張機能も一時停止する

browser.options.placeholder = mail.google.com

browser.options.readagain = もう一度読む

browser.options.remove = 外す

browser.options.shareeverysite = すべてのサイトを共有

browser.options.siterowaria = { $action ->
   *[remove] { $host }を外す
    [include] { $host }をもう一度含める
}

browser.options.stopleavingout = 除外をやめる

browser.options.takesin = solstoneの拡張機能が受け取るもの

browser.options.version = v{ $version }

browser.options.whatyoushare = 共有するもの

browser.options.whichsitesdowant = どのサイトをジャーナルに入れますか？

browser.options.yoursites = 追加したサイト

browser.page.markerstate = { $phase ->
   *[on] オン
    [paused] 一時停止中
}

browser.popup.about = この拡張機能について

browser.popup.added = 追加済み

browser.popup.addedidle = 追加済み。タブを開くか、再読み込みしてください

browser.popup.attentionheading = 確認が必要なサイト

browser.popup.cantadd = このページは追加できません

browser.popup.copybutton = { $phase ->
   *[copy] コピー
    [copied] コピーしました
}

browser.popup.copyfailed = コピーできませんでした。テキストを選択してコピーしてください。

browser.popup.included = 対象に含まれています

browser.popup.leaveoutthis = このサイトを除外

browser.popup.leftout = 除外中

browser.popup.manage = 管理 ›

browser.popup.notadded = 未追加

browser.popup.nottakenin = 現在、受け取っていません

browser.popup.pauseall = { $phase ->
   *[running] すべて一時停止
    [paused] 再開
}

browser.popup.reloadtab = このタブを再読み込みすると開始します

browser.popup.removehost = { $arg1 }を外す

browser.popup.removethis = このサイトを外す

browser.popup.settings = 設定 ›

browser.popup.sharing = 共有中

browser.popup.sitecountallon = { $count ->
   *[other] サイト{ $count }件、すべてオン
}

browser.popup.sitecountallpaused = { $count ->
   *[other] サイト{ $count }件、すべて一時停止中
}

browser.popup.sitecountmixed = { $count ->
   *[other] サイト{ $count }件、{ $on }件がオン
}

browser.popup.sitecountonly = { $count ->
   *[other] サイト{ $count }件
}

browser.popup.stopleavinghostout = { $value1 }の除外をやめる

browser.popup.stopleavingsiteout = このサイトの除外をやめる

browser.popup.thispage = このページ

browser.popup.whattakes = 受け取るもの

browser.status.apppausedheadline = { $surface ->
   *[desktop] solstoneアプリは一時停止中です
    [mobile] solstoneアプリでSafariが一時停止中です
}

browser.status.apppausednote = { $place ->
   *[computer] このコンピューターのsolstoneアプリは一時停止中です
    [iphone] このiphoneのsolstoneアプリは一時停止中です
    [ipad] このipadのsolstoneアプリは一時停止中です
}

browser.status.apppausedreason = { $surface ->
   *[desktop] 一時停止しても、すでに受け取ったものが保留されることはありません。solstoneアプリから再開してください。
    [mobile] 一時停止しても、すでに受け取ったものが保留されることはありません。solstoneアプリでSafariを再開してください。
}

browser.status.cantreach = solstoneアプリに接続できません

browser.status.cantreachanswering = { $place ->
   *[computer] このコンピューターのsolstoneアプリが応答していません。続けるには、アプリを開いてください。
    [iphone] 現在、このiphoneのsolstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。
    [ipad] 現在、このipadのsolstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。
}

browser.status.cantreachgetapp = { $place ->
   *[computer] solstoneの拡張機能は、このコンピューターのsolstoneアプリと一緒に動作します。このコンピューターにまだsolstoneアプリがない場合は、{ $site }で入手してください。
    [iphone] solstoneの拡張機能は、このiphoneのsolstoneアプリと一緒に動作します。このiphoneにまだsolstoneアプリがない場合は、{ $site }で入手してください。
    [ipad] solstoneの拡張機能は、このipadのsolstoneアプリと一緒に動作します。このipadにまだsolstoneアプリがない場合は、{ $site }で入手してください。
}

browser.status.cantreachreopen = { $place ->
   *[computer] このコンピューターでsolstoneアプリを開いてください。すでに開いている場合は、アプリの設定の「ソース」を確認してください。
    [iphone] 現在、このiphoneのsolstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。
    [ipad] 現在、このipadのsolstoneアプリは応答していません。この拡張機能は自動的にもう一度試します。
}

browser.status.changingsites = サイトを変更しています

browser.status.connecting = solstoneアプリに接続しています

browser.status.fencednotgranted = { $surface ->
   *[default] リストにあるどのサイトにも、このブラウザではまだ個別の許可がありません。ブラウザの設定でリストのサイトを許可するか、共有したい新しいサイトを開いて「このサイトを追加」を選んでください。
    [safari-mobile] リストにあるどのサイトにも、このブラウザではまだ個別の許可がありません。設定で「アプリ」、「Safari」、「機能拡張」、「solstone」の順に開いてリストのサイトを許可するか、共有したい新しいサイトを開いて「このサイトを追加」を選んでください。
}
browser.status.finishsetup = セットアップを完了

browser.status.foundsolstoneapp = solstoneアプリが見つかりました

browser.status.foundsolstoneapps = solstoneアプリが見つかりました。現在、一時停止中です。

browser.status.getapp = solstoneアプリを入手

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] 現在、追加したサイトはどれも開いていません。
    [all] 現在、共有しているウェブサイトはどれも開いていません。
}

browser.status.intakeheld = { $place ->
   *[computer] 現在、このコンピューターのsolstoneアプリは新しいページを受け取っていません。
    [iphone] 現在、このiphoneのsolstoneアプリは新しいページを受け取っていません。
    [ipad] 現在、このipadのsolstoneアプリは新しいページを受け取っていません。
}

browser.status.keptfornow = { $place ->
   *[computer] 今はこのコンピューターに残しています
    [iphone] 今はこのiphoneに残しています
    [ipad] 今はこのipadに残しています
}

browser.status.keptfornowreason = { $place ->
   *[computer] このブラウザから共有したものは、今はこのコンピューターに残しています。詳細はsolstoneアプリで確認できます。
    [iphone] このブラウザから共有したものは、今はこのiphoneに残しています。詳細はsolstoneアプリで確認できます。
    [ipad] このブラウザから共有したものは、今はこのipadに残しています。詳細はsolstoneアプリで確認できます。
}

browser.status.keptwaiting = { $place ->
   *[computer] このコンピューターに残してあり、ジャーナルに入るのを待っています
    [iphone] このiphoneに残してあり、ジャーナルに入るのを待っています
    [ipad] このipadに残してあり、ジャーナルに入るのを待っています
}

browser.status.lastpages = 直近のページはジャーナルに届きました

browser.status.lostbrowsers = ブラウザから共有したものの一部を残せなかったため、その分はジャーナルに入りません。詳細はsolstoneアプリで確認できます。

browser.status.lostthis = このブラウザから共有したものの一部を残せなかったため、その分はジャーナルに入りません。

browser.status.noroom = 現在、これ以上の空きがありません

browser.status.nosites = サイトはまだありません

browser.status.nothingfrombrowser = このブラウザから新しいものは受け取りません

browser.status.nothingnew = 新しいものは受け取りません

browser.status.nothingrightnow = 現在、新しいものは受け取っていません

browser.status.nothingwaiting = ジャーナルに入るのを待っているものはありません

browser.status.notpaired = { $place ->
   *[computer] このコンピューターのsolstoneアプリをジャーナルとペアリングしてから、ここに戻ってきてください。
    [iphone] このiphoneのsolstoneアプリをジャーナルとペアリングし、ジャーナルのしるしを確認してから、ここに戻ってきてください。
    [ipad] このipadのsolstoneアプリをジャーナルとペアリングし、ジャーナルのしるしを確認してから、ここに戻ってきてください。
}

browser.status.notpairedheadline = solstoneアプリはまだペアリングされていません

browser.status.notreaching = ジャーナルに届いていません

browser.status.nowordyet = ジャーナルに届いているかどうかは、まだわかりません

browser.status.openandadd = 共有したいサイトを開き、「このサイトを追加」を選んでください。

browser.status.pagesoff = solstoneアプリでブラウザのページがオフになっています

browser.status.pausedhere = このブラウザで一時停止中

browser.status.pausedoesnthold = 一時停止しても、すでに受け取ったものが保留されることはありません。

browser.status.pressure = このブラウザから共有したものは、solstoneアプリが受け付けるのを待っています。空きができると、新しいページを再び受け取ります。

browser.status.reaching = ジャーナルに届いています

browser.status.readthenchoose = solstoneの拡張機能が受け取るものを読んでから、最初のサイトを選んでください。

browser.status.sitesneedattention = { $count ->
   *[other] { $count }件のサイトで確認が必要です
}

browser.status.somecouldnt = 一部のページを残せませんでした

browser.status.stopleavinghostout = { $value1 }の除外をやめる

browser.status.storefull = { $place ->
   *[computer] このコンピューターで、ブラウザから共有したものを置いておく場所がいっぱいです。空きができると、新しいページを再び受け取ります。詳細はsolstoneアプリで確認できます。
    [iphone] このiphoneで、Safariのページを置いておく場所がいっぱいです。空きを作るには、solstoneアプリを開いてください。
    [ipad] このipadで、Safariのページを置いておく場所がいっぱいです。空きを作るには、solstoneアプリを開いてください。
}

browser.status.turnpageson = solstoneアプリの設定の「ソース」で、ブラウザのページをオンに戻してください。

browser.status.unavailable = 状態を確認できません

browser.status.unavailablereason = 現在、solstoneの拡張機能は状態を表示できません。

browser.status.untilanswers = アプリが応答するまで、何も受け取りません

browser.status.untilpaired = ペアリングするまで、何も受け取りません

browser.status.untilroom = 空きができるまで、新しいものは受け取りません

browser.status.untilsaved = この変更が保存されるまで、新しいものは受け取りません

browser.status.untilupdated = アップデートするまで、新しいものは受け取りません

browser.status.untilyouadd = サイトを追加するまで、何も受け取りません

browser.status.untilyoudo = 完了するまで、何も受け取りません

browser.status.updateapp = { $place ->
   *[computer] この拡張機能を使うには、このコンピューターのsolstoneアプリを、より新しいバージョンにする必要があります。solstoneアプリの設定の「アップデート」を確認してください。
    [iphone] このiphoneのsolstoneアプリをアップデートしてください。
    [ipad] このipadのsolstoneアプリをアップデートしてください。
}

browser.status.updateappheadline = solstoneアプリをアップデートしてください

browser.status.updatechecking = { $place ->
   *[computer] このコンピューターのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。現在、{ $browser }が確認しています。
    [iphone] このiphoneのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。現在、{ $browser }が確認しています。
    [ipad] このipadのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。現在、{ $browser }が確認しています。
}

browser.status.updateextension = solstoneの拡張機能をアップデートしてください

browser.status.updatefirefoxmanual = { $place ->
   *[computer] このコンピューターのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Firefoxで「拡張機能とテーマ」を開き、歯車メニューから「今すぐ更新を確認」を選んでください。
    [iphone] このiphoneのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Firefoxで「拡張機能とテーマ」を開き、歯車メニューから「今すぐ更新を確認」を選んでください。
    [ipad] このipadのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Firefoxで「拡張機能とテーマ」を開き、歯車メニューから「今すぐ更新を確認」を選んでください。
}

browser.status.updatepending = { $place ->
   *[computer] このコンピューターのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。{ $browser }はまだ見つけていませんが、自動的にもう一度確認します。
    [iphone] このiphoneのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。{ $browser }はまだ見つけていませんが、自動的にもう一度確認します。
    [ipad] このipadのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。{ $browser }はまだ見つけていませんが、自動的にもう一度確認します。
}

browser.status.updateready = アップデートの準備ができました。

browser.status.updatesafarimanual = { $place ->
   *[computer] このコンピューターのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Safariでは拡張機能がsolstoneアプリに付属しているため、solstoneアプリをアップデートしてください。
    [iphone] このiphoneのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Safariでは拡張機能がsolstoneアプリに付属しているため、solstoneアプリをアップデートしてください。
    [ipad] このipadのsolstoneアプリには、この拡張機能のより新しいバージョンが必要です。Safariでは拡張機能がsolstoneアプリに付属しているため、solstoneアプリをアップデートしてください。
}

browser.status.waitedweek = { $place ->
   *[computer] ブラウザのページの一部が、ジャーナルに入るのを1週間を超えて待っています。引き続き、このコンピューターに残しています。詳細はsolstoneアプリで確認できます。
    [iphone] Safariのページの一部が、ジャーナルに入るのを1週間を超えて待っています。引き続き、このiphoneに残しています。確認するには、solstoneアプリを開いてください。
    [ipad] Safariのページの一部が、ジャーナルに入るのを1週間を超えて待っています。引き続き、このipadに残しています。確認するには、solstoneアプリを開いてください。
}

browser.status.waitedweekheadline = 一部のページが1週間を超えて待っています

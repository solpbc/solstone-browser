browser.about.block = solstone 확장 프로그램 { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
   *[other] { $count }일 전
}

browser.about.extensionversion = solstone 확장 프로그램 { $value1 }

browser.about.hoursago = { $count ->
   *[other] { $count }시간 전
}

browser.about.journalunknown = 저널 버전을 알 수 없음

browser.about.justnow = 방금

browser.about.lastseen = { $space }· 마지막으로 확인됨: { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
   *[other] { $count }분 전
}

browser.brand.name = solstone

browser.chrome.addthissite = 이 사이트 추가

browser.chrome.dismiss = 닫기

browser.chrome.inyourbrowser = 브라우저에서

browser.chrome.itgoesto = 들어가는 곳

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] 포함하려면 Safari의 웹사이트 설정에 있는 solstone 항목에서 그 사이트를 허용으로 설정하세요.
    [safari-mobile] 포함하려면 설정의 앱 › Safari › 확장 프로그램 › solstone에서 그 사이트를 허용으로 설정하세요.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] Safari의 웹사이트 설정에서 거부로 설정한 사이트는 계속 꺼져 있습니다.
    [safari-mobile] 설정의 앱 › Safari › 확장 프로그램 › solstone에서 거부로 설정한 사이트는 계속 꺼져 있습니다.
}

browser.copy.addblockedbelow = Safari에서 { $under } 사이트를 허용하는 동안에는 Safari가 { $arg1 } 사이트에 대해 묻지 않습니다. { $arg3 } 사이트를 추가하려면 Safari의 웹사이트 설정에서 허용으로 설정하세요.

browser.copy.adddenied = 권한이 거부되었습니다. 추가된 것은 없습니다.

browser.copy.added = { $scope ->
   *[exact] { $host } 사이트를 추가했습니다.
    [whole] { $host }의 모든 사이트와 페이지를 추가했습니다.
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host } 사이트를 추가했습니다.
    [whole] { $host }의 모든 사이트와 페이지를 추가했습니다.
}

browser.copy.addhelp = bank.com 주소를 추가하면 www.bank.com, login.bank.com 같은 bank.com의 모든 사이트와 페이지를 공유합니다. 일부만 공유하려면 mail.google.com처럼 그 주소를 추가하세요.

browser.copy.addhelpjoined = { $browser ->
    [firefox] Firefox 자체 설정에서 허용한 사이트도 켜져 있습니다.
    [edge] Edge 자체 설정에서 허용한 사이트도 켜져 있습니다.
    [chrome] Chrome 자체 설정에서 허용한 사이트도 켜져 있습니다.
    [safari] Safari 자체 설정에서 허용한 사이트도 켜져 있습니다.
   *[other] 브라우저 자체 설정에서 허용한 사이트도 켜져 있습니다.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] Firefox 자체 설정에서 허용한 사이트도 여기에 추가됩니다.
    [edge] Edge 자체 설정에서 허용한 사이트도 여기에 추가됩니다.
    [chrome] Chrome 자체 설정에서 허용한 사이트도 여기에 추가됩니다.
    [safari] Safari 자체 설정에서 허용한 사이트도 여기에 추가됩니다.
   *[other] 브라우저 자체 설정에서 허용한 사이트도 여기에 추가됩니다.
}

browser.copy.addnotnow = 지금은 사이트를 추가할 수 없습니다. 이유는 위의 상태에 나와 있습니다.

browser.copy.allowin = { $browser ->
    [firefox] Firefox에서 허용
    [edge] Edge에서 허용
    [chrome] Chrome에서 허용
    [safari] Safari에서 허용
   *[other] 브라우저에서 허용
}

browser.copy.allowsallofbutthe = { $value1 }에서 { $value2 } 사이트 전체를 허용하지만, solstone 확장 프로그램은 그중 추가한 부분만 받습니다. 전체를 공유하면 메일 및 채팅 사이트의 메시지와 입력했지만 보내지 않은 글이 포함될 수 있으며, 그 모두가 내 저널에 들어갑니다.

browser.copy.allowseverywebsitesoevery = { $value1 }에서 모든 웹사이트를 허용하므로, 제외한 사이트를 빼고 모든 사이트가 켜져 있습니다.

browser.copy.allowsmoreofsomesites = { $value1 }에서 { $value2 } 같은 추가한 일부 사이트에 대해 더 넓은 범위를 허용하지만, solstone 확장 프로그램은 그 사이트에서 추가한 부분만 받습니다. 그 사이트 전체를 공유하면 메일 및 채팅 사이트의 메시지와 입력했지만 보내지 않은 글이 포함될 수 있으며, 그 모두가 내 저널에 들어갑니다.

browser.copy.allowsmorethanyoursites = { $value1 }에서 내 사이트보다 더 많은 사이트를 허용합니다. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 }에서 모든 웹사이트에 solstone 확장 프로그램을 허용하지만, 확장 프로그램은 추가한 사이트만 받습니다. 모든 사이트를 공유하면 메일 및 채팅 사이트의 메시지와 입력했지만 보내지 않은 글이 포함되며, 그 모두가 내 저널에 들어갑니다.

browser.copy.allowsthesolstoneextensionon2 = { $value1 }에서 { $value2 }처럼 추가하지 않은 사이트에도 solstone 확장 프로그램을 허용하지만, 확장 프로그램은 추가한 사이트만 받습니다. 추가하지 않은 사이트까지 공유하면 메일 및 채팅 사이트의 메시지와 입력했지만 보내지 않은 글이 포함될 수 있으며, 그 모두가 내 저널에 들어갑니다.

browser.copy.allsitesandpagesare = { $value1 }의 모든 사이트와 페이지가 더 이상 제외되지 않습니다.

browser.copy.alreadyallowseverywebsiteso = { $value1 }에서 이미 모든 웹사이트를 허용하므로, 동의하면 모든 사이트를 공유합니다. 그 대신 사이트를 하나씩 선택하려면 먼저 { $value2 }에서 그 설정을 변경하세요.

browser.copy.appleftoutaway = solstone 앱도 이 사이트를 제외합니다.

browser.copy.appleftoutsiteson = 내 저널에 들어가지 않습니다. 화면과 활동에서도 이 브라우저 창은 내 저널에 들어가지 않습니다.

browser.copy.appleftoutunreadable = solstone 확장 프로그램은 이 사이트를 제외합니다. 지금은 solstone 앱이 { $value1 }의 페이지 주소를 읽을 수 없으므로, 읽을 수 있을 때까지 앱이 화면에서 받는 것에 { $value1 } 창은 포함되지 않습니다.

browser.copy.apponlyleftout = solstone 앱에서 제외됨

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] 브라우저
}

browser.copy.checkagain = 다시 확인

browser.copy.checking = { $browser ->
    [firefox] Firefox 확인 중…
    [edge] Edge 확인 중…
    [chrome] Chrome 확인 중…
    [safari] Safari 확인 중…
   *[other] 브라우저 확인 중…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] Firefox에서 무엇을 허용하는지 확인하지 못했습니다. 다시 시도하세요.
    [edge] Edge에서 무엇을 허용하는지 확인하지 못했습니다. 다시 시도하세요.
    [chrome] Chrome에서 무엇을 허용하는지 확인하지 못했습니다. 다시 시도하세요.
    [safari] Safari에서 무엇을 허용하는지 확인하지 못했습니다. 다시 시도하세요.
   *[other] 브라우저에서 무엇을 허용하는지 확인하지 못했습니다. 다시 시도하세요.
}

browser.copy.couldntstart = 내 사이트에서 시작하지 못했습니다

browser.copy.declineddesktop =
    { $browser ->
        [firefox] 권한이 거부되었습니다. Firefox에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, 브라우저의 도구 모음이나 확장 기능 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.
        [edge] 권한이 거부되었습니다. Edge에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.
        [chrome] 권한이 거부되었습니다. Chrome에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.
        [safari] 권한이 거부되었습니다. Safari에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, 브라우저의 도구 막대나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.
       *[other] 권한이 거부되었습니다. 브라우저에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.
    }

browser.copy.declinedipad = 권한이 거부되었습니다. Safari에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, Safari 주소 표시줄의 확장 프로그램 버튼에서 solstone을 연 다음 이 사이트 추가를 선택하세요.

browser.copy.declinediphone = 권한이 거부되었습니다. Safari에서 이미 허용하는 사이트만 켜져 있습니다. 사이트를 추가하려면 그 사이트를 열고, Safari의 페이지 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.

browser.copy.deniednote = { $surface ->
   *[safari-desktop] 포함하려면 Safari의 웹사이트 설정에서 이 사이트를 허용으로 설정하세요.
    [safari-mobile] 포함하려면 설정의 앱 › Safari › 확장 프로그램 › solstone에서 이 사이트를 허용으로 설정하세요.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox는 이 확장 프로그램이 다음 사이트를 받도록 허용하지 않습니다:
    [edge] Edge는 이 확장 프로그램이 다음 사이트를 받도록 허용하지 않습니다:
    [chrome] Chrome은 이 확장 프로그램이 다음 사이트를 받도록 허용하지 않습니다:
    [safari] Safari가 다음 사이트를 거부하고 있어 받지 않습니다:
   *[other] 브라우저는 이 확장 프로그램이 다음 사이트를 받도록 허용하지 않습니다:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox가 이 사이트를 거부하고 있습니다
    [edge] Edge가 이 사이트를 거부하고 있습니다
    [chrome] Chrome이 이 사이트를 거부하고 있습니다
    [safari] Safari가 이 사이트를 거부하고 있습니다
   *[other] 브라우저가 이 사이트를 거부하고 있습니다
}

browser.copy.desktopactivityon = solstone 확장 프로그램은 이 사이트를 받고 있지 않습니다. 이 브라우저의 활동은 여전히 내 저널에 들어갑니다.

browser.copy.desktopscreenon = solstone 확장 프로그램은 이 사이트를 받고 있지 않습니다. 내 화면은 여전히 내 저널에 들어갑니다.

browser.copy.disclosure = { $place ->
   *[computer] 가는 곳: 이 컴퓨터의 solstone 앱으로 가는 것 외에는 아무것도 이 브라우저를 떠나지 않습니다. 그곳에서 solstone 앱이 이미 사용하는 연결을 통해 내 저널에 들어갑니다.
    [iphone] 가는 곳: 이 iphone의 solstone 앱으로 가는 것 외에는 아무것도 이 브라우저를 떠나지 않습니다. 그곳에서 solstone 앱이 이미 사용하는 연결을 통해 내 저널에 들어갑니다. solstone 앱이 닫혀 있는 동안에도 solstone 확장 프로그램은 허용한 사이트를 계속 받습니다. 확장 프로그램이 받은 것은 이 iphone에서 기다리다가, 다음에 solstone 앱을 열 때 내 저널에 들어갑니다.
    [ipad] 가는 곳: 이 ipad의 solstone 앱으로 가는 것 외에는 아무것도 이 브라우저를 떠나지 않습니다. 그곳에서 solstone 앱이 이미 사용하는 연결을 통해 내 저널에 들어갑니다. solstone 앱이 닫혀 있는 동안에도 solstone 확장 프로그램은 허용한 사이트를 계속 받습니다. 확장 프로그램이 받은 것은 이 ipad에서 기다리다가, 다음에 solstone 앱을 열 때 내 저널에 들어갑니다.
}

browser.copy.disclosurepause =
    { $surface ->
       *[desktop] solstone 확장 프로그램에서 언제든 일시 중지할 수 있습니다. solstone 앱을 일시 중지하면 이 확장 프로그램도 멈춥니다. 단, 설정에서 이 옵션을 끄면 멈추지 않습니다. 일시 중지해도 이미 받은 것은 보류되지 않습니다. 사이트를 제거하면 그 사이트에서 새로 들어오는 것은 없으며, 이미 내 저널에 있는 것은 그대로 남습니다.
        [mobile] solstone 확장 프로그램에서 언제든 일시 중지할 수 있습니다. 일시 중지해도 이미 받은 것은 보류되지 않습니다. 사이트를 제거하면 그 사이트에서 새로 들어오는 것은 없으며, 이미 내 저널에 있는 것은 그대로 남습니다.
    }

browser.copy.disclosureprivate = { $surface ->
   *[desktop] solstone 확장 프로그램은 브라우저가 시크릿 창에서 실행을 허용하더라도 시크릿 창에서는 아무것도 받지 않습니다. 이는 이 확장 프로그램에만 해당합니다.
    [mobile] solstone 확장 프로그램은 Safari가 개인정보 보호 브라우징에서 실행을 허용하더라도 개인정보 보호 브라우징에서는 아무것도 받지 않습니다. 이는 이 확장 프로그램에만 해당합니다.
}

browser.copy.disclosurerest = 브라우저에서 허용한 사이트가 solstone 확장 프로그램이 받는 사이트이며, 모든 사이트가 될 수도 있습니다. 그런 사이트에서 확장 프로그램은 탭이 열려 있을 때는 언제나 페이지의 텍스트와 대략적인 레이아웃을 받으며, 그 모두가 내 저널에 들어갑니다:
    - 눈에 보이는 텍스트, 스크롤하면 보일 텍스트, 백그라운드 탭의 텍스트, 페이지가 화면 낭독기와 도구 설명용으로 제공하는 일부 레이블, 페이지에 있지만 보여 주지 않는 텍스트
    - 각 페이지의 주소(? 또는 # 뒤에 오는 것은 제외), 제목, 그 페이지에 있었던 시각, 페이지의 링크가 가리키는 사이트
    - 탭이 맨 앞에 있었는지, 창에 포커스가 있었는지, 오디오나 동영상이 재생 중이었는지, 페이지의 언어, 어떤 브라우저인지, 탭이 열려 있던 시간
    - 메일이나 채팅 사이트에서는 내 메시지
    - 입력했지만 보내지 않은 글의 일부, 그리고 사이트가 보여 주는 모든 것. 이메일에 있는 코드처럼 비밀이라고 여길 만한 것도 포함됩니다{ $blank }픽셀은 결코 받지 않습니다. 원시 HTML도 결코 받지 않습니다. 제외한 사이트는 받지 않지만, 그 페이지 안에 표시되는 다른 사이트는 여전히 받습니다.{ $blank }분석(analytics) 없음. 원격 분석 없음. 개발사로 보내는 신호 없음. 누구도 집계하지 않음.

browser.copy.everysiteexcluded = { $count ->
   *[other] 모든 사이트 · { $count }개 제외됨
}

browser.copy.extensionleftout = solstone 확장 프로그램이 이 사이트를 제외합니다.

browser.copy.failadd = 사이트를 추가하지 못했습니다. 다시 시도하세요.

browser.copy.failedbody = { $browser ->
    [firefox] Firefox에서 모든 사이트를 켜는 중에 문제가 발생했습니다.
    [edge] Edge에서 모든 사이트를 켜는 중에 문제가 발생했습니다.
    [chrome] Chrome에서 모든 사이트를 켜는 중에 문제가 발생했습니다.
    [safari] Safari에서 모든 사이트를 켜는 중에 문제가 발생했습니다.
   *[other] 브라우저에서 모든 사이트를 켜는 중에 문제가 발생했습니다.
}

browser.copy.failgeneric = 문제가 발생했습니다. 다시 시도하세요.

browser.copy.failleftout = 이 사이트는 제외되어 있습니다. 먼저 제외를 해제하세요.

browser.copy.failpage = 이 사이트의 페이지 하나를 보관하지 못했습니다

browser.copy.failpageretry = 이 사이트의 페이지 하나를 보관하지 못했습니다. 페이지가 바뀌면 확장 프로그램이 다시 시도합니다.

browser.copy.failrestartsite = 이 사이트에서 시작하지 못했습니다. 사이트를 제거한 다음 다시 추가하세요.

browser.copy.failsave = 저장하지 못했습니다. 다시 시도하세요.

browser.copy.failsetupfirst = 먼저 초기 설정을 마치세요.

browser.copy.failsite = 이 사이트에서 문제가 발생했습니다

browser.copy.failsitefull = 지금은 이 사이트에서 더 받을 공간이 없습니다

browser.copy.fielderror = mail.google.com 같은 웹사이트 주소를 입력하세요.

browser.copy.hostalready = { $host } 사이트는 이미 목록에 있습니다.

browser.copy.hostremoved = { $host } 사이트를 제거했습니다. 그 사이트에서 새로 들어오는 것은 없으며, 이미 내 저널에 있는 것은 그대로 남습니다.

browser.copy.isleftoutstopleaving = { $value1 } 사이트는 제외되어 있습니다. 먼저 제외를 해제하세요.

browser.copy.isnolongerleftout = { $value1 } 사이트는 더 이상 제외되지 않습니다.

browser.copy.isntallowingeverywebsite = { $value1 }에서 모든 웹사이트를 허용하고 있지는 않습니다

browser.copy.leaveouthelp = bank.com 주소를 제외하면 www.bank.com, login.bank.com 같은 bank.com의 모든 사이트와 페이지가 제외되며, 다른 페이지 안에 있을 때도 제외됩니다. 제외한 페이지 안에 표시되는 다른 사이트는 함께 제외하지 않으면 여전히 공유됩니다.

browser.copy.leaveoutneedsaccess = 사이트를 제외하려면 solstone 앱의 설정에서 손쉬운 사용을 허용하세요.

browser.copy.leaveoutnote = { $scope ->
   *[exact] 제외하면 { $host } 사이트에 적용됩니다. 그 페이지 안에 표시되는 다른 사이트는 여전히 공유됩니다.
    [whole] 제외하면 { $host }의 모든 사이트와 페이지에 적용됩니다. 그 안에 표시되는 다른 사이트는 여전히 공유됩니다.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host } 사이트를 제외했습니다. 그 페이지 안에 표시되는 다른 사이트는 여전히 공유됩니다.
    [whole] { $host }의 모든 사이트와 페이지를 제외했습니다. 그 안에 표시되는 다른 사이트는 여전히 공유됩니다.
}

browser.copy.leftoutsummary = { $count ->
   *[other] 사이트 { $count }개 제외됨
}

browser.copy.linuxcantreach = { $place ->
   *[computer] 이 컴퓨터에서 solstone 앱을 시작하세요. 이미 실행 중이면 { $doctor } 명령으로 무엇이 잘못되었는지 확인할 수 있습니다.
    [iphone] 이 iphone에서 solstone 앱을 시작하세요. 이미 실행 중이면 { $doctor } 명령으로 무엇이 잘못되었는지 확인할 수 있습니다.
    [ipad] 이 ipad에서 solstone 앱을 시작하세요. 이미 실행 중이면 { $doctor } 명령으로 무엇이 잘못되었는지 확인할 수 있습니다.
}

browser.copy.linuxintakeoff = { $cmd } 명령으로 다시 켜세요.

browser.copy.linuxstep1intake = { $cmd } 명령으로 켜세요.

browser.copy.linuxupdate = { $place ->
   *[computer] 이 확장 프로그램에는 이 컴퓨터에 있는 solstone 앱의 더 새로운 버전이 필요합니다. 새 버전을 설치하려면 { $cmd } 명령을 실행하세요.
    [iphone] 이 확장 프로그램에는 이 iphone에 있는 solstone 앱의 더 새로운 버전이 필요합니다. 새 버전을 설치하려면 { $cmd } 명령을 실행하세요.
    [ipad] 이 확장 프로그램에는 이 ipad에 있는 solstone 앱의 더 새로운 버전이 필요합니다. 새 버전을 설치하려면 { $cmd } 명령을 실행하세요.
}

browser.copy.nowallowseverywebsiteevery = 이제 { $value1 }에서 모든 웹사이트를 허용합니다. 제외한 사이트를 빼고 모든 사이트가 켜져 있습니다.

browser.copy.onlythesitesalreadyallows = { $value1 }에서 이미 허용하는 사이트만 켜져 있습니다.

browser.copy.permissionschanged = { $browser ->
    [firefox] 저장하는 동안 Firefox의 권한이 변경되었습니다. 다시 시도하세요.
    [edge] 저장하는 동안 Edge의 권한이 변경되었습니다. 다시 시도하세요.
    [chrome] 저장하는 동안 Chrome의 권한이 변경되었습니다. 다시 시도하세요.
    [safari] 저장하는 동안 Safari의 권한이 변경되었습니다. 다시 시도하세요.
   *[other] 저장하는 동안 브라우저의 권한이 변경되었습니다. 다시 시도하세요.
}

browser.copy.privatenote = { $surface ->
   *[desktop] 이 확장 프로그램은 비공개 브라우징에서 아무것도 받지 않습니다.
    [mobile] 이 확장 프로그램은 개인정보 보호 브라우징에서 아무것도 받지 않습니다.
}

browser.copy.privatestate = { $surface ->
   *[desktop] 시크릿 창
    [mobile] 개인정보 보호 브라우징
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox는 이 페이지에서 확장 프로그램이 작동하도록 허용하지 않습니다
    [edge] Edge는 이 페이지에서 확장 프로그램이 작동하도록 허용하지 않습니다
    [chrome] Chrome은 이 페이지에서 확장 프로그램이 작동하도록 허용하지 않습니다
    [safari] Safari는 이 페이지에서 확장 프로그램이 작동하도록 허용하지 않습니다
   *[other] 브라우저는 이 페이지에서 확장 프로그램이 작동하도록 허용하지 않습니다
}

browser.copy.returnnote = 이 페이지로 돌아오면 다시 확인합니다.

browser.copy.sharegoesin = { $arg1 } 이제 그곳에서 공유하는 것은 내 저널에 들어갑니다.

browser.copy.sharegoesinnow = { $arg1 } 이제 그곳에서 공유하는 것은 내 저널에 들어갑니다.

browser.copy.sharingallcount = { $count ->
   *[other] 사이트 { $count }개 제외됨
}

browser.copy.sharingevery = 모든 사이트

browser.copy.sheettitle = { $scope ->
   *[exact] { $host } 사이트를 추가하시겠습니까?
    [whole] { $host }의 모든 사이트와 페이지를 추가하시겠습니까?
}

browser.copy.sownsettingsdont = { $value1 } 자체 설정에는 제외한 사이트가 표시되지 않습니다. 제외한 사이트는 solstone의 자체 목록에 있습니다.

browser.copy.step1cantreach = { $place ->
   *[computer] solstone 확장 프로그램은 이 컴퓨터의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 이 컴퓨터에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요. solstone 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
    [iphone] solstone 확장 프로그램은 이 iphone의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 이 iphone에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요. solstone 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
    [ipad] solstone 확장 프로그램은 이 ipad의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 이 ipad에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요. solstone 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
}

browser.copy.step1intakeoff = solstone 앱 설정의 소스에서 켜세요. 이 페이지는 저절로 다음으로 넘어갑니다.

browser.copy.step1notpaired = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱을 내 저널과 페어링하세요. 페어링되면 이 페이지는 저절로 다음으로 넘어갑니다.
    [iphone] 이 iphone의 solstone 앱을 내 저널과 페어링하고 내 저널의 표식을 확인하세요. 확인을 마치면 이 페이지는 저절로 다음으로 넘어갑니다.
    [ipad] 이 ipad의 solstone 앱을 내 저널과 페어링하고 내 저널의 표식을 확인하세요. 확인을 마치면 이 페이지는 저절로 다음으로 넘어갑니다.
}

browser.copy.step1openapp = { $place ->
   *[computer] solstone 확장 프로그램은 이 컴퓨터의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 계속하려면 solstone 앱을 여세요. 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
    [iphone] solstone 확장 프로그램은 이 iphone의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 지금 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도하며, 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
    [ipad] solstone 확장 프로그램은 이 ipad의 solstone 앱과 함께 작동하며, 앱이 없으면 아무것도 받지 않습니다. 지금 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도하며, 앱이 응답하면 이 페이지는 저절로 다음으로 넘어갑니다.
}

browser.copy.step2pending = 위 단계를 마친 다음 이 내용에 동의하게 됩니다.

browser.copy.step3desktop =
    { $browser ->
        [firefox] 공유할 사이트를 열고, 브라우저의 도구 모음이나 확장 기능 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Firefox가 허용할지 묻습니다.
        [edge] 공유할 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Edge가 허용할지 묻습니다.
        [chrome] 공유할 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Chrome이 허용할지 묻습니다.
        [safari] 공유할 사이트를 열고, 브라우저의 도구 막대나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Safari가 허용할지 묻습니다.
       *[other] 공유할 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. 브라우저가 허용할지 묻습니다.
    }

browser.copy.step3ipad = 공유할 사이트를 열고, Safari 주소 표시줄의 확장 프로그램 버튼에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Safari가 허용할지 묻습니다.

browser.copy.step3iphone = 공유할 사이트를 열고, Safari의 페이지 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요. Safari가 허용할지 묻습니다.

browser.copy.stepextensionsleft = 왼쪽의 확장 프로그램 아래에서 solstone을 선택하세요.

browser.copy.stepforother = "다른 웹사이트" 항목을 허용으로 설정하세요.

browser.copy.stepotherwebsites = "다른 웹사이트" 항목을 허용으로 설정하세요.

browser.copy.stepsafariwebsites = Safari에서 Safari › 설정을 선택한 다음 웹사이트를 선택하세요.

browser.copy.stepsettingsapps = 설정에서 앱, Safari, 확장 프로그램, solstone을 차례로 여세요.

browser.copy.stillallowseverywebsite = { $value1 }에서 여전히 모든 웹사이트를 허용합니다.

browser.copy.stillisntallowingevery = { $value1 }에서 여전히 모든 웹사이트를 허용하고 있지는 않습니다.

browser.copy.thesolstoneextensionleavesit = solstone 확장 프로그램이 이 사이트를 제외합니다. solstone 앱은 화면에 있는 { $value1 } 창을 확인하지 않습니다.

browser.copy.truncation = 이 사이트에서 공유한 것 중 일부가 너무 길어 보관하지 못했습니다

browser.copy.tryagain = 다시 시도

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] Safari의 웹사이트 설정에서 거부로 설정되어 있으면 이 사이트를 받지 않습니다.
    [safari-mobile] 설정의 앱 › Safari › 확장 프로그램 › solstone에서 거부로 설정되어 있으면 이 사이트를 받지 않습니다.
}

browser.copy.unknownstate = 이 확장 프로그램이 이 페이지에 접근할 수 없습니다

browser.copy.warm1 = solstone에 오신 것을 환영합니다.

browser.copy.warm2 = solstone 앱은 앱에 공유한 것을 받고, 그 모두가 내 저널에 들어갑니다.

browser.copy.warm3 = 내 저널은 언제나 비공개이며, 오직 나만의 것입니다.

browser.extension.addingsitecoversevery = 사이트를 추가하면 그 아래의 모든 사이트와 페이지가 포함됩니다.

browser.extension.clearedextensionsstorage = 이 확장 프로그램의 저장 데이터를 지웠기 때문에 확장 프로그램이 일시 중지되었으며, 제외했던 사이트도 더 이상 제외되지 않습니다. 재개하면 Safari에서 허용하는 모든 사이트가 내 저널에 들어갑니다.

browser.extension.clearedextensionsstorage2 = 이 확장 프로그램의 저장 데이터를 지웠기 때문에 확장 프로그램이 일시 중지되었습니다. 재개하면 solstone 앱에서 제외한 사이트를 빼고 Safari에서 허용하는 모든 사이트가 내 저널에 들어갑니다.

browser.extension.enterwebsiteaddresslike = bank.com 같은 웹사이트 주소를 입력하세요.

browser.extension.everysiteoffexcept = 하나씩 추가한 사이트를 빼고 모든 사이트가 꺼져 있습니다.

browser.extension.everysiteoffincluding = 하나씩 추가한 사이트를 포함해 모든 사이트가 꺼져 있습니다. 다시 공유하려면 사이트를 추가하세요.

browser.extension.everywebsiteincludingones = 브라우저에서 허용하면, 나중에 방문하는 웹사이트를 포함해 모든 웹사이트를 공유합니다. 사이트를 제외할 수 있습니다.

browser.extension.extensiontakesnothingfrom = 이 확장 프로그램은 시크릿 창에서 아무것도 받지 않습니다.

browser.extension.extensiontakesonlysites = 이 확장 프로그램은 추가한 사이트만 받으며, 그 모두가 내 저널에 들어갑니다.

browser.extension.onlysitesallowopen = 허용한 사이트만 공유합니다. 사이트를 열고, 브라우저의 도구 모음이나 확장 프로그램 메뉴에서 solstone을 연 다음 이 사이트 추가를 선택하세요.

browser.extension.onlysitessafarialready = Safari에서 이미 허용하는 사이트만 켜져 있습니다. 모든 사이트를 공유하려면:

browser.extension.safaristillisnt = Safari에서 여전히 모든 웹사이트를 허용하고 있지는 않습니다. "모든 웹사이트"(또는 "기타 웹사이트")를 허용으로 설정하세요.

browser.extension.safaristillisnt2 = Safari에서 여전히 모든 웹사이트를 허용하고 있지는 않습니다. "다른 웹사이트" 항목을 허용으로 설정하세요.

browser.extension.setallwebsitesother = "모든 웹사이트"(또는 "기타 웹사이트")를 허용으로 설정하세요.

browser.extension.shareall = 전체 공유

browser.extension.sharethemtoo = 그 사이트도 공유

browser.extension.sharingeverysiteincludes = 모든 사이트를 공유하면 메일 및 채팅 사이트의 메시지와 입력했지만 보내지 않은 글이 포함되며, 그 모두가 내 저널에 들어갑니다.

browser.extension.sitesetdenythere = 그곳에서 거부로 설정한 사이트는 계속 꺼져 있습니다.

browser.extension.solstoneextensionleavesout = solstone 확장 프로그램이 이 사이트를 제외합니다. solstone 앱은 손쉬운 사용 권한을 받을 때까지 웹사이트를 제외할 수 없습니다.

browser.extension.stopsharingeverysite = 모든 사이트 공유 중지

browser.extension.stopsharingeverysite2 = 모든 사이트 공유를 중지하려면 설정의 앱 › Safari › 확장 프로그램 › solstone에서 "모든 웹사이트"(또는 "기타 웹사이트")를 묻기로 설정하세요.

browser.extension.stopsharingeverysite3 = 모든 사이트 공유를 중지하려면 Safari의 웹사이트 설정에서 "다른 웹사이트" 항목을 묻기로 설정하세요.

browser.failure.raw = 문제가 발생했습니다: { $raw }

browser.labels.onnow = 지금 켜짐

browser.labels.opensettings = 설정 열기

browser.labels.updatenow = 지금 업데이트

browser.manifest.description = 허용한 사이트에서 solstone 확장 프로그램은 페이지 텍스트, 주소, 대략적인 레이아웃을 받으며, 그 모두가 내 저널에 들어갑니다.

browser.manifest.safaridescription = 허용한 사이트에서 페이지 텍스트, 주소, 대략적인 레이아웃을 받으며, 그 모두가 내 저널에 들어갑니다.

browser.options.addasite = 사이트 추가

browser.options.addsitesoneat = 사이트를 하나씩 추가

browser.options.agreeaddsitesone = 동의하고 사이트를 하나씩 추가

browser.options.agreegoon = 동의하고 계속

browser.options.agreeshareeverysite = 동의하고 모든 사이트 공유

browser.options.choosefirst = 첫 사이트 선택

browser.options.documenttitle = solstone 설정

browser.options.keepmysites = 내 사이트 유지

browser.options.leaveout = 제외

browser.options.leaveoutasite = 사이트 제외

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] 이 컴퓨터에서 solstone 앱을 찾는 중…
    [iphone] 이 iphone에서 solstone 앱을 찾는 중…
    [ipad] 이 ipad에서 solstone 앱을 찾는 중…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = 일시 중지

browser.options.pauseheading = solstone 앱과 함께 일시 중지

browser.options.pausehelp = 켜짐: 이 컴퓨터의 solstone 앱이 일시 중지되면 이 확장 프로그램도 일시 중지됩니다. 꺼짐: solstone 앱을 일시 중지해도 이 확장 프로그램은 공유한 사이트를 계속 받으며, 그 모두가 내 저널에 들어갑니다.

browser.options.pauselabel = solstone 앱이 일시 중지되면 이 확장 프로그램도 일시 중지

browser.options.placeholder = mail.google.com

browser.options.readagain = 다시 읽기

browser.options.remove = 제거

browser.options.shareeverysite = 모든 사이트 공유

browser.options.siterowaria = { $action ->
   *[remove] { $host } 제거
    [include] { $host } 다시 포함
}

browser.options.stopleavingout = 제외 해제

browser.options.takesin = solstone 확장 프로그램이 받는 것

browser.options.version = v{ $version }

browser.options.whatyoushare = 공유하는 것

browser.options.whichsitesdowant = 어떤 사이트를 내 저널에 넣으시겠습니까?

browser.options.yoursites = 내 사이트

browser.page.markerstate = { $phase ->
   *[on] 켜짐
    [paused] 일시 중지됨
}

browser.popup.about = 정보

browser.popup.added = 추가됨

browser.popup.addedidle = 추가됨. 탭을 열거나 새로 고치세요

browser.popup.attentionheading = 확인이 필요한 사이트

browser.popup.cantadd = 이 페이지는 추가할 수 없습니다

browser.popup.copybutton = { $phase ->
   *[copy] 복사
    [copied] 복사됨
}

browser.popup.copyfailed = 복사하지 못했습니다. 텍스트를 선택한 다음 복사하세요.

browser.popup.included = 포함됨

browser.popup.leaveoutthis = 이 사이트 제외

browser.popup.leftout = 제외됨

browser.popup.manage = 관리 ›

browser.popup.notadded = 추가되지 않음

browser.popup.nottakenin = 지금은 받지 않음

browser.popup.pauseall = { $phase ->
   *[running] 모두 일시 중지
    [paused] 재개
}

browser.popup.reloadtab = 시작하려면 이 탭을 새로 고치세요

browser.popup.removehost = { $arg1 } 제거

browser.popup.removethis = 이 사이트 제거

browser.popup.settings = 설정 ›

browser.popup.sharing = 공유 중

browser.popup.sitecountallon = { $count ->
   *[other] 사이트 { $count }개, 모두 켜짐
}

browser.popup.sitecountallpaused = { $count ->
   *[other] 사이트 { $count }개, 모두 일시 중지됨
}

browser.popup.sitecountmixed = { $count ->
   *[other] 사이트 { $count }개, { $on }개 켜짐
}

browser.popup.sitecountonly = { $count ->
   *[other] 사이트 { $count }개
}

browser.popup.stopleavinghostout = { $value1 } 제외 해제

browser.popup.stopleavingsiteout = 이 사이트 제외 해제

browser.popup.thispage = 이 페이지

browser.popup.whattakes = 받는 것

browser.status.apppausedheadline = { $surface ->
   *[desktop] solstone 앱이 일시 중지되었습니다
    [mobile] solstone 앱에서 Safari가 일시 중지되었습니다
}

browser.status.apppausednote = { $place ->
   *[computer] 이 컴퓨터에서 solstone 앱이 일시 중지되었습니다
    [iphone] 이 iphone에서 solstone 앱이 일시 중지되었습니다
    [ipad] 이 ipad에서 solstone 앱이 일시 중지되었습니다
}

browser.status.apppausedreason = { $surface ->
   *[desktop] 일시 중지해도 이미 받은 것은 보류되지 않습니다. solstone 앱에서 재개하세요.
    [mobile] 일시 중지해도 이미 받은 것은 보류되지 않습니다. solstone 앱에서 Safari를 재개하세요.
}

browser.status.cantreach = solstone 앱에 연결할 수 없습니다

browser.status.cantreachanswering = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱이 응답하지 않습니다. 계속하려면 앱을 여세요.
    [iphone] 지금 이 iphone의 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도합니다.
    [ipad] 지금 이 ipad의 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도합니다.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] solstone 확장 프로그램은 이 컴퓨터의 solstone 앱과 함께 작동합니다. 이 컴퓨터에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요.
    [iphone] solstone 확장 프로그램은 이 iphone의 solstone 앱과 함께 작동합니다. 이 iphone에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요.
    [ipad] solstone 확장 프로그램은 이 ipad의 solstone 앱과 함께 작동합니다. 이 ipad에 아직 solstone 앱이 없으면 { $site }에서 다운로드하세요.
}

browser.status.cantreachreopen = { $place ->
   *[computer] 이 컴퓨터에서 solstone 앱을 여세요. 이미 열려 있으면 앱 설정의 소스를 확인하세요.
    [iphone] 지금 이 iphone의 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도합니다.
    [ipad] 지금 이 ipad의 solstone 앱이 응답하지 않습니다. 이 확장 프로그램이 스스로 다시 시도합니다.
}

browser.status.changingsites = 사이트 변경 중

browser.status.connecting = solstone 앱에 연결 중

browser.status.fencednotgranted = { $surface ->
   *[default] 목록에 있는 사이트 중 이 브라우저에서 개별 권한이 있는 곳이 아직 없습니다. 브라우저 설정에서 허용하거나, 공유할 새 사이트를 열고 이 사이트 추가를 선택하세요.
    [safari-mobile] 목록에 있는 사이트 중 이 브라우저에서 개별 권한이 있는 곳이 아직 없습니다. 설정의 앱 › Safari › 확장 프로그램 › solstone에서 허용하거나, 공유할 새 사이트를 열고 이 사이트 추가를 선택하세요.
}

browser.status.finishsetup = 초기 설정 마치기

browser.status.foundsolstoneapp = solstone 앱을 찾았습니다

browser.status.foundsolstoneapps = solstone 앱을 찾았습니다. 지금은 일시 중지되어 있습니다.

browser.status.getapp = solstone 앱 다운로드

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] 지금 열려 있는 내 사이트가 없습니다.
    [all] 공유하는 웹사이트 중 지금 열려 있는 것이 없습니다.
}

browser.status.intakeheld = { $place ->
   *[computer] 지금은 이 컴퓨터의 solstone 앱이 새 페이지를 받지 않습니다.
    [iphone] 지금은 이 iphone의 solstone 앱이 새 페이지를 받지 않습니다.
    [ipad] 지금은 이 ipad의 solstone 앱이 새 페이지를 받지 않습니다.
}

browser.status.keptfornow = { $place ->
   *[computer] 지금은 이 컴퓨터에 보관 중
    [iphone] 지금은 이 iphone에 보관 중
    [ipad] 지금은 이 ipad에 보관 중
}

browser.status.keptfornowreason = { $place ->
   *[computer] 이 브라우저에서 공유하는 것은 지금은 이 컴퓨터에 보관됩니다. 자세한 내용은 solstone 앱에 있습니다.
    [iphone] 이 브라우저에서 공유하는 것은 지금은 이 iphone에 보관됩니다. 자세한 내용은 solstone 앱에 있습니다.
    [ipad] 이 브라우저에서 공유하는 것은 지금은 이 ipad에 보관됩니다. 자세한 내용은 solstone 앱에 있습니다.
}

browser.status.keptwaiting = { $place ->
   *[computer] 이 컴퓨터에 보관 중이며, 내 저널에 들어가기를 기다리고 있습니다
    [iphone] 이 iphone에 보관 중이며, 내 저널에 들어가기를 기다리고 있습니다
    [ipad] 이 ipad에 보관 중이며, 내 저널에 들어가기를 기다리고 있습니다
}

browser.status.lastpages = 마지막 페이지가 내 저널에 도착했습니다

browser.status.lostbrowsers = 브라우저에서 공유한 것 중 일부를 보관하지 못해 내 저널에 들어가지 않습니다. 자세한 내용은 solstone 앱에 있습니다.

browser.status.lostthis = 이 브라우저에서 공유한 것 중 일부를 보관하지 못해 내 저널에 들어가지 않습니다.

browser.status.noroom = 지금은 더 받을 공간이 없습니다

browser.status.nosites = 아직 사이트 없음

browser.status.nothingfrombrowser = 이 브라우저에서 새로 받는 것이 없습니다

browser.status.nothingnew = 새로 받는 것이 없습니다

browser.status.nothingrightnow = 지금은 새로 받는 것이 없습니다

browser.status.nothingwaiting = 내 저널에 들어가기를 기다리는 것이 없습니다

browser.status.notpaired = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱을 내 저널과 페어링한 다음 여기로 돌아오세요.
    [iphone] 이 iphone의 solstone 앱을 내 저널과 페어링하고 내 저널의 표식을 확인한 다음 여기로 돌아오세요.
    [ipad] 이 ipad의 solstone 앱을 내 저널과 페어링하고 내 저널의 표식을 확인한 다음 여기로 돌아오세요.
}

browser.status.notpairedheadline = solstone 앱이 아직 페어링되지 않았습니다

browser.status.notreaching = 내 저널에 도착하지 않음

browser.status.nowordyet = 내 저널에 도착하고 있는지 아직 알 수 없습니다

browser.status.openandadd = 공유할 사이트를 열고 이 사이트 추가를 선택하세요.

browser.status.pagesoff = solstone 앱에서 브라우저 페이지가 꺼져 있습니다

browser.status.pausedhere = 이 브라우저에서 일시 중지됨

browser.status.pausedoesnthold = 일시 중지해도 이미 받은 것은 보류되지 않습니다.

browser.status.pressure = 이 브라우저에서 공유한 것은 solstone 앱이 받기를 기다리고 있습니다. 공간이 생기면 새 페이지를 다시 받습니다.

browser.status.reaching = 내 저널에 도착하는 중

browser.status.readthenchoose = solstone 확장 프로그램이 받는 것을 읽은 다음 첫 사이트를 선택하세요.

browser.status.sitesneedattention = { $count ->
   *[other] 사이트 { $count }개 확인 필요
}

browser.status.somecouldnt = 일부 페이지를 보관하지 못했습니다

browser.status.stopleavinghostout = { $value1 } 제외 해제

browser.status.storefull =
    { $place ->
       *[computer] 브라우저에서 공유하는 것을 이 컴퓨터에 두는 공간이 가득 찼습니다. 공간이 생기면 새 페이지를 다시 받습니다. 자세한 내용은 solstone 앱에 있습니다.
        [iphone] 이 iphone에서 Safari 페이지를 두는 공간이 가득 찼습니다. 공간을 확보하려면 solstone 앱을 여세요.
        [ipad] 이 ipad에서 Safari 페이지를 두는 공간이 가득 찼습니다. 공간을 확보하려면 solstone 앱을 여세요.
    }

browser.status.turnpageson = solstone 앱 설정의 소스에서 브라우저 페이지를 다시 켜세요.

browser.status.unavailable = 상태를 확인할 수 없음

browser.status.unavailablereason = 지금은 solstone 확장 프로그램이 상태를 표시할 수 없습니다.

browser.status.untilanswers = 앱이 응답할 때까지 아무것도 받지 않습니다

browser.status.untilpaired = 페어링될 때까지 아무것도 받지 않습니다

browser.status.untilroom = 공간이 생길 때까지 새로 받는 것이 없습니다

browser.status.untilsaved = 변경 사항이 저장될 때까지 새로 받는 것이 없습니다

browser.status.untilupdated = 업데이트될 때까지 새로 받는 것이 없습니다

browser.status.untilyouadd = 사이트를 추가할 때까지 아무것도 받지 않습니다

browser.status.untilyoudo = 설정을 마칠 때까지 아무것도 받지 않습니다

browser.status.updateapp = { $place ->
   *[computer] 이 확장 프로그램에는 이 컴퓨터에 있는 solstone 앱의 더 새로운 버전이 필요합니다. solstone 앱 설정의 업데이트를 확인하세요.
    [iphone] 이 iphone의 solstone 앱을 업데이트하세요.
    [ipad] 이 ipad의 solstone 앱을 업데이트하세요.
}

browser.status.updateappheadline = solstone 앱을 업데이트하세요

browser.status.updatechecking = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. 지금 { $browser }에서 새 버전을 확인하고 있습니다.
    [iphone] 이 iphone의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. 지금 { $browser }에서 새 버전을 확인하고 있습니다.
    [ipad] 이 ipad의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. 지금 { $browser }에서 새 버전을 확인하고 있습니다.
}

browser.status.updateextension = solstone 확장 프로그램을 업데이트하세요

browser.status.updatefirefoxmanual = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Firefox에서 확장 기능 및 테마를 연 다음 톱니바퀴 메뉴에서 업데이트 확인을 선택하세요.
    [iphone] 이 iphone의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Firefox에서 확장 기능 및 테마를 연 다음 톱니바퀴 메뉴에서 업데이트 확인을 선택하세요.
    [ipad] 이 ipad의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Firefox에서 확장 기능 및 테마를 연 다음 톱니바퀴 메뉴에서 업데이트 확인을 선택하세요.
}

browser.status.updatepending = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. { $browser }에서 아직 새 버전을 찾지 못했으며, 스스로 다시 확인합니다.
    [iphone] 이 iphone의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. { $browser }에서 아직 새 버전을 찾지 못했으며, 스스로 다시 확인합니다.
    [ipad] 이 ipad의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. { $browser }에서 아직 새 버전을 찾지 못했으며, 스스로 다시 확인합니다.
}

browser.status.updateready = 업데이트가 준비되었습니다.

browser.status.updatesafarimanual = { $place ->
   *[computer] 이 컴퓨터의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Safari에서는 확장 프로그램이 solstone 앱에 포함되어 있으므로 solstone 앱을 업데이트하세요.
    [iphone] 이 iphone의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Safari에서는 확장 프로그램이 solstone 앱에 포함되어 있으므로 solstone 앱을 업데이트하세요.
    [ipad] 이 ipad의 solstone 앱에는 이 확장 프로그램의 더 새로운 버전이 필요합니다. Safari에서는 확장 프로그램이 solstone 앱에 포함되어 있으므로 solstone 앱을 업데이트하세요.
}

browser.status.waitedweek = { $place ->
   *[computer] 브라우저의 일부 페이지가 일주일 넘게 내 저널에 들어가기를 기다리고 있습니다. 여전히 이 컴퓨터에 보관되어 있습니다. 자세한 내용은 solstone 앱에 있습니다.
    [iphone] Safari의 일부 페이지가 일주일 넘게 내 저널에 들어가기를 기다리고 있습니다. 여전히 이 iphone에 보관되어 있습니다. 확인하려면 solstone 앱을 여세요.
    [ipad] Safari의 일부 페이지가 일주일 넘게 내 저널에 들어가기를 기다리고 있습니다. 여전히 이 ipad에 보관되어 있습니다. 확인하려면 solstone 앱을 여세요.
}

browser.status.waitedweekheadline = 일부 페이지가 일주일 넘게 기다리고 있습니다

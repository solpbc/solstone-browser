browser.about.block = tiện ích mở rộng solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
   *[other] { $count } ngày trước
}

browser.about.extensionversion = tiện ích mở rộng solstone { $value1 }

browser.about.hoursago = { $count ->
   *[other] { $count } giờ trước
}

browser.about.journalunknown = chưa rõ phiên bản nhật ký

browser.about.justnow = vừa xong

browser.about.lastseen = { $space }· lần cuối kết nối { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
   *[other] { $count } phút trước
}

browser.brand.name = solstone

browser.chrome.addthissite = thêm trang web này

browser.chrome.dismiss = bỏ qua

browser.chrome.inyourbrowser = trong trình duyệt

browser.chrome.itgoesto = nơi gửi tới

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] để đưa một trang web vào, đặt thành Cho phép trong cài đặt trang web của Safari cho solstone.
    [safari-mobile] để đưa một trang web vào, đặt thành Cho phép trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] trang web đặt thành Từ chối trong cài đặt trang web của Safari sẽ vẫn tắt.
    [safari-mobile] trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone, trang web đặt thành Từ chối sẽ vẫn tắt.
}

browser.copy.addblockedbelow = Safari không hỏi về { $arg1 } khi đang cho phép { $under }. để thêm { $arg3 }, đặt thành Cho phép trong cài đặt trang web của Safari.

browser.copy.adddenied = đã từ chối quyền. chưa thêm gì.

browser.copy.added = { $scope ->
   *[exact] đã thêm { $host }.
    [whole] đã thêm tất cả trang web và trang của { $host }.
}

browser.copy.addedjoined = { $scope ->
   *[exact] đã thêm { $host }.
    [whole] đã thêm tất cả trang web và trang của { $host }.
}

browser.copy.addhelp = thêm bank.com sẽ chia sẻ tất cả trang web và trang của bank.com, như www.bank.com và login.bank.com. để chỉ chia sẻ một phần, thêm địa chỉ đó, như mail.google.com.

browser.copy.addhelpjoined = { $browser ->
    [firefox] trang web bạn cho phép trong cài đặt riêng của Firefox cũng được bật.
    [edge] trang web bạn cho phép trong cài đặt riêng của Edge cũng được bật.
    [chrome] trang web bạn cho phép trong cài đặt riêng của Chrome cũng được bật.
    [safari] trang web bạn cho phép trong cài đặt riêng của Safari cũng được bật.
   *[other] trang web bạn cho phép trong cài đặt riêng của trình duyệt cũng được bật.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] trang web bạn cho phép trong cài đặt riêng của Firefox cũng được thêm vào đây.
    [edge] trang web bạn cho phép trong cài đặt riêng của Edge cũng được thêm vào đây.
    [chrome] trang web bạn cho phép trong cài đặt riêng của Chrome cũng được thêm vào đây.
    [safari] trang web bạn cho phép trong cài đặt riêng của Safari cũng được thêm vào đây.
   *[other] trang web bạn cho phép trong cài đặt riêng của trình duyệt cũng được thêm vào đây.
}

browser.copy.addnotnow = hiện không thêm được trang web. trạng thái bên trên cho biết lý do.

browser.copy.allowin = { $browser ->
    [firefox] cho phép trong Firefox
    [edge] cho phép trong Edge
    [chrome] cho phép trong Chrome
    [safari] cho phép trong Safari
   *[other] cho phép trong trình duyệt của bạn
}

browser.copy.allowsallofbutthe = { $value1 } đang cho phép toàn bộ { $value2 }, nhưng tiện ích mở rộng solstone chỉ nhận phần bạn đã thêm. nếu chia sẻ toàn bộ, nội dung có thể gồm tin nhắn trên trang email, trang trò chuyện và những từ bạn đã gõ nhưng chưa gửi, và tất cả đi vào nhật ký của bạn.

browser.copy.allowseverywebsitesoevery = { $value1 } đang cho phép mọi trang web nên mọi trang web đều đang bật, trừ những trang bạn không đưa vào.

browser.copy.allowsmoreofsomesites = { $value1 } đang cho phép nhiều hơn những phần bạn đã thêm ở một số trang web, như { $value2 }, nhưng tiện ích mở rộng solstone chỉ nhận phần bạn đã thêm. nếu chia sẻ toàn bộ, nội dung có thể gồm tin nhắn trên trang email, trang trò chuyện và những từ bạn đã gõ nhưng chưa gửi, và tất cả đi vào nhật ký của bạn.

browser.copy.allowsmorethanyoursites = { $value1 } đang cho phép nhiều hơn các trang web bạn đã chọn. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } đang cho phép tiện ích mở rộng solstone trên mọi trang web, nhưng tiện ích chỉ nhận các trang bạn đã thêm. nếu chia sẻ mọi trang web, nội dung sẽ gồm tin nhắn trên trang email, trang trò chuyện và những từ bạn đã gõ nhưng chưa gửi, và tất cả đi vào nhật ký của bạn.

browser.copy.allowsthesolstoneextensionon2 = { $value1 } đang cho phép tiện ích mở rộng solstone trên những trang web bạn chưa thêm, như { $value2 }, nhưng tiện ích chỉ nhận các trang bạn đã thêm. nếu chia sẻ những trang đó, nội dung có thể gồm tin nhắn trên trang email, trang trò chuyện và những từ bạn đã gõ nhưng chưa gửi, và tất cả đi vào nhật ký của bạn.

browser.copy.allsitesandpagesare = đã đưa tất cả trang web và trang của { $value1 } vào lại.

browser.copy.alreadyallowseverywebsiteso = { $value1 } đã cho phép mọi trang web, nên đồng ý sẽ chia sẻ mọi trang web. để chọn từng trang web, đổi thiết lập đó trong { $value2 } trước.

browser.copy.appleftoutaway = ứng dụng solstone cũng không đưa trang này vào.

browser.copy.appleftoutsiteson = không đưa vào nhật ký của bạn, kể cả cửa sổ trình duyệt này trên màn hình và trong hoạt động.

browser.copy.appleftoutunreadable = tiện ích mở rộng solstone không đưa trang này vào. ứng dụng solstone hiện không đọc được địa chỉ trang của { $value1 }, nên { $value1 } tạm thời không nằm trong phần ứng dụng nhận từ màn hình cho đến khi đọc được lại.

browser.copy.apponlyleftout = ứng dụng solstone không đưa vào

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] trình duyệt của bạn
}

browser.copy.checkagain = kiểm tra lại

browser.copy.checking = { $browser ->
    [firefox] đang kiểm tra Firefox…
    [edge] đang kiểm tra Edge…
    [chrome] đang kiểm tra Chrome…
    [safari] đang kiểm tra Safari…
   *[other] đang kiểm tra trình duyệt…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] không kiểm tra được quyền của Firefox. thử lại.
    [edge] không kiểm tra được quyền của Edge. thử lại.
    [chrome] không kiểm tra được quyền của Chrome. thử lại.
    [safari] không kiểm tra được quyền của Safari. thử lại.
   *[other] không kiểm tra được quyền của trình duyệt. thử lại.
}

browser.copy.couldntstart = không bắt đầu được trên các trang web của bạn

browser.copy.declineddesktop = { $browser ->
    [firefox] đã từ chối quyền. chỉ các trang web Firefox đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".
    [edge] đã từ chối quyền. chỉ các trang web Edge đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".
    [chrome] đã từ chối quyền. chỉ các trang web Chrome đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".
    [safari] đã từ chối quyền. chỉ các trang web Safari đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".
   *[other] đã từ chối quyền. chỉ các trang web trình duyệt đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".
}

browser.copy.declinedipad = đã từ chối quyền. chỉ các trang web Safari đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ nút tiện ích mở rộng trên thanh địa chỉ của Safari, rồi chọn "thêm trang web này".

browser.copy.declinediphone = đã từ chối quyền. chỉ các trang web Safari đã cho phép mới đang bật. để thêm trang web, mở trang đó, mở solstone từ menu trang của Safari, rồi chọn "thêm trang web này".

browser.copy.deniednote = { $surface ->
   *[safari-desktop] để đưa trang này vào, đặt thành Cho phép trong cài đặt trang web của Safari.
    [safari-mobile] để đưa trang này vào, đặt thành Cho phép trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox không cho tiện ích mở rộng này nhận các trang web sau:
    [edge] Edge không cho tiện ích mở rộng này nhận các trang web sau:
    [chrome] Chrome không cho tiện ích mở rộng này nhận các trang web sau:
    [safari] Safari đang từ chối các trang web sau nên tiện ích không nhận:
   *[other] trình duyệt không cho tiện ích mở rộng này nhận các trang web sau:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox đang từ chối trang web này
    [edge] Edge đang từ chối trang web này
    [chrome] Chrome đang từ chối trang web này
    [safari] Safari đang từ chối trang web này
   *[other] trình duyệt đang từ chối trang web này
}

browser.copy.desktopactivityon = tiện ích mở rộng solstone không nhận trang web này. hoạt động của trình duyệt này vẫn đi vào nhật ký của bạn.

browser.copy.desktopscreenon = tiện ích mở rộng solstone không nhận trang web này. màn hình của bạn vẫn đi vào nhật ký của bạn.

browser.copy.disclosure = { $place ->
   *[computer] nơi dữ liệu đi tới: không có gì rời khỏi trình duyệt này ngoài phần gửi tới ứng dụng solstone trên máy tính này. từ đó, dữ liệu đi vào nhật ký của bạn qua kết nối mà ứng dụng solstone đang dùng.
    [iphone] nơi dữ liệu đi tới: không có gì rời khỏi trình duyệt này ngoài phần gửi tới ứng dụng solstone trên iphone này. từ đó, dữ liệu đi vào nhật ký của bạn qua kết nối mà ứng dụng solstone đang dùng. tiện ích mở rộng solstone vẫn tiếp tục nhận các trang web bạn cho phép ngay cả khi ứng dụng solstone đã đóng. phần đã nhận chờ trên iphone này và đi vào nhật ký của bạn lần tiếp theo bạn mở ứng dụng solstone.
    [ipad] nơi dữ liệu đi tới: không có gì rời khỏi trình duyệt này ngoài phần gửi tới ứng dụng solstone trên ipad này. từ đó, dữ liệu đi vào nhật ký của bạn qua kết nối mà ứng dụng solstone đang dùng. tiện ích mở rộng solstone vẫn tiếp tục nhận các trang web bạn cho phép ngay cả khi ứng dụng solstone đã đóng. phần đã nhận chờ trên ipad này và đi vào nhật ký của bạn lần tiếp theo bạn mở ứng dụng solstone.
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] tạm dừng lúc nào cũng được trong tiện ích mở rộng solstone. tạm dừng ứng dụng solstone cũng tạm dừng tiện ích mở rộng này, trừ khi bạn tắt tùy chọn đó trong cài đặt. tạm dừng không ngăn những gì đã nhận trước đó đi vào nhật ký của bạn. nếu bạn gỡ một trang web, không có gì mới từ trang đó đi vào; những gì đã ở trong nhật ký của bạn vẫn còn đó.
    [mobile] tạm dừng lúc nào cũng được trong tiện ích mở rộng solstone. tạm dừng không ngăn những gì đã nhận trước đó đi vào nhật ký của bạn. nếu bạn gỡ một trang web, không có gì mới từ trang đó đi vào; những gì đã ở trong nhật ký của bạn vẫn còn đó.
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] tiện ích mở rộng solstone không nhận gì từ cửa sổ riêng tư, kể cả khi trình duyệt cho phép tiện ích chạy ở đó. điều này chỉ áp dụng cho tiện ích mở rộng này.
    [mobile] tiện ích mở rộng solstone không nhận gì từ duyệt web riêng tư, kể cả khi Safari cho phép tiện ích chạy ở đó. điều này chỉ áp dụng cho tiện ích mở rộng này.
}

browser.copy.disclosurerest = các trang web bạn cho phép trong trình duyệt chính là các trang web tiện ích mở rộng solstone nhận, và có thể là mọi trang web. trên những trang web đó, tiện ích nhận văn bản và bố cục sơ bộ của trang mỗi khi tab đang mở, và tất cả đi vào nhật ký của bạn:
    - văn bản hiển thị trên trang, văn bản khi cuộn xuống, văn bản trong tab nền, một số nhãn dành cho trình đọc màn hình và chú giải công cụ, và văn bản có trong trang nhưng không hiện ra
    - địa chỉ từng trang (bỏ phần sau dấu ? hoặc #), tiêu đề, thời điểm bạn ở trên trang, và các trang web mà liên kết trên trang trỏ tới
    - tab có ở phía trước không, cửa sổ có đang được chọn không, có đang phát âm thanh hoặc video không, ngôn ngữ của trang, tên trình duyệt, và thời gian tab đã mở
    - trên trang email hoặc trò chuyện, tin nhắn của bạn
    - một số từ bạn đã gõ nhưng chưa gửi, và bất cứ thứ gì trang web hiển thị, kể cả thông tin riêng tư như mã trong email{ $blank }không bao giờ lấy điểm ảnh. không bao giờ lấy HTML gốc. các trang web bạn không đưa vào sẽ không được nhận, nhưng các trang web khác hiện bên trong những trang đó vẫn được nhận.{ $blank }không phân tích dữ liệu sử dụng. không dữ liệu đo từ xa. không gửi gì về sol pbc. không đếm ai cả.

browser.copy.everysiteexcluded = { $count ->
   *[other] mọi trang web · { $count } trang không được đưa vào
}

browser.copy.extensionleftout = tiện ích mở rộng solstone không đưa trang này vào.

browser.copy.failadd = không thêm được trang web. thử lại.

browser.copy.failedbody = { $browser ->
    [firefox] đã xảy ra sự cố khi bật mọi trang web trong Firefox.
    [edge] đã xảy ra sự cố khi bật mọi trang web trong Edge.
    [chrome] đã xảy ra sự cố khi bật mọi trang web trong Chrome.
    [safari] đã xảy ra sự cố khi bật mọi trang web trong Safari.
   *[other] đã xảy ra sự cố khi bật mọi trang web trong trình duyệt.
}

browser.copy.failgeneric = đã xảy ra sự cố. thử lại.

browser.copy.failleftout = trang web này đang không được đưa vào. đưa trang vào lại trước.

browser.copy.failpage = không giữ được một trang từ trang web này

browser.copy.failpageretry = không giữ được một trang từ trang web này. tiện ích mở rộng sẽ thử lại khi trang thay đổi.

browser.copy.failrestartsite = không bắt đầu được trên trang web này. gỡ rồi thêm lại.

browser.copy.failsave = không lưu được. thử lại.

browser.copy.failsetupfirst = hoàn tất thiết lập ban đầu trước.

browser.copy.failsite = đã xảy ra sự cố trên trang web này

browser.copy.failsitefull = hiện không còn chỗ cho thêm nội dung từ trang web này

browser.copy.fielderror = nhập địa chỉ trang web, như mail.google.com.

browser.copy.hostalready = { $host } đã có trong danh sách của bạn.

browser.copy.hostremoved = đã gỡ { $host }. không có gì mới từ trang đó đi vào; những gì đã ở trong nhật ký của bạn vẫn còn đó.

browser.copy.isleftoutstopleaving = { $value1 } đang không được đưa vào. đưa trang vào lại trước.

browser.copy.isnolongerleftout = đã đưa { $value1 } vào lại.

browser.copy.isntallowingeverywebsite = { $value1 } chưa cho phép mọi trang web

browser.copy.leaveouthelp = khi không đưa bank.com vào, mọi trang web và trang của bank.com đều không được đưa vào, như www.bank.com và login.bank.com, kể cả bên trong một trang khác. các trang web khác hiện bên trong trang của bank.com vẫn được chia sẻ, trừ khi bạn cũng không đưa những trang đó vào.

browser.copy.leaveoutneedsaccess = để không đưa trang web vào, cấp quyền Trợ năng trong cài đặt ứng dụng solstone.

browser.copy.leaveoutnote = { $scope ->
   *[exact] không đưa vào áp dụng cho { $host }. các trang web khác hiện bên trong trang của { $host } vẫn được chia sẻ.
    [whole] không đưa vào áp dụng cho tất cả trang web và trang của { $host }. các trang web khác hiện bên trong các trang đó vẫn được chia sẻ.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] đã không đưa { $host } vào. các trang web khác hiện bên trong trang của { $host } vẫn được chia sẻ.
    [whole] tất cả trang web và trang của { $host } giờ đều không được đưa vào. các trang web khác hiện bên trong các trang đó vẫn được chia sẻ.
}

browser.copy.leftoutsummary = { $count ->
   *[other] { $count } trang web không được đưa vào
}

browser.copy.linuxcantreach = { $place ->
   *[computer] khởi chạy ứng dụng solstone trên máy tính này. nếu ứng dụng đang chạy, lệnh { $doctor } sẽ cho biết đang lỗi gì.
    [iphone] khởi chạy ứng dụng solstone trên iphone này. nếu ứng dụng đang chạy, lệnh { $doctor } sẽ cho biết đang lỗi gì.
    [ipad] khởi chạy ứng dụng solstone trên ipad này. nếu ứng dụng đang chạy, lệnh { $doctor } sẽ cho biết đang lỗi gì.
}

browser.copy.linuxintakeoff = bật lại bằng lệnh { $cmd }.

browser.copy.linuxstep1intake = bật bằng lệnh { $cmd }.

browser.copy.linuxupdate = { $place ->
   *[computer] tiện ích mở rộng này cần phiên bản mới hơn của ứng dụng solstone trên máy tính này. chạy { $cmd } để tải bản mới.
    [iphone] tiện ích mở rộng này cần phiên bản mới hơn của ứng dụng solstone trên iphone này. chạy { $cmd } để tải bản mới.
    [ipad] tiện ích mở rộng này cần phiên bản mới hơn của ứng dụng solstone trên ipad này. chạy { $cmd } để tải bản mới.
}

browser.copy.nowallowseverywebsiteevery = { $value1 } giờ đã cho phép mọi trang web. mọi trang web đều đang bật, trừ những trang bạn không đưa vào.

browser.copy.onlythesitesalreadyallows = chỉ các trang web { $value1 } đã cho phép mới đang bật.

browser.copy.permissionschanged = { $browser ->
    [firefox] quyền của Firefox đã thay đổi trong lúc lưu. thử lại.
    [edge] quyền của Edge đã thay đổi trong lúc lưu. thử lại.
    [chrome] quyền của Chrome đã thay đổi trong lúc lưu. thử lại.
    [safari] quyền của Safari đã thay đổi trong lúc lưu. thử lại.
   *[other] quyền của trình duyệt đã thay đổi trong lúc lưu. thử lại.
}

browser.copy.privatenote = { $surface ->
   *[desktop] tiện ích mở rộng này không nhận gì từ duyệt web riêng tư.
    [mobile] tiện ích mở rộng này không nhận gì từ duyệt web riêng tư.
}

browser.copy.privatestate = { $surface ->
   *[desktop] cửa sổ riêng tư
    [mobile] duyệt web riêng tư
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox không cho phép tiện ích mở rộng hoạt động trên trang này
    [edge] Edge không cho phép tiện ích mở rộng hoạt động trên trang này
    [chrome] Chrome không cho phép tiện ích mở rộng hoạt động trên trang này
    [safari] Safari không cho phép tiện ích mở rộng hoạt động trên trang này
   *[other] trình duyệt không cho phép tiện ích mở rộng hoạt động trên trang này
}

browser.copy.returnnote = trang này tự kiểm tra lại khi bạn quay lại.

browser.copy.sharegoesin = { $arg1 } những gì bạn chia sẻ ở đó giờ đi vào nhật ký của bạn.

browser.copy.sharegoesinnow = { $arg1 } những gì bạn chia sẻ ở đó giờ đi vào nhật ký của bạn.

browser.copy.sharingallcount = { $count ->
   *[other] { $count } trang web không được đưa vào
}

browser.copy.sharingevery = mọi trang web

browser.copy.sheettitle = { $scope ->
   *[exact] thêm { $host }?
    [whole] thêm tất cả trang web và trang của { $host }?
}

browser.copy.sownsettingsdont = cài đặt riêng của { $value1 } không hiện những trang web bạn không đưa vào. các trang đó nằm trong danh sách riêng của solstone.

browser.copy.step1cantreach = { $place ->
   *[computer] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên máy tính này, và không nhận gì nếu thiếu ứng dụng. nếu máy tính này chưa có ứng dụng solstone, tải tại { $site }. trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng solstone phản hồi.
    [iphone] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên iphone này, và không nhận gì nếu thiếu ứng dụng. nếu iphone này chưa có ứng dụng solstone, tải tại { $site }. trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng solstone phản hồi.
    [ipad] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên ipad này, và không nhận gì nếu thiếu ứng dụng. nếu ipad này chưa có ứng dụng solstone, tải tại { $site }. trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng solstone phản hồi.
}

browser.copy.step1intakeoff = bật trong mục nguồn của cài đặt ứng dụng solstone. trang này sẽ tự chuyển sang bước tiếp theo.

browser.copy.step1notpaired = { $place ->
   *[computer] ghép nối ứng dụng solstone trên máy tính này với nhật ký của bạn. trang này sẽ tự chuyển sang bước tiếp theo khi ghép nối xong.
    [iphone] ghép nối ứng dụng solstone trên iphone này với nhật ký của bạn và xác nhận dấu nhận biết của nhật ký. trang này sẽ tự chuyển sang bước tiếp theo khi xong.
    [ipad] ghép nối ứng dụng solstone trên ipad này với nhật ký của bạn và xác nhận dấu nhận biết của nhật ký. trang này sẽ tự chuyển sang bước tiếp theo khi xong.
}

browser.copy.step1openapp = { $place ->
   *[computer] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên máy tính này, và không nhận gì nếu thiếu ứng dụng. mở ứng dụng solstone để tiếp tục. trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng phản hồi.
    [iphone] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên iphone này, và không nhận gì nếu thiếu ứng dụng. ứng dụng solstone hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại, và trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng phản hồi.
    [ipad] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên ipad này, và không nhận gì nếu thiếu ứng dụng. ứng dụng solstone hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại, và trang này sẽ tự chuyển sang bước tiếp theo khi ứng dụng phản hồi.
}

browser.copy.step2pending = bạn sẽ đồng ý ở bước này sau khi xong bước trên.

browser.copy.step3desktop = { $browser ->
    [firefox] mở trang web bạn muốn chia sẻ, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này". Firefox sẽ hỏi để bạn cho phép.
    [edge] mở trang web bạn muốn chia sẻ, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này". Edge sẽ hỏi để bạn cho phép.
    [chrome] mở trang web bạn muốn chia sẻ, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này". Chrome sẽ hỏi để bạn cho phép.
    [safari] mở trang web bạn muốn chia sẻ, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này". Safari sẽ hỏi để bạn cho phép.
   *[other] mở trang web bạn muốn chia sẻ, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này". trình duyệt sẽ hỏi để bạn cho phép.
}

browser.copy.step3ipad = mở trang web bạn muốn chia sẻ, mở solstone từ nút tiện ích mở rộng trên thanh địa chỉ của Safari, rồi chọn "thêm trang web này". Safari sẽ hỏi để bạn cho phép.

browser.copy.step3iphone = mở trang web bạn muốn chia sẻ, mở solstone từ menu trang của Safari, rồi chọn "thêm trang web này". Safari sẽ hỏi để bạn cho phép.

browser.copy.stepextensionsleft = dưới mục Phần mở rộng ở bên trái, chọn solstone.

browser.copy.stepforother = đặt Đối với các trang web khác thành Cho phép.

browser.copy.stepotherwebsites = đặt Đối với các trang web khác thành Cho phép.

browser.copy.stepsafariwebsites = trong Safari, chọn Safari › Cài đặt, rồi chọn Trang web.

browser.copy.stepsettingsapps = trong Cài đặt, mở Ứng dụng, rồi Safari, Phần mở rộng, solstone.

browser.copy.stillallowseverywebsite = { $value1 } vẫn đang cho phép mọi trang web.

browser.copy.stillisntallowingevery = { $value1 } vẫn chưa cho phép mọi trang web.

browser.copy.thesolstoneextensionleavesit = tiện ích mở rộng solstone không đưa trang này vào. ứng dụng solstone không kiểm tra cửa sổ { $value1 } trên màn hình của bạn.

browser.copy.truncation = một phần nội dung bạn chia sẻ trên trang web này quá dài nên không giữ hết được

browser.copy.tryagain = thử lại

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] nếu đặt thành Từ chối trong cài đặt trang web của Safari, trang này sẽ không được nhận.
    [safari-mobile] nếu đặt thành Từ chối trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone, trang này sẽ không được nhận.
}

browser.copy.unknownstate = tiện ích mở rộng này không truy cập được trang này

browser.copy.warm1 = chào mừng bạn đến với solstone.

browser.copy.warm2 = ứng dụng solstone nhận những gì bạn chia sẻ với ứng dụng, và tất cả đi vào nhật ký của bạn.

browser.copy.warm3 = nhật ký của bạn luôn riêng tư, chỉ là của bạn.

browser.extension.addingsitecoversevery = thêm một trang web sẽ bao gồm tất cả trang web và trang thuộc địa chỉ đó.

browser.extension.clearedextensionsstorage = bạn đã xóa bộ nhớ của tiện ích mở rộng này nên tiện ích đang tạm dừng, và các lựa chọn không đưa trang web vào trước đây không còn hiệu lực. khi tiếp tục, mọi trang web Safari cho phép sẽ đi vào nhật ký của bạn.

browser.extension.clearedextensionsstorage2 = bạn đã xóa bộ nhớ của tiện ích mở rộng này nên tiện ích đang tạm dừng. khi tiếp tục, mọi trang web Safari cho phép sẽ đi vào nhật ký của bạn, trừ những trang bạn không đưa vào trong ứng dụng solstone.

browser.extension.enterwebsiteaddresslike = nhập địa chỉ trang web, như bank.com.

browser.extension.everysiteoffexcept = mọi trang web đều đã tắt, trừ những trang bạn đã thêm từng trang một.

browser.extension.everysiteoffincluding = mọi trang web đều đã tắt, kể cả những trang bạn đã thêm từng trang một. thêm trang web để chia sẻ lại.

browser.extension.everywebsiteincludingones = mọi trang web, kể cả trang bạn mở sau này, khi trình duyệt cho phép. bạn có thể không đưa một số trang web vào.

browser.extension.extensiontakesnothingfrom = tiện ích mở rộng này không nhận gì từ cửa sổ riêng tư.

browser.extension.extensiontakesonlysites = tiện ích mở rộng này chỉ nhận những trang web bạn đã thêm, và tất cả đi vào nhật ký của bạn.

browser.extension.onlysitesallowopen = chỉ những trang web bạn cho phép. mở trang web, mở solstone từ thanh công cụ hoặc menu tiện ích mở rộng của trình duyệt, rồi chọn "thêm trang web này".

browser.extension.onlysitessafarialready = chỉ các trang web Safari đã cho phép mới đang bật. để chia sẻ mọi trang web:

browser.extension.safaristillisnt = Safari vẫn chưa cho phép mọi trang web. đặt Tất cả trang web (hoặc Các trang web khác) thành Cho phép.

browser.extension.safaristillisnt2 = Safari vẫn chưa cho phép mọi trang web. đặt Đối với các trang web khác thành Cho phép.

browser.extension.setallwebsitesother = đặt Tất cả trang web (hoặc Các trang web khác) thành Cho phép.

browser.extension.shareall = chia sẻ tất cả

browser.extension.sharethemtoo = chia sẻ cả những trang đó

browser.extension.sharingeverysiteincludes = chia sẻ mọi trang web sẽ gồm tin nhắn trên trang email, trang trò chuyện và những từ bạn đã gõ nhưng chưa gửi, và tất cả đi vào nhật ký của bạn.

browser.extension.sitesetdenythere = trang web đặt thành Từ chối ở đó sẽ vẫn tắt.

browser.extension.solstoneextensionleavesout = tiện ích mở rộng solstone không đưa trang này vào. để không đưa trang web vào, ứng dụng solstone cần có quyền Trợ năng.

browser.extension.stopsharingeverysite = ngừng chia sẻ mọi trang web

browser.extension.stopsharingeverysite2 = để ngừng chia sẻ mọi trang web, đặt Tất cả trang web (hoặc Các trang web khác) thành Hỏi trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone.

browser.extension.stopsharingeverysite3 = để ngừng chia sẻ mọi trang web, đặt Đối với các trang web khác thành Hỏi trong cài đặt trang web của Safari.

browser.failure.raw = đã xảy ra sự cố: { $raw }

browser.labels.onnow = đang bật

browser.labels.opensettings = mở cài đặt

browser.labels.updatenow = cập nhật ngay

browser.manifest.description = trên các trang web bạn cho phép, tiện ích mở rộng solstone nhận chữ trên trang, địa chỉ và bố cục sơ bộ vào nhật ký của bạn.

browser.manifest.safaridescription = trên các trang web bạn cho phép, tiện ích nhận chữ trên trang, địa chỉ và bố cục sơ bộ vào nhật ký của bạn.

browser.options.addasite = thêm trang web

browser.options.addsitesoneat = thêm từng trang web

browser.options.agreeaddsitesone = đồng ý và thêm từng trang web

browser.options.agreegoon = đồng ý và tiếp tục

browser.options.agreeshareeverysite = đồng ý và chia sẻ mọi trang web

browser.options.choosefirst = chọn trang web đầu tiên

browser.options.documenttitle = cài đặt solstone

browser.options.keepmysites = giữ các trang của tôi

browser.options.leaveout = không đưa vào

browser.options.leaveoutasite = không đưa trang web vào

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] đang tìm ứng dụng solstone trên máy tính này…
    [iphone] đang tìm ứng dụng solstone trên iphone này…
    [ipad] đang tìm ứng dụng solstone trên ipad này…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = tạm dừng

browser.options.pauseheading = tạm dừng cùng ứng dụng solstone

browser.options.pausehelp = đang bật: khi ứng dụng solstone trên máy tính này tạm dừng, tiện ích mở rộng này cũng tạm dừng. đang tắt: khi bạn tạm dừng ứng dụng solstone, tiện ích mở rộng vẫn nhận các trang web bạn chia sẻ, và tất cả đi vào nhật ký của bạn.

browser.options.pauselabel = tạm dừng tiện ích mở rộng này khi ứng dụng solstone tạm dừng

browser.options.placeholder = mail.google.com

browser.options.readagain = đọc lại

browser.options.remove = gỡ

browser.options.shareeverysite = chia sẻ mọi trang web

browser.options.siterowaria = { $action ->
   *[remove] gỡ { $host }
    [include] đưa { $host } vào lại
}

browser.options.stopleavingout = đưa vào lại

browser.options.takesin = những gì tiện ích mở rộng solstone nhận

browser.options.version = v{ $version }

browser.options.whatyoushare = những gì bạn chia sẻ

browser.options.whichsitesdowant = bạn muốn đưa trang web nào vào nhật ký?

browser.options.yoursites = trang web của bạn

browser.page.markerstate = { $phase ->
   *[on] đang bật
    [paused] đã tạm dừng
}

browser.popup.about = giới thiệu

browser.popup.added = đã thêm

browser.popup.addedidle = đã thêm. mở hoặc tải lại một tab

browser.popup.attentionheading = trang web cần bạn xem

browser.popup.cantadd = không thêm được trang này

browser.popup.copybutton = { $phase ->
   *[copy] sao chép
    [copied] đã sao chép
}

browser.popup.copyfailed = không sao chép được. chọn văn bản rồi sao chép.

browser.popup.included = đã đưa vào

browser.popup.leaveoutthis = không đưa trang web này vào

browser.popup.leftout = không đưa vào

browser.popup.manage = quản lý ›

browser.popup.notadded = chưa thêm

browser.popup.nottakenin = hiện chưa nhận

browser.popup.pauseall = { $phase ->
   *[running] tạm dừng tất cả
    [paused] tiếp tục
}

browser.popup.reloadtab = tải lại tab này để bắt đầu

browser.popup.removehost = gỡ { $arg1 }

browser.popup.removethis = gỡ trang web này

browser.popup.settings = cài đặt ›

browser.popup.sharing = đang chia sẻ

browser.popup.sitecountallon = { $count ->
   *[other] { $count } trang web, tất cả đang bật
}

browser.popup.sitecountallpaused = { $count ->
   *[other] { $count } trang web, tất cả đã tạm dừng
}

browser.popup.sitecountmixed = { $count ->
   *[other] { $count } trang web, { $on } đang bật
}

browser.popup.sitecountonly = { $count ->
   *[other] { $count } trang web
}

browser.popup.stopleavinghostout = đưa { $value1 } vào lại

browser.popup.stopleavingsiteout = đưa trang web này vào lại

browser.popup.thispage = trang này

browser.popup.whattakes = những gì tiện ích nhận

browser.status.apppausedheadline = { $surface ->
   *[desktop] ứng dụng solstone đã tạm dừng
    [mobile] Safari đã tạm dừng trong ứng dụng solstone
}

browser.status.apppausednote = { $place ->
   *[computer] ứng dụng solstone đã tạm dừng trên máy tính này
    [iphone] ứng dụng solstone đã tạm dừng trên iphone này
    [ipad] ứng dụng solstone đã tạm dừng trên ipad này
}

browser.status.apppausedreason = { $surface ->
   *[desktop] tạm dừng không ngăn những gì đã nhận đi vào nhật ký. tiếp tục từ ứng dụng solstone.
    [mobile] tạm dừng không ngăn những gì đã nhận đi vào nhật ký. tiếp tục Safari trong ứng dụng solstone.
}

browser.status.cantreach = không kết nối được tới ứng dụng solstone

browser.status.cantreachanswering = { $place ->
   *[computer] ứng dụng solstone trên máy tính này không phản hồi. mở ứng dụng để tiếp tục.
    [iphone] ứng dụng solstone trên iphone này hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại.
    [ipad] ứng dụng solstone trên ipad này hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên máy tính này. nếu máy tính này chưa có ứng dụng solstone, tải tại { $site }.
    [iphone] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên iphone này. nếu iphone này chưa có ứng dụng solstone, tải tại { $site }.
    [ipad] tiện ích mở rộng solstone hoạt động cùng ứng dụng solstone trên ipad này. nếu ipad này chưa có ứng dụng solstone, tải tại { $site }.
}

browser.status.cantreachreopen = { $place ->
   *[computer] mở ứng dụng solstone trên máy tính này. nếu ứng dụng đã mở, kiểm tra mục nguồn trong cài đặt của ứng dụng.
    [iphone] ứng dụng solstone trên iphone này hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại.
    [ipad] ứng dụng solstone trên ipad này hiện không phản hồi. tiện ích mở rộng sẽ tự thử lại.
}

browser.status.changingsites = đang thay đổi các trang web

browser.status.connecting = đang kết nối tới ứng dụng solstone

browser.status.fencednotgranted = { $surface ->
   *[default] chưa có trang web nào trong danh sách của bạn có quyền riêng trong trình duyệt này. cho phép trong cài đặt trình duyệt, hoặc mở trang web mới bạn muốn chia sẻ rồi chọn "thêm trang web này".
    [safari-mobile] chưa có trang web nào trong danh sách của bạn có quyền riêng trong trình duyệt này. cho phép trong Cài đặt, mục Ứng dụng, Safari, Phần mở rộng, solstone, hoặc mở trang web mới bạn muốn chia sẻ rồi chọn "thêm trang web này".
}

browser.status.finishsetup = hoàn tất thiết lập

browser.status.foundsolstoneapp = đã tìm thấy ứng dụng solstone

browser.status.foundsolstoneapps = đã tìm thấy ứng dụng solstone. ứng dụng đang tạm dừng.

browser.status.getapp = tải ứng dụng solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] hiện không có trang web nào của bạn đang mở.
    [all] hiện không có trang web nào bạn chia sẻ đang mở.
}

browser.status.intakeheld = { $place ->
   *[computer] ứng dụng solstone trên máy tính này hiện không nhận trang mới.
    [iphone] ứng dụng solstone trên iphone này hiện không nhận trang mới.
    [ipad] ứng dụng solstone trên ipad này hiện không nhận trang mới.
}

browser.status.keptfornow = { $place ->
   *[computer] tạm giữ trên máy tính này
    [iphone] tạm giữ trên iphone này
    [ipad] tạm giữ trên ipad này
}

browser.status.keptfornowreason = { $place ->
   *[computer] những gì bạn chia sẻ từ trình duyệt này tạm được giữ trên máy tính này. xem chi tiết trong ứng dụng solstone.
    [iphone] những gì bạn chia sẻ từ trình duyệt này tạm được giữ trên iphone này. xem chi tiết trong ứng dụng solstone.
    [ipad] những gì bạn chia sẻ từ trình duyệt này tạm được giữ trên ipad này. xem chi tiết trong ứng dụng solstone.
}

browser.status.keptwaiting = { $place ->
   *[computer] đang giữ trên máy tính này, chờ đi vào nhật ký của bạn
    [iphone] đang giữ trên iphone này, chờ đi vào nhật ký của bạn
    [ipad] đang giữ trên ipad này, chờ đi vào nhật ký của bạn
}

browser.status.lastpages = các trang gần nhất đã vào nhật ký của bạn

browser.status.lostbrowsers = một phần nội dung bạn chia sẻ từ các trình duyệt không giữ được nên sẽ không vào nhật ký của bạn. xem chi tiết trong ứng dụng solstone.

browser.status.lostthis = một phần nội dung bạn chia sẻ từ trình duyệt này không giữ được nên sẽ không vào nhật ký của bạn.

browser.status.noroom = hiện không còn chỗ

browser.status.nosites = chưa có trang web nào

browser.status.nothingfrombrowser = không có gì mới được nhận từ trình duyệt này

browser.status.nothingnew = không có gì mới được nhận

browser.status.nothingrightnow = hiện không có gì mới được nhận

browser.status.nothingwaiting = không có gì chờ đi vào nhật ký của bạn

browser.status.notpaired = { $place ->
   *[computer] ghép nối ứng dụng solstone trên máy tính này với nhật ký của bạn, rồi quay lại.
    [iphone] ghép nối ứng dụng solstone trên iphone này với nhật ký của bạn và xác nhận dấu nhận biết của nhật ký, rồi quay lại.
    [ipad] ghép nối ứng dụng solstone trên ipad này với nhật ký của bạn và xác nhận dấu nhận biết của nhật ký, rồi quay lại.
}

browser.status.notpairedheadline = ứng dụng solstone chưa ghép nối

browser.status.notreaching = chưa tới được nhật ký của bạn

browser.status.nowordyet = chưa có thông tin về việc dữ liệu có tới nhật ký của bạn không

browser.status.openandadd = mở trang web bạn muốn chia sẻ và chọn "thêm trang web này".

browser.status.pagesoff = trang trình duyệt đang tắt trong ứng dụng solstone

browser.status.pausedhere = đã tạm dừng trong trình duyệt này

browser.status.pausedoesnthold = tạm dừng không ngăn những gì đã nhận đi vào nhật ký.

browser.status.pressure = những gì bạn chia sẻ từ trình duyệt này đang chờ ứng dụng solstone tiếp nhận. các trang mới sẽ được nhận lại khi còn chỗ.

browser.status.reaching = kết nối được tới nhật ký của bạn

browser.status.readthenchoose = đọc những gì tiện ích mở rộng solstone nhận, rồi chọn trang web đầu tiên.

browser.status.sitesneedattention = { $count ->
   *[other] { $count } trang web cần bạn xem
}

browser.status.somecouldnt = một số trang không giữ được

browser.status.stopleavinghostout = đưa { $value1 } vào lại

browser.status.storefull = { $place ->
   *[computer] chỗ trên máy tính này dành cho những gì bạn chia sẻ từ trình duyệt đã đầy. các trang mới sẽ được nhận lại khi còn chỗ. xem chi tiết trong ứng dụng solstone.
    [iphone] chỗ trên iphone này dành cho các trang Safari đã đầy. mở ứng dụng solstone để dọn thêm chỗ.
    [ipad] chỗ trên ipad này dành cho các trang Safari đã đầy. mở ứng dụng solstone để dọn thêm chỗ.
}

browser.status.turnpageson = bật lại trang trình duyệt trong mục nguồn của cài đặt ứng dụng solstone.

browser.status.unavailable = không có sẵn trạng thái

browser.status.unavailablereason = tiện ích mở rộng solstone hiện không hiển thị được trạng thái.

browser.status.untilanswers = chưa nhận gì cho đến khi ứng dụng phản hồi

browser.status.untilpaired = chưa nhận gì cho đến khi ghép nối xong

browser.status.untilroom = chưa nhận gì mới cho đến khi còn chỗ

browser.status.untilsaved = chưa nhận gì mới cho đến khi lưu xong

browser.status.untilupdated = chưa nhận gì mới cho đến khi cập nhật xong

browser.status.untilyouadd = chưa nhận gì cho đến khi bạn thêm trang web

browser.status.untilyoudo = chưa nhận gì cho đến khi bạn hoàn tất

browser.status.updateapp = { $place ->
   *[computer] tiện ích mở rộng này cần phiên bản mới hơn của ứng dụng solstone trên máy tính này. xem mục cập nhật trong cài đặt của ứng dụng solstone.
    [iphone] cập nhật ứng dụng solstone trên iphone này.
    [ipad] cập nhật ứng dụng solstone trên ipad này.
}

browser.status.updateappheadline = cập nhật ứng dụng solstone

browser.status.updatechecking = { $place ->
   *[computer] ứng dụng solstone trên máy tính này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } đang kiểm tra bản cập nhật.
    [iphone] ứng dụng solstone trên iphone này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } đang kiểm tra bản cập nhật.
    [ipad] ứng dụng solstone trên ipad này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } đang kiểm tra bản cập nhật.
}

browser.status.updateextension = cập nhật tiện ích mở rộng solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] ứng dụng solstone trên máy tính này cần phiên bản mới hơn của tiện ích mở rộng này. trong Firefox, mở Tiện ích mở rộng và chủ đề, rồi chọn Kiểm tra cập nhật từ menu bánh răng.
    [iphone] ứng dụng solstone trên iphone này cần phiên bản mới hơn của tiện ích mở rộng này. trong Firefox, mở Tiện ích mở rộng và chủ đề, rồi chọn Kiểm tra cập nhật từ menu bánh răng.
    [ipad] ứng dụng solstone trên ipad này cần phiên bản mới hơn của tiện ích mở rộng này. trong Firefox, mở Tiện ích mở rộng và chủ đề, rồi chọn Kiểm tra cập nhật từ menu bánh răng.
}

browser.status.updatepending = { $place ->
   *[computer] ứng dụng solstone trên máy tính này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } chưa tìm thấy bản mới và sẽ tự kiểm tra lại.
    [iphone] ứng dụng solstone trên iphone này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } chưa tìm thấy bản mới và sẽ tự kiểm tra lại.
    [ipad] ứng dụng solstone trên ipad này cần phiên bản mới hơn của tiện ích mở rộng này. { $browser } chưa tìm thấy bản mới và sẽ tự kiểm tra lại.
}

browser.status.updateready = bản cập nhật đã sẵn sàng.

browser.status.updatesafarimanual = { $place ->
   *[computer] ứng dụng solstone trên máy tính này cần phiên bản mới hơn của tiện ích mở rộng này. trên Safari, tiện ích đi kèm ứng dụng solstone, nên cập nhật ứng dụng solstone.
    [iphone] ứng dụng solstone trên iphone này cần phiên bản mới hơn của tiện ích mở rộng này. trên Safari, tiện ích đi kèm ứng dụng solstone, nên cập nhật ứng dụng solstone.
    [ipad] ứng dụng solstone trên ipad này cần phiên bản mới hơn của tiện ích mở rộng này. trên Safari, tiện ích đi kèm ứng dụng solstone, nên cập nhật ứng dụng solstone.
}

browser.status.waitedweek = { $place ->
   *[computer] một số trang từ các trình duyệt đã chờ hơn một tuần để vào nhật ký của bạn. các trang này vẫn được giữ trên máy tính này. xem chi tiết trong ứng dụng solstone.
    [iphone] một số trang từ Safari đã chờ hơn một tuần để vào nhật ký của bạn. các trang này vẫn được giữ trên iphone này. mở ứng dụng solstone để kiểm tra.
    [ipad] một số trang từ Safari đã chờ hơn một tuần để vào nhật ký của bạn. các trang này vẫn được giữ trên ipad này. mở ứng dụng solstone để kiểm tra.
}

browser.status.waitedweekheadline = một số trang đã chờ hơn một tuần

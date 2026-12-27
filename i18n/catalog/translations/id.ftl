browser.about.block = ekstensi solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
   *[other] { $count } hari yang lalu
}

browser.about.extensionversion = ekstensi solstone { $value1 }

browser.about.hoursago = { $count ->
   *[other] { $count } jam yang lalu
}

browser.about.journalunknown = versi jurnal tidak diketahui

browser.about.justnow = baru saja

browser.about.lastseen = { $space }· terakhir terlihat { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
   *[other] { $count } menit yang lalu
}

browser.brand.name = solstone

browser.chrome.addthissite = tambahkan situs ini

browser.chrome.dismiss = tutup

browser.chrome.inyourbrowser = di browser Anda

browser.chrome.itgoesto = masuk ke

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] untuk menyertakannya, atur ke Izinkan di pengaturan situs web Safari untuk solstone.
    [safari-mobile] untuk menyertakannya, atur ke Izinkan di Pengaturan, di bawah App, Safari, Ekstensi, solstone.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] situs yang diatur ke Tolak di pengaturan situs web Safari tetap nonaktif.
    [safari-mobile] di Pengaturan, di bawah App, Safari, Ekstensi, solstone, situs yang diatur ke Tolak tetap nonaktif.
}

browser.copy.addblockedbelow = Safari tidak akan menanyakan tentang { $arg1 } selama masih mengizinkan { $under }. untuk menambahkan { $arg3 }, atur ke Izinkan di pengaturan situs web Safari.

browser.copy.adddenied = izin ditolak. tidak ada yang ditambahkan.

browser.copy.added = { $scope ->
   *[exact] { $host } ditambahkan.
    [whole] semua situs dan halaman { $host } ditambahkan.
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host } ditambahkan.
    [whole] semua situs dan halaman { $host } ditambahkan.
}

browser.copy.addhelp = menambahkan bank.com akan membagikan semua situs dan halaman bank.com, seperti www.bank.com dan login.bank.com. untuk membagikan sebagian saja, tambahkan alamat itu, seperti mail.google.com.

browser.copy.addhelpjoined = { $browser ->
    [firefox] situs yang Anda izinkan di pengaturan Firefox sendiri juga aktif.
    [edge] situs yang Anda izinkan di pengaturan Edge sendiri juga aktif.
    [chrome] situs yang Anda izinkan di pengaturan Chrome sendiri juga aktif.
    [safari] situs yang Anda izinkan di pengaturan Safari sendiri juga aktif.
   *[other] situs yang Anda izinkan di pengaturan browser Anda sendiri juga aktif.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] situs yang Anda izinkan di pengaturan Firefox sendiri juga ditambahkan di sini.
    [edge] situs yang Anda izinkan di pengaturan Edge sendiri juga ditambahkan di sini.
    [chrome] situs yang Anda izinkan di pengaturan Chrome sendiri juga ditambahkan di sini.
    [safari] situs yang Anda izinkan di pengaturan Safari sendiri juga ditambahkan di sini.
   *[other] situs yang Anda izinkan di pengaturan browser Anda sendiri juga ditambahkan di sini.
}

browser.copy.addnotnow = tidak dapat menambahkan situs saat ini. status di atas menjelaskan alasannya.

browser.copy.allowin = { $browser ->
    [firefox] izinkan di Firefox
    [edge] izinkan di Edge
    [chrome] izinkan di Chrome
    [safari] izinkan di Safari
   *[other] izinkan di browser Anda
}

browser.copy.allowsallofbutthe = { $value1 } mengizinkan seluruh { $value2 }, tetapi ekstensi solstone hanya menerima bagian yang Anda tambahkan. membagikan seluruhnya dapat menyertakan pesan di situs email dan obrolan, serta kata yang sudah Anda ketik tetapi belum dikirim, dan semuanya masuk ke jurnal Anda.

browser.copy.allowseverywebsitesoevery = { $value1 } mengizinkan setiap situs web, sehingga semua situs aktif, kecuali yang Anda kecualikan.

browser.copy.allowsmoreofsomesites = { $value1 } mengizinkan cakupan lebih luas dari beberapa situs yang Anda tambahkan, seperti { $value2 }, tetapi ekstensi solstone hanya menerima bagian yang Anda tambahkan. membagikan seluruhnya dapat menyertakan pesan di situs email dan obrolan, serta kata yang sudah Anda ketik tetapi belum dikirim, dan semuanya masuk ke jurnal Anda.

browser.copy.allowsmorethanyoursites = { $value1 } mengizinkan lebih dari situs Anda. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } mengizinkan ekstensi solstone di setiap situs web, tetapi hanya situs yang Anda tambahkan yang diterima. membagikan setiap situs menyertakan pesan di situs email dan obrolan, serta kata yang sudah Anda ketik tetapi belum dikirim, dan semuanya masuk ke jurnal Anda.

browser.copy.allowsthesolstoneextensionon2 = { $value1 } mengizinkan ekstensi solstone di situs yang tidak Anda tambahkan, seperti { $value2 }, tetapi hanya situs yang Anda tambahkan yang diterima. membagikannya dapat menyertakan pesan di situs email dan obrolan, serta kata yang sudah Anda ketik tetapi belum dikirim, dan semuanya masuk ke jurnal Anda.

browser.copy.allsitesandpagesare = semua situs dan halaman { $value1 } tidak lagi dikecualikan.

browser.copy.alreadyallowseverywebsiteso = { $value1 } sudah mengizinkan setiap situs web, jadi menyetujui berarti membagikan setiap situs. untuk memilih situs satu per satu, ubah hal itu terlebih dahulu di { $value2 }.

browser.copy.appleftoutaway = aplikasi solstone juga mengecualikannya.

browser.copy.appleftoutsiteson = dikecualikan dari jurnal Anda, termasuk jendela browser ini di layar dan aktivitas desktop Anda.

browser.copy.appleftoutunreadable = ekstensi solstone mengecualikannya. aplikasi solstone tidak dapat membaca alamat halaman { $value1 } saat ini, jadi { $value1 } tetap dikecualikan dari apa yang diterima aplikasi dari layar Anda sampai alamat itu dapat dibaca.

browser.copy.apponlyleftout = dikecualikan di aplikasi solstone

browser.copy.browsername = { $brand ->
        [firefox] Firefox
        [edge] Edge
        [chrome] Chrome
        [safari] Safari
       *[other] browser Anda
    }

browser.copy.checkagain = periksa lagi

browser.copy.checking = { $browser ->
    [firefox] memeriksa Firefox…
    [edge] memeriksa Edge…
    [chrome] memeriksa Chrome…
    [safari] memeriksa Safari…
   *[other] memeriksa browser Anda…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] tidak dapat memeriksa apa yang diizinkan Firefox. coba lagi.
    [edge] tidak dapat memeriksa apa yang diizinkan Edge. coba lagi.
    [chrome] tidak dapat memeriksa apa yang diizinkan Chrome. coba lagi.
    [safari] tidak dapat memeriksa apa yang diizinkan Safari. coba lagi.
   *[other] tidak dapat memeriksa apa yang diizinkan browser Anda. coba lagi.
}

browser.copy.couldntstart = tidak dapat mulai di situs Anda

browser.copy.declineddesktop = { $browser ->
    [firefox] izin ditolak. hanya situs yang sudah diizinkan Firefox yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.
    [edge] izin ditolak. hanya situs yang sudah diizinkan Edge yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.
    [chrome] izin ditolak. hanya situs yang sudah diizinkan Chrome yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.
    [safari] izin ditolak. hanya situs yang sudah diizinkan Safari yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.
   *[other] izin ditolak. hanya situs yang sudah diizinkan browser Anda yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.
}

browser.copy.declinedipad = izin ditolak. hanya situs yang sudah diizinkan Safari yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari tombol ekstensi di bilah alamat Safari, lalu pilih tambahkan situs ini.

browser.copy.declinediphone = izin ditolak. hanya situs yang sudah diizinkan Safari yang aktif. untuk menambahkan situs, buka situsnya, buka solstone dari menu halaman Safari, lalu pilih tambahkan situs ini.

browser.copy.deniednote = { $surface ->
   *[safari-desktop] untuk menyertakannya, atur ke Izinkan di pengaturan situs web Safari.
    [safari-mobile] untuk menyertakannya, atur ke Izinkan di Pengaturan, di bawah App, Safari, Ekstensi, solstone.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox tidak mengizinkan ekstensi ini menerima situs berikut:
    [edge] Edge tidak mengizinkan ekstensi ini menerima situs berikut:
    [chrome] Chrome tidak mengizinkan ekstensi ini menerima situs berikut:
    [safari] Safari menolak situs berikut, sehingga tidak diterima:
   *[other] browser Anda tidak mengizinkan ekstensi ini menerima situs berikut:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox menolak situs ini
    [edge] Edge menolak situs ini
    [chrome] Chrome menolak situs ini
    [safari] Safari menolak situs ini
   *[other] browser Anda menolak situs ini
}

browser.copy.desktopactivityon = ekstensi solstone tidak menerima situs ini. aktivitas browser ini tetap masuk ke jurnal Anda.

browser.copy.desktopscreenon = ekstensi solstone tidak menerima situs ini. layar Anda tetap masuk ke jurnal Anda.

browser.copy.disclosure = { $place ->
   *[computer] ke mana perginya: tidak ada yang keluar dari browser ini kecuali ke aplikasi solstone di komputer ini. dari sana semuanya masuk ke jurnal Anda melalui koneksi yang sudah digunakan aplikasi solstone.
    [iphone] ke mana perginya: tidak ada yang keluar dari browser ini kecuali ke aplikasi solstone di iphone ini. dari sana semuanya masuk ke jurnal Anda melalui koneksi yang sudah digunakan aplikasi solstone. ekstensi solstone tetap menerima situs yang Anda izinkan saat aplikasi solstone ditutup. apa yang diterima menunggu di iphone ini dan masuk ke jurnal Anda saat Anda membuka aplikasi solstone berikutnya.
    [ipad] ke mana perginya: tidak ada yang keluar dari browser ini kecuali ke aplikasi solstone di ipad ini. dari sana semuanya masuk ke jurnal Anda melalui koneksi yang sudah digunakan aplikasi solstone. ekstensi solstone tetap menerima situs yang Anda izinkan saat aplikasi solstone ditutup. apa yang diterima menunggu di ipad ini dan masuk ke jurnal Anda saat Anda membuka aplikasi solstone berikutnya.
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] jeda kapan saja di ekstensi solstone. menjeda aplikasi solstone juga menghentikan ekstensi ini, kecuali Anda menonaktifkannya di pengaturan. jeda tidak menahan apa yang sudah diterima. jika Anda mengeluarkan situs, tidak ada hal baru yang masuk dari situs itu; apa yang sudah ada di jurnal Anda tetap di sana.
    [mobile] jeda kapan saja di ekstensi solstone. jeda tidak menahan apa yang sudah diterima. jika Anda mengeluarkan situs, tidak ada hal baru yang masuk dari situs itu; apa yang sudah ada di jurnal Anda tetap di sana.
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] ekstensi solstone tidak menerima apa pun dari jendela pribadi, bahkan saat browser Anda mengizinkannya berjalan di sana. hal itu hanya berlaku untuk ekstensi ini.
    [mobile] ekstensi solstone tidak menerima apa pun dari penjelajahan pribadi, bahkan saat Safari mengizinkannya berjalan di sana. hal itu hanya berlaku untuk ekstensi ini.
}

browser.copy.disclosurerest = situs yang Anda izinkan di browser Anda adalah situs yang diterima ekstensi solstone, dan itu dapat mencakup setiap situs. di situs tersebut, ekstensi menerima teks halaman dan tata letak kasarnya setiap kali tab terbuka, dan semuanya masuk ke jurnal Anda:
    - teks yang dapat dilihat, teks yang terlihat saat menggulir, teks di tab latar belakang, beberapa label yang disediakan halaman untuk pembaca layar dan tooltip, serta teks yang dimiliki halaman tetapi tidak ditampilkan
    - alamat setiap halaman, tanpa apa pun setelah ? atau #, judulnya, kapan Anda berada di halaman itu, dan situs tujuan tautan di dalamnya
    - apakah tab berada di depan, apakah jendelanya mendapat fokus, apakah audio atau video sedang diputar, bahasa halaman, browser yang digunakan, dan berapa lama tab sudah terbuka
    - di situs email atau obrolan, pesan Anda
    - beberapa kata yang sudah Anda ketik tetapi belum dikirim, dan apa pun yang ditampilkan situs, bahkan sesuatu yang Anda anggap rahasia, seperti kode dalam email{ $blank }piksel tidak pernah diterima. HTML mentah tidak pernah diterima. situs yang Anda kecualikan tidak diterima, tetapi situs lain yang ditampilkan di dalam halaman tersebut tetap diterima.{ $blank }tanpa analitik. tanpa telemetri. tidak menghubungi pembuatnya. tidak ada orang yang dihitung.

browser.copy.everysiteexcluded = { $count ->
   *[other] setiap situs · { $count } dikecualikan
}

browser.copy.extensionleftout = ekstensi solstone mengecualikannya.

browser.copy.failadd = tidak dapat menambahkan situs. coba lagi.

browser.copy.failedbody = { $browser ->
    [firefox] terjadi kesalahan saat mengaktifkan setiap situs di Firefox.
    [edge] terjadi kesalahan saat mengaktifkan setiap situs di Edge.
    [chrome] terjadi kesalahan saat mengaktifkan setiap situs di Chrome.
    [safari] terjadi kesalahan saat mengaktifkan setiap situs di Safari.
   *[other] terjadi kesalahan saat mengaktifkan setiap situs di browser Anda.
}

browser.copy.failgeneric = terjadi kesalahan. coba lagi.

browser.copy.failleftout = situs ini dikecualikan. batalkan pengecualian situs ini terlebih dahulu.

browser.copy.failpage = halaman dari situs ini tidak dapat disimpan

browser.copy.failpageretry = halaman dari situs ini tidak dapat disimpan. ekstensi mencoba lagi saat halaman berubah.

browser.copy.failrestartsite = tidak dapat mulai di situs ini. keluarkan situs ini lalu tambahkan lagi.

browser.copy.failsave = tidak dapat menyimpannya. coba lagi.

browser.copy.failsetupfirst = selesaikan penyiapan terlebih dahulu.

browser.copy.failsite = terjadi kesalahan di situs ini

browser.copy.failsitefull = ruang untuk data baru dari situs ini sedang penuh

browser.copy.fielderror = masukkan alamat situs web, seperti mail.google.com.

browser.copy.hostalready = { $host } sudah ada di daftar Anda.

browser.copy.hostremoved = { $host } dikeluarkan. tidak ada hal baru yang masuk dari situs itu; apa yang sudah ada di jurnal Anda tetap di sana.

browser.copy.isleftoutstopleaving = { $value1 } dikecualikan. batalkan pengecualian situs ini terlebih dahulu.

browser.copy.isnolongerleftout = { $value1 } tidak lagi dikecualikan.

browser.copy.isntallowingeverywebsite = { $value1 } tidak mengizinkan setiap situs web

browser.copy.leaveouthelp = mengecualikan bank.com akan mengecualikan semua situs dan halaman bank.com, seperti www.bank.com dan login.bank.com, bahkan di dalam halaman lain. situs lain yang ditampilkan di dalam halamannya tetap dibagikan, kecuali Anda mengecualikannya juga.

browser.copy.leaveoutneedsaccess = untuk mengecualikan situs, izinkan Aksesibilitas di pengaturan aplikasi solstone.

browser.copy.leaveoutnote = { $scope ->
   *[exact] mengecualikannya mencakup { $host }. situs lain yang ditampilkan di dalam halamannya tetap dibagikan.
    [whole] mengecualikannya mencakup semua situs dan halaman { $host }. situs lain yang ditampilkan di dalamnya tetap dibagikan.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host } dikecualikan. situs lain yang ditampilkan di dalam halamannya tetap dibagikan.
    [whole] semua situs dan halaman { $host } dikecualikan. situs lain yang ditampilkan di dalamnya tetap dibagikan.
}

browser.copy.leftoutsummary = { $count ->
   *[other] { $count } situs dikecualikan
}

browser.copy.linuxcantreach = { $place ->
   *[computer] jalankan aplikasi solstone di komputer ini. jika sudah berjalan, { $doctor } menunjukkan masalahnya.
    [iphone] jalankan aplikasi solstone di iphone ini. jika sudah berjalan, { $doctor } menunjukkan masalahnya.
    [ipad] jalankan aplikasi solstone di ipad ini. jika sudah berjalan, { $doctor } menunjukkan masalahnya.
}

browser.copy.linuxintakeoff = aktifkan kembali dengan { $cmd }.

browser.copy.linuxstep1intake = aktifkan dengan { $cmd }.

browser.copy.linuxupdate = { $place ->
   *[computer] ekstensi ini memerlukan versi aplikasi solstone yang lebih baru di komputer ini. jalankan { $cmd } untuk mendapatkannya.
    [iphone] ekstensi ini memerlukan versi aplikasi solstone yang lebih baru di iphone ini. jalankan { $cmd } untuk mendapatkannya.
    [ipad] ekstensi ini memerlukan versi aplikasi solstone yang lebih baru di ipad ini. jalankan { $cmd } untuk mendapatkannya.
}

browser.copy.nowallowseverywebsiteevery = { $value1 } sekarang mengizinkan setiap situs web. semua situs aktif, kecuali yang Anda kecualikan.

browser.copy.onlythesitesalreadyallows = hanya situs yang sudah diizinkan { $value1 } yang aktif.

browser.copy.permissionschanged = { $browser ->
    [firefox] izin Firefox berubah saat menyimpan. coba lagi.
    [edge] izin Edge berubah saat menyimpan. coba lagi.
    [chrome] izin Chrome berubah saat menyimpan. coba lagi.
    [safari] izin Safari berubah saat menyimpan. coba lagi.
   *[other] izin browser Anda berubah saat menyimpan. coba lagi.
}

browser.copy.privatenote = { $surface ->
   *[desktop] ekstensi ini tidak menerima apa pun dari penjelajahan pribadi.
    [mobile] ekstensi ini tidak menerima apa pun dari penjelajahan pribadi.
}

browser.copy.privatestate = { $surface ->
   *[desktop] jendela pribadi
    [mobile] penjelajahan pribadi
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox tidak mengizinkan ekstensi bekerja di halaman ini
    [edge] Edge tidak mengizinkan ekstensi bekerja di halaman ini
    [chrome] Chrome tidak mengizinkan ekstensi bekerja di halaman ini
    [safari] Safari tidak mengizinkan ekstensi bekerja di halaman ini
   *[other] browser Anda tidak mengizinkan ekstensi bekerja di halaman ini
}

browser.copy.returnnote = halaman ini memeriksa lagi saat Anda kembali.

browser.copy.sharegoesin = { $arg1 } apa yang Anda bagikan di sana sekarang masuk ke jurnal Anda.

browser.copy.sharegoesinnow = { $arg1 } apa yang Anda bagikan di sana sekarang masuk ke jurnal Anda.

browser.copy.sharingallcount = { $count ->
   *[other] { $count } situs dikecualikan
}

browser.copy.sharingevery = setiap situs

browser.copy.sheettitle = { $scope ->
   *[exact] tambahkan { $host }?
    [whole] tambahkan semua situs dan halaman { $host }?
}

browser.copy.sownsettingsdont = pengaturan { $value1 } sendiri tidak menampilkan situs yang Anda kecualikan. situs tersebut ada di daftar solstone sendiri.

browser.copy.step1cantreach = { $place ->
   *[computer] ekstensi solstone bekerja dengan aplikasi solstone di komputer ini, dan tidak ada yang diterima tanpanya. jika aplikasi solstone belum ada di komputer ini, dapatkan di { $site }. halaman ini berlanjut otomatis setelah aplikasi solstone menjawab.
    [iphone] ekstensi solstone bekerja dengan aplikasi solstone di iphone ini, dan tidak ada yang diterima tanpanya. jika aplikasi solstone belum ada di iphone ini, dapatkan di { $site }. halaman ini berlanjut otomatis setelah aplikasi solstone menjawab.
    [ipad] ekstensi solstone bekerja dengan aplikasi solstone di ipad ini, dan tidak ada yang diterima tanpanya. jika aplikasi solstone belum ada di ipad ini, dapatkan di { $site }. halaman ini berlanjut otomatis setelah aplikasi solstone menjawab.
}

browser.copy.step1intakeoff = aktifkan di bawah sumber pada pengaturan aplikasi solstone. halaman ini berlanjut otomatis.

browser.copy.step1notpaired = { $place ->
   *[computer] pasangkan aplikasi solstone di komputer ini dengan jurnal Anda. halaman ini berlanjut otomatis setelah dipasangkan.
    [iphone] pasangkan aplikasi solstone di iphone ini dengan jurnal Anda lalu konfirmasi tanda jurnal Anda. halaman ini berlanjut otomatis setelah selesai.
    [ipad] pasangkan aplikasi solstone di ipad ini dengan jurnal Anda lalu konfirmasi tanda jurnal Anda. halaman ini berlanjut otomatis setelah selesai.
}

browser.copy.step1openapp = { $place ->
   *[computer] ekstensi solstone bekerja dengan aplikasi solstone di komputer ini, dan tidak ada yang diterima tanpanya. buka aplikasi solstone untuk melanjutkan. halaman ini berlanjut otomatis setelah aplikasi menjawab.
    [iphone] ekstensi solstone bekerja dengan aplikasi solstone di iphone ini, dan tidak ada yang diterima tanpanya. aplikasi solstone tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri, dan halaman ini berlanjut otomatis setelah aplikasi menjawab.
    [ipad] ekstensi solstone bekerja dengan aplikasi solstone di ipad ini, dan tidak ada yang diterima tanpanya. aplikasi solstone tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri, dan halaman ini berlanjut otomatis setelah aplikasi menjawab.
}

browser.copy.step2pending = Anda akan menyetujui ini setelah langkah di atas selesai.

browser.copy.step3desktop = { $browser ->
    [firefox] buka situs yang ingin dibagikan, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini. Firefox akan meminta izin Anda.
    [edge] buka situs yang ingin dibagikan, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini. Edge akan meminta izin Anda.
    [chrome] buka situs yang ingin dibagikan, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini. Chrome akan meminta izin Anda.
    [safari] buka situs yang ingin dibagikan, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini. Safari akan meminta izin Anda.
   *[other] buka situs yang ingin dibagikan, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini. browser Anda akan meminta izin Anda.
}

browser.copy.step3ipad = buka situs yang ingin dibagikan, buka solstone dari tombol ekstensi di bilah alamat Safari, lalu pilih tambahkan situs ini. Safari akan meminta izin Anda.

browser.copy.step3iphone = buka situs yang ingin dibagikan, buka solstone dari menu halaman Safari, lalu pilih tambahkan situs ini. Safari akan meminta izin Anda.

browser.copy.stepextensionsleft = di bawah Ekstensi di sebelah kiri, pilih solstone.

browser.copy.stepforother = atur Untuk situs web lainnya ke Izinkan.

browser.copy.stepotherwebsites = atur Untuk situs web lainnya ke Izinkan.

browser.copy.stepsafariwebsites = di Safari, pilih Safari › Pengaturan, lalu Situs Web.

browser.copy.stepsettingsapps = di Pengaturan, buka App, lalu Safari, lalu Ekstensi, lalu solstone.

browser.copy.stillallowseverywebsite = { $value1 } masih mengizinkan setiap situs web.

browser.copy.stillisntallowingevery = { $value1 } masih belum mengizinkan setiap situs web.

browser.copy.thesolstoneextensionleavesit = ekstensi solstone mengecualikannya. aplikasi solstone tidak memeriksa jendela { $value1 } di layar Anda.

browser.copy.truncation = sebagian dari apa yang Anda bagikan di situs ini terlalu panjang untuk disimpan

browser.copy.tryagain = coba lagi

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] jika diatur ke Tolak di pengaturan situs web Safari, situs tidak diterima.
    [safari-mobile] jika diatur ke Tolak di Pengaturan, di bawah App, Safari, Ekstensi, solstone, situs tidak diterima.
}

browser.copy.unknownstate = ekstensi ini tidak dapat menjangkau halaman ini

browser.copy.warm1 = selamat datang di solstone.

browser.copy.warm2 = aplikasi solstone menerima apa yang Anda bagikan dengannya, dan semuanya masuk ke jurnal Anda.

browser.copy.warm3 = jurnal Anda selalu pribadi, hanya milik Anda.

browser.extension.addingsitecoversevery = menambahkan situs mencakup semua situs dan halaman di bawahnya.

browser.extension.clearedextensionsstorage = Anda menghapus penyimpanan ekstensi ini, sehingga ekstensi dijeda, dan situs yang sebelumnya dikecualikan tidak lagi dikecualikan. saat Anda melanjutkannya, setiap situs yang diizinkan Safari masuk ke jurnal Anda.

browser.extension.clearedextensionsstorage2 = Anda menghapus penyimpanan ekstensi ini, sehingga ekstensi dijeda. saat Anda melanjutkannya, setiap situs yang diizinkan Safari masuk ke jurnal Anda, kecuali yang Anda kecualikan di aplikasi solstone.

browser.extension.enterwebsiteaddresslike = masukkan alamat situs web, seperti bank.com.

browser.extension.everysiteoffexcept = setiap situs nonaktif, kecuali situs yang Anda tambahkan satu per satu.

browser.extension.everysiteoffincluding = setiap situs nonaktif, termasuk situs yang Anda tambahkan satu per satu. tambahkan situs untuk membagikannya lagi.

browser.extension.everywebsiteincludingones = setiap situs web, termasuk yang Anda kunjungi nanti, setelah browser mengizinkannya. Anda dapat mengecualikan situs.

browser.extension.extensiontakesnothingfrom = ekstensi ini tidak menerima apa pun dari jendela pribadi.

browser.extension.extensiontakesonlysites = ekstensi ini hanya menerima situs yang Anda tambahkan, dan semuanya masuk ke jurnal Anda.

browser.extension.onlysitesallowopen = hanya situs yang Anda izinkan. buka situs, buka solstone dari bilah alat atau menu ekstensi browser Anda, lalu pilih tambahkan situs ini.

browser.extension.onlysitessafarialready = hanya situs yang sudah diizinkan Safari yang aktif. untuk membagikan setiap situs:

browser.extension.safaristillisnt = Safari masih belum mengizinkan setiap situs web. atur Semua Situs Web (atau Situs Web Lainnya) ke Izinkan.

browser.extension.safaristillisnt2 = Safari masih belum mengizinkan setiap situs web. atur Untuk situs web lainnya ke Izinkan.

browser.extension.setallwebsitesother = atur Semua Situs Web (atau Situs Web Lainnya) ke Izinkan.

browser.extension.shareall = bagikan semuanya

browser.extension.sharethemtoo = bagikan juga

browser.extension.sharingeverysiteincludes = membagikan setiap situs menyertakan pesan di situs email dan obrolan, serta kata yang sudah Anda ketik tetapi belum dikirim, dan semuanya masuk ke jurnal Anda.

browser.extension.sitesetdenythere = situs yang diatur ke Tolak di sana tetap nonaktif.

browser.extension.solstoneextensionleavesout = ekstensi solstone mengecualikannya. aplikasi solstone tidak dapat mengecualikan situs web sebelum diberi izin Aksesibilitas.

browser.extension.stopsharingeverysite = berhenti membagikan setiap situs

browser.extension.stopsharingeverysite2 = untuk berhenti membagikan setiap situs, atur Semua Situs Web (atau Situs Web Lainnya) ke Minta di Pengaturan, di bawah App, Safari, Ekstensi, solstone.

browser.extension.stopsharingeverysite3 = untuk berhenti membagikan setiap situs, atur Untuk situs web lainnya ke Minta di pengaturan situs web Safari.

browser.failure.raw = terjadi kesalahan: { $raw }

browser.labels.onnow = aktif sekarang

browser.labels.opensettings = buka pengaturan

browser.labels.updatenow = perbarui sekarang

browser.manifest.description = di situs yang Anda izinkan, ekstensi solstone menerima teks halaman, alamat, dan tata letak kasar, dan semuanya masuk ke jurnal Anda.

browser.manifest.safaridescription = di situs yang Anda izinkan, ekstensi menerima teks halaman, alamat, dan tata letak kasar, dan semuanya masuk ke jurnal Anda.

browser.options.addasite = tambahkan situs

browser.options.addsitesoneat = tambahkan situs satu per satu

browser.options.agreeaddsitesone = setujui dan tambahkan situs satu per satu

browser.options.agreegoon = setujui dan lanjutkan

browser.options.agreeshareeverysite = setujui dan bagikan setiap situs

browser.options.choosefirst = pilih situs pertama Anda

browser.options.documenttitle = pengaturan solstone

browser.options.keepmysites = pertahankan situs saya

browser.options.leaveout = kecualikan

browser.options.leaveoutasite = kecualikan situs

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] mencari aplikasi solstone di komputer ini…
    [iphone] mencari aplikasi solstone di iphone ini…
    [ipad] mencari aplikasi solstone di ipad ini…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = jeda

browser.options.pauseheading = jeda bersama aplikasi solstone

browser.options.pausehelp = aktif: saat aplikasi solstone di komputer ini dijeda, ekstensi ini juga dijeda. nonaktif: saat aplikasi solstone dijeda, ekstensi ini tetap menerima situs yang Anda bagikan, dan semuanya masuk ke jurnal Anda.

browser.options.pauselabel = jeda ekstensi ini saat aplikasi solstone dijeda

browser.options.placeholder = mail.google.com

browser.options.readagain = baca lagi

browser.options.remove = keluarkan

browser.options.shareeverysite = bagikan setiap situs

browser.options.siterowaria = { $action ->
   *[remove] keluarkan { $host }
    [include] sertakan { $host } kembali
}

browser.options.stopleavingout = berhenti mengecualikan

browser.options.takesin = apa yang diterima ekstensi solstone

browser.options.version = v{ $version }

browser.options.whatyoushare = yang Anda bagikan

browser.options.whichsitesdowant = situs mana yang ingin Anda masukkan ke jurnal Anda?

browser.options.yoursites = situs Anda

browser.page.markerstate = { $phase ->
   *[on] aktif
    [paused] dijeda
}

browser.popup.about = tentang

browser.popup.added = ditambahkan

browser.popup.addedidle = ditambahkan. buka atau muat ulang tab

browser.popup.attentionheading = situs yang perlu perhatian

browser.popup.cantadd = halaman ini tidak dapat ditambahkan

browser.popup.copybutton = { $phase ->
   *[copy] salin
    [copied] disalin
}

browser.popup.copyfailed = tidak dapat menyalin. pilih teks lalu salin.

browser.popup.included = disertakan

browser.popup.leaveoutthis = kecualikan situs ini

browser.popup.leftout = dikecualikan

browser.popup.manage = kelola ›

browser.popup.notadded = belum ditambahkan

browser.popup.nottakenin = tidak diterima saat ini

browser.popup.pauseall = { $phase ->
   *[running] jeda semua
    [paused] lanjutkan
}

browser.popup.reloadtab = muat ulang tab ini untuk mulai

browser.popup.removehost = keluarkan { $arg1 }

browser.popup.removethis = keluarkan situs ini

browser.popup.settings = pengaturan ›

browser.popup.sharing = berbagi

browser.popup.sitecountallon = { $count ->
   *[other] { $count } situs, semua aktif
}

browser.popup.sitecountallpaused = { $count ->
   *[other] { $count } situs, semua dijeda
}

browser.popup.sitecountmixed = { $count ->
   *[other] { $count } situs, { $on } aktif
}

browser.popup.sitecountonly = { $count ->
   *[other] { $count } situs
}

browser.popup.stopleavinghostout = batalkan pengecualian { $value1 }

browser.popup.stopleavingsiteout = batalkan pengecualian situs ini

browser.popup.thispage = halaman ini

browser.popup.whattakes = apa yang diterimanya

browser.status.apppausedheadline = { $surface ->
   *[desktop] aplikasi solstone dijeda
    [mobile] Safari dijeda di aplikasi solstone
}

browser.status.apppausednote = { $place ->
   *[computer] aplikasi solstone dijeda di komputer ini
    [iphone] aplikasi solstone dijeda di iphone ini
    [ipad] aplikasi solstone dijeda di ipad ini
}

browser.status.apppausedreason = { $surface ->
   *[desktop] jeda tidak menahan apa yang sudah diterima. lanjutkan dari aplikasi solstone.
    [mobile] jeda tidak menahan apa yang sudah diterima. lanjutkan Safari di aplikasi solstone.
}

browser.status.cantreach = tidak dapat terhubung ke aplikasi solstone

browser.status.cantreachanswering = { $place ->
   *[computer] aplikasi solstone di komputer ini tidak menjawab. buka untuk melanjutkan.
    [iphone] aplikasi solstone di iphone ini tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri.
    [ipad] aplikasi solstone di ipad ini tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] ekstensi solstone bekerja dengan aplikasi solstone di komputer ini. jika aplikasi solstone belum ada di komputer ini, dapatkan di { $site }.
    [iphone] ekstensi solstone bekerja dengan aplikasi solstone di iphone ini. jika aplikasi solstone belum ada di iphone ini, dapatkan di { $site }.
    [ipad] ekstensi solstone bekerja dengan aplikasi solstone di ipad ini. jika aplikasi solstone belum ada di ipad ini, dapatkan di { $site }.
}

browser.status.cantreachreopen = { $place ->
   *[computer] buka aplikasi solstone di komputer ini. jika sudah terbuka, periksa di bawah sumber pada pengaturannya.
    [iphone] aplikasi solstone di iphone ini tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri.
    [ipad] aplikasi solstone di ipad ini tidak menjawab saat ini. ekstensi ini mencoba lagi sendiri.
}

browser.status.changingsites = mengubah situs Anda

browser.status.connecting = menghubungkan ke aplikasi solstone

browser.status.finishsetup = selesaikan penyiapan

browser.status.foundsolstoneapp = aplikasi solstone ditemukan

browser.status.foundsolstoneapps = aplikasi solstone ditemukan. saat ini dijeda.

browser.status.getapp = dapatkan aplikasi solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] tidak ada situs Anda yang terbuka saat ini.
    [all] tidak ada situs web yang Anda bagikan yang terbuka saat ini.
}

browser.status.intakeheld = { $place ->
   *[computer] aplikasi solstone di komputer ini tidak menerima halaman baru saat ini.
    [iphone] aplikasi solstone di iphone ini tidak menerima halaman baru saat ini.
    [ipad] aplikasi solstone di ipad ini tidak menerima halaman baru saat ini.
}

browser.status.keptfornow = { $place ->
   *[computer] disimpan sementara di komputer ini
    [iphone] disimpan sementara di iphone ini
    [ipad] disimpan sementara di ipad ini
}

browser.status.keptfornowreason = { $place ->
   *[computer] apa yang Anda bagikan dari browser ini disimpan sementara di komputer ini. detailnya ada di aplikasi solstone.
    [iphone] apa yang Anda bagikan dari browser ini disimpan sementara di iphone ini. detailnya ada di aplikasi solstone.
    [ipad] apa yang Anda bagikan dari browser ini disimpan sementara di ipad ini. detailnya ada di aplikasi solstone.
}

browser.status.keptwaiting = { $place ->
   *[computer] disimpan di komputer ini, menunggu masuk ke jurnal Anda
    [iphone] disimpan di iphone ini, menunggu masuk ke jurnal Anda
    [ipad] disimpan di ipad ini, menunggu masuk ke jurnal Anda
}

browser.status.lastpages = halaman terakhir sudah sampai di jurnal Anda

browser.status.lostbrowsers = sebagian dari apa yang Anda bagikan dari browser Anda tidak dapat disimpan, sehingga tidak akan masuk ke jurnal Anda. detailnya ada di aplikasi solstone.

browser.status.lostthis = sebagian dari apa yang Anda bagikan dari browser ini tidak dapat disimpan, sehingga tidak akan masuk ke jurnal Anda.

browser.status.noroom = tidak ada ruang lagi saat ini

browser.status.nosites = belum ada situs

browser.status.nothingfrombrowser = tidak ada hal baru yang diterima dari browser ini

browser.status.nothingnew = tidak ada hal baru yang diterima

browser.status.nothingrightnow = tidak ada hal baru yang diterima saat ini

browser.status.nothingwaiting = tidak ada yang menunggu masuk ke jurnal Anda

browser.status.notpaired = { $place ->
   *[computer] pasangkan aplikasi solstone di komputer ini dengan jurnal Anda, lalu kembali ke sini.
    [iphone] pasangkan aplikasi solstone di iphone ini dengan jurnal Anda dan konfirmasi tanda jurnal Anda, lalu kembali ke sini.
    [ipad] pasangkan aplikasi solstone di ipad ini dengan jurnal Anda dan konfirmasi tanda jurnal Anda, lalu kembali ke sini.
}

browser.status.notpairedheadline = aplikasi solstone belum dipasangkan

browser.status.notreaching = tidak terhubung ke jurnal Anda

browser.status.nowordyet = belum ada kabar apakah sudah sampai di jurnal Anda

browser.status.openandadd = buka situs yang ingin dibagikan lalu pilih tambahkan situs ini.

browser.status.pagesoff = halaman browser nonaktif di aplikasi solstone

browser.status.pausedhere = dijeda di browser ini

browser.status.pausedoesnthold = jeda tidak menahan apa yang sudah diterima.

browser.status.pressure = apa yang Anda bagikan dari browser ini sedang menunggu diterima aplikasi solstone. halaman baru diterima lagi setelah ada ruang.

browser.status.reaching = terhubung ke jurnal Anda

browser.status.readthenchoose = baca apa yang diterima ekstensi solstone, lalu pilih situs pertama Anda.

browser.status.sitesneedattention = { $count ->
   *[other] { $count } situs perlu perhatian
}

browser.status.somecouldnt = beberapa halaman tidak dapat disimpan

browser.status.stopleavinghostout = batalkan pengecualian { $value1 }

browser.status.storefull = { $place ->
   *[computer] ruang di komputer ini untuk halaman yang Anda bagikan dari browser sudah penuh. halaman baru diterima lagi setelah ada ruang. detailnya ada di aplikasi solstone.
    [iphone] ruang di iphone ini untuk halaman Safari sudah penuh. buka aplikasi solstone untuk mengosongkan ruang.
    [ipad] ruang di ipad ini untuk halaman Safari sudah penuh. buka aplikasi solstone untuk mengosongkan ruang.
}

browser.status.turnpageson = aktifkan kembali halaman browser di bawah sumber pada pengaturan aplikasi solstone.

browser.status.unavailable = status tidak tersedia

browser.status.unavailablereason = ekstensi solstone tidak dapat menampilkan statusnya saat ini.

browser.status.untilanswers = tidak ada yang diterima sampai aplikasi menjawab

browser.status.untilpaired = tidak ada yang diterima sampai dipasangkan

browser.status.untilroom = tidak ada hal baru yang diterima sampai ada ruang

browser.status.untilsaved = tidak ada hal baru yang diterima sampai ini disimpan

browser.status.untilupdated = tidak ada hal baru yang diterima sampai diperbarui

browser.status.untilyouadd = tidak ada yang diterima sampai Anda menambahkan situs

browser.status.untilyoudo = tidak ada yang diterima sampai Anda menyelesaikannya

browser.status.updateapp = { $place ->
   *[computer] ekstensi ini memerlukan versi aplikasi solstone yang lebih baru di komputer ini. periksa di bawah pembaruan pada pengaturan aplikasi solstone.
    [iphone] perbarui aplikasi solstone di iphone ini.
    [ipad] perbarui aplikasi solstone di ipad ini.
}

browser.status.updateappheadline = perbarui aplikasi solstone

browser.status.updatechecking = { $place ->
   *[computer] aplikasi solstone di komputer ini memerlukan versi ekstensi ini yang lebih baru. { $browser } sedang memeriksanya sekarang.
    [iphone] aplikasi solstone di iphone ini memerlukan versi ekstensi ini yang lebih baru. { $browser } sedang memeriksanya sekarang.
    [ipad] aplikasi solstone di ipad ini memerlukan versi ekstensi ini yang lebih baru. { $browser } sedang memeriksanya sekarang.
}

browser.status.updateextension = perbarui ekstensi solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] aplikasi solstone di komputer ini memerlukan versi ekstensi ini yang lebih baru. di Firefox, buka Ekstensi dan tema, lalu pilih Periksa Versi Baru dari menu roda gigi.
    [iphone] aplikasi solstone di iphone ini memerlukan versi ekstensi ini yang lebih baru. di Firefox, buka Ekstensi dan tema, lalu pilih Periksa Versi Baru dari menu roda gigi.
    [ipad] aplikasi solstone di ipad ini memerlukan versi ekstensi ini yang lebih baru. di Firefox, buka Ekstensi dan tema, lalu pilih Periksa Versi Baru dari menu roda gigi.
}

browser.status.updatepending = { $place ->
   *[computer] aplikasi solstone di komputer ini memerlukan versi ekstensi ini yang lebih baru. { $browser } belum menemukannya; akan memeriksa lagi sendiri.
    [iphone] aplikasi solstone di iphone ini memerlukan versi ekstensi ini yang lebih baru. { $browser } belum menemukannya; akan memeriksa lagi sendiri.
    [ipad] aplikasi solstone di ipad ini memerlukan versi ekstensi ini yang lebih baru. { $browser } belum menemukannya; akan memeriksa lagi sendiri.
}

browser.status.updateready = pembaruan sudah siap.

browser.status.updatesafarimanual = { $place ->
   *[computer] aplikasi solstone di komputer ini memerlukan versi ekstensi ini yang lebih baru. di Safari, ekstensi ini disertakan dalam aplikasi solstone, jadi perbarui aplikasi solstone.
    [iphone] aplikasi solstone di iphone ini memerlukan versi ekstensi ini yang lebih baru. di Safari, ekstensi ini disertakan dalam aplikasi solstone, jadi perbarui aplikasi solstone.
    [ipad] aplikasi solstone di ipad ini memerlukan versi ekstensi ini yang lebih baru. di Safari, ekstensi ini disertakan dalam aplikasi solstone, jadi perbarui aplikasi solstone.
}

browser.status.waitedweek = { $place ->
   *[computer] beberapa halaman dari browser Anda sudah menunggu lebih dari seminggu untuk masuk ke jurnal Anda. halaman tersebut masih disimpan di komputer ini. detailnya ada di aplikasi solstone.
    [iphone] beberapa halaman dari Safari sudah menunggu lebih dari seminggu untuk masuk ke jurnal Anda. halaman tersebut masih disimpan di iphone ini. buka aplikasi solstone untuk memeriksanya.
    [ipad] beberapa halaman dari Safari sudah menunggu lebih dari seminggu untuk masuk ke jurnal Anda. halaman tersebut masih disimpan di ipad ini. buka aplikasi solstone untuk memeriksanya.
}

browser.status.waitedweekheadline = beberapa halaman sudah menunggu lebih dari seminggu

browser.status.fencednotgranted = { $surface ->
   *[default] belum ada situs di daftar Anda yang memiliki izin sendiri di browser ini. izinkan situs tersebut di pengaturan browser, atau buka situs baru yang ingin Anda bagikan lalu pilih tambahkan situs ini.
    [safari-mobile] belum ada situs di daftar Anda yang memiliki izin sendiri di browser ini. izinkan situs tersebut di Pengaturan, di bawah App, Safari, Ekstensi, solstone, atau buka situs baru yang ingin Anda bagikan lalu pilih tambahkan situs ini.
}

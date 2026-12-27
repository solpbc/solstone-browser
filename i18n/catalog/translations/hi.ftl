browser.about.block = solstone एक्सटेंशन { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    [one] { $count } दिन पहले
   *[other] { $count } दिन पहले
}

browser.about.extensionversion = solstone एक्सटेंशन { $value1 }

browser.about.hoursago = { $count ->
    [one] { $count } घंटे पहले
   *[other] { $count } घंटे पहले
}

browser.about.journalunknown = जर्नल का वर्शन मालूम नहीं

browser.about.justnow = अभी-अभी

browser.about.lastseen = { $space }· आखिरी बार दिखा { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    [one] { $count } मिनट पहले
   *[other] { $count } मिनट पहले
}

browser.brand.name = solstone

browser.chrome.addthissite = यह साइट जोड़ें

browser.chrome.dismiss = बंद करें

browser.chrome.inyourbrowser = आपके ब्राउज़र में

browser.chrome.itgoesto = जहाँ जाता है

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] किसी साइट को शामिल करने के लिए Safari में solstone की वेबसाइट सेटिंग्स में उसके लिए "Allow" चुनें।
    [safari-mobile] किसी साइट को शामिल करने के लिए "Settings" में "Apps", "Safari", "Extensions", "solstone" खोलें और उसके लिए "Allow" चुनें।
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] Safari की वेबसाइट सेटिंग्स में जिस साइट के लिए "Deny" चुना गया है, वह बंद रहती है।
    [safari-mobile] "Settings" में "Apps", "Safari", "Extensions", "solstone" के तहत जिस साइट के लिए "Deny" चुना गया है, वह बंद रहती है।
}

browser.copy.addblockedbelow = जब तक Safari में { $under } की अनुमति है, तब तक वह { $arg1 } के बारे में नहीं पूछेगा। { $arg3 } जोड़ने के लिए Safari की वेबसाइट सेटिंग्स में उसके लिए "Allow" चुनें।

browser.copy.adddenied = अनुमति नहीं मिली। कुछ नहीं जोड़ा गया।

browser.copy.added = { $scope ->
   *[exact] { $host } जोड़ दिया गया।
    [whole] { $host } की सभी साइटें और पेज जोड़ दिए गए।
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host } जोड़ दिया गया।
    [whole] { $host } की सभी साइटें और पेज जोड़ दिए गए।
}

browser.copy.addhelp = bank.com जोड़ने पर उसकी हर साइट और हर पेज साझा होता है, जैसे www.bank.com और login.bank.com। सिर्फ़ कोई हिस्सा साझा करना हो तो उसका पता जोड़ें, जैसे mail.google.com।

browser.copy.addhelpjoined = { $browser ->
    [firefox] Firefox की अपनी सेटिंग्स में जिस साइट की अनुमति है, वह भी चालू है।
    [edge] Edge की अपनी सेटिंग्स में जिस साइट की अनुमति है, वह भी चालू है।
    [chrome] Chrome की अपनी सेटिंग्स में जिस साइट की अनुमति है, वह भी चालू है।
    [safari] Safari की अपनी सेटिंग्स में जिस साइट की अनुमति है, वह भी चालू है।
   *[other] आपके ब्राउज़र की अपनी सेटिंग्स में जिस साइट की अनुमति है, वह भी चालू है।
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] Firefox की अपनी सेटिंग्स में जिस साइट की अनुमति देते हैं, वह यहाँ भी जुड़ जाती है।
    [edge] Edge की अपनी सेटिंग्स में जिस साइट की अनुमति देते हैं, वह यहाँ भी जुड़ जाती है।
    [chrome] Chrome की अपनी सेटिंग्स में जिस साइट की अनुमति देते हैं, वह यहाँ भी जुड़ जाती है।
    [safari] Safari की अपनी सेटिंग्स में जिस साइट की अनुमति देते हैं, वह यहाँ भी जुड़ जाती है।
   *[other] अपने ब्राउज़र की सेटिंग्स में जिस साइट की अनुमति देते हैं, वह यहाँ भी जुड़ जाती है।
}

browser.copy.addnotnow = अभी साइट नहीं जोड़ सकते। वजह ऊपर दी गई है।

browser.copy.allowin = { $browser ->
    [firefox] Firefox में अनुमति दें
    [edge] Edge में अनुमति दें
    [chrome] Chrome में अनुमति दें
    [safari] Safari में अनुमति दें
   *[other] अपने ब्राउज़र में अनुमति दें
}

browser.copy.allowsallofbutthe = { $value1 } पूरे { $value2 } की अनुमति देता है, लेकिन solstone एक्सटेंशन सिर्फ़ आपके जोड़े हुए हिस्से से सामग्री लेता है। पूरा साझा करने पर मेल और चैट साइटों के संदेश और आपके लिखे हुए लेकिन अभी तक न भेजे गए शब्द भी शामिल हो सकते हैं। यह सब आपके जर्नल में जाता है।

browser.copy.allowseverywebsitesoevery = { $value1 } हर वेबसाइट की अनुमति देता है, इसलिए आपने जिन्हें शामिल नहीं किया है उनके अलावा सभी साइटें चालू हैं।

browser.copy.allowsmoreofsomesites = { $value1 } आपकी जोड़ी हुई कुछ साइटों के और हिस्सों की भी अनुमति देता है, जैसे { $value2 }। लेकिन solstone एक्सटेंशन सिर्फ़ आपके जोड़े हुए हिस्सों से सामग्री लेता है। इन्हें पूरा साझा करने पर मेल और चैट साइटों के संदेश और आपके लिखे हुए लेकिन अभी तक न भेजे गए शब्द भी शामिल हो सकते हैं। यह सब आपके जर्नल में जाता है।

browser.copy.allowsmorethanyoursites = { $value1 } आपकी साइटों के अलावा और भी साइटों की अनुमति देता है। { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } हर वेबसाइट पर solstone एक्सटेंशन की अनुमति देता है, लेकिन एक्सटेंशन सिर्फ़ आपकी जोड़ी हुई साइटों से सामग्री लेता है। हर साइट साझा करने पर मेल और चैट साइटों के संदेश और आपके लिखे हुए लेकिन अभी तक न भेजे गए शब्द भी शामिल होते हैं। यह सब आपके जर्नल में जाता है।

browser.copy.allowsthesolstoneextensionon2 = { $value1 } उन साइटों पर भी solstone एक्सटेंशन की अनुमति देता है जिन्हें आपने नहीं जोड़ा है, जैसे { $value2 }। लेकिन एक्सटेंशन सिर्फ़ आपकी जोड़ी हुई साइटों से सामग्री लेता है। इन्हें साझा करने पर मेल और चैट साइटों के संदेश और आपके लिखे हुए लेकिन अभी तक न भेजे गए शब्द भी शामिल हो सकते हैं। यह सब आपके जर्नल में जाता है।

browser.copy.allsitesandpagesare = { $value1 } की सभी साइटें और पेज फिर शामिल हैं।

browser.copy.alreadyallowseverywebsiteso = { $value1 } पहले से हर वेबसाइट की अनुमति देता है, इसलिए सहमति देने पर हर साइट साझा होगी। एक-एक करके साइटें चुनने के लिए पहले { $value2 } में यह सेटिंग बदलें।

browser.copy.appleftoutaway = solstone ऐप भी इसे शामिल नहीं करता।

browser.copy.appleftoutsiteson = आपके जर्नल से बाहर, स्क्रीन और गतिविधि में दिखने वाली इस ब्राउज़र विंडो समेत।

browser.copy.appleftoutunreadable = solstone एक्सटेंशन इसे शामिल नहीं करता। solstone ऐप अभी { $value1 } के पेजों के पते नहीं पढ़ पा रहा है। जब तक ऐप उन्हें पढ़ नहीं पाता, वह आपकी स्क्रीन से ली जाने वाली सामग्री में { $value1 } को शामिल नहीं करता।

browser.copy.apponlyleftout = solstone ऐप में शामिल नहीं है

browser.copy.browsername = { $brand ->
        [firefox] Firefox
        [edge] Edge
        [chrome] Chrome
        [safari] Safari
       *[other] आपका ब्राउज़र
    }

browser.copy.checkagain = फिर जाँचें

browser.copy.checking = { $browser ->
    [firefox] Firefox की जाँच जारी है…
    [edge] Edge की जाँच जारी है…
    [chrome] Chrome की जाँच जारी है…
    [safari] Safari की जाँच जारी है…
   *[other] आपके ब्राउज़र की जाँच जारी है…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] Firefox की अनुमतियाँ जाँची नहीं जा सकीं। फिर कोशिश करें।
    [edge] Edge की अनुमतियाँ जाँची नहीं जा सकीं। फिर कोशिश करें।
    [chrome] Chrome की अनुमतियाँ जाँची नहीं जा सकीं। फिर कोशिश करें।
    [safari] Safari की अनुमतियाँ जाँची नहीं जा सकीं। फिर कोशिश करें।
   *[other] आपके ब्राउज़र की अनुमतियाँ जाँची नहीं जा सकीं। फिर कोशिश करें।
}

browser.copy.couldntstart = आपकी साइटों पर शुरू नहीं हो सका

browser.copy.deniednote = { $surface ->
   *[safari-desktop] इसे शामिल करने के लिए Safari की वेबसाइट सेटिंग्स में इसके लिए "Allow" चुनें।
    [safari-mobile] इसे शामिल करने के लिए "Settings" में "Apps", "Safari", "Extensions", "solstone" खोलें और इसके लिए "Allow" चुनें।
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox इस एक्सटेंशन को इन साइटों से सामग्री लेने की अनुमति नहीं देता:
    [edge] Edge इस एक्सटेंशन को इन साइटों से सामग्री लेने की अनुमति नहीं देता:
    [chrome] Chrome इस एक्सटेंशन को इन साइटों से सामग्री लेने की अनुमति नहीं देता:
    [safari] Safari इन साइटों की अनुमति नहीं देता, इसलिए इनसे सामग्री नहीं ली जाती:
   *[other] आपका ब्राउज़र इस एक्सटेंशन को इन साइटों से सामग्री लेने की अनुमति नहीं देता:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox इस साइट की अनुमति नहीं दे रहा है
    [edge] Edge इस साइट की अनुमति नहीं दे रहा है
    [chrome] Chrome इस साइट की अनुमति नहीं दे रहा है
    [safari] Safari इस साइट की अनुमति नहीं दे रहा है
   *[other] आपका ब्राउज़र इस साइट की अनुमति नहीं दे रहा है
}

browser.copy.desktopactivityon = solstone एक्सटेंशन इस साइट से सामग्री नहीं ले रहा है। इस ब्राउज़र की गतिविधि फिर भी आपके जर्नल में जाती है।

browser.copy.desktopscreenon = solstone एक्सटेंशन इस साइट से सामग्री नहीं ले रहा है। आपकी स्क्रीन फिर भी आपके जर्नल में जाती है।

browser.copy.disclosure = { $place ->
   *[computer] यह कहाँ जाता है: इस ब्राउज़र से सामग्री सिर्फ़ इसी कंप्यूटर पर solstone ऐप तक जाती है। वहाँ से यह उसी लिंक के ज़रिए आपके जर्नल में जाती है जिसका इस्तेमाल solstone ऐप पहले से करता है।
    [iphone] यह कहाँ जाता है: इस ब्राउज़र से सामग्री सिर्फ़ इसी iPhone पर solstone ऐप तक जाती है। वहाँ से यह उसी लिंक के ज़रिए आपके जर्नल में जाती है जिसका इस्तेमाल solstone ऐप पहले से करता है। solstone ऐप बंद होने पर भी solstone एक्सटेंशन उन साइटों से सामग्री लेता रहता है जिनकी आपने अनुमति दी है। यह सामग्री इसी iPhone पर रहती है और अगली बार solstone ऐप खोलने पर आपके जर्नल में जाती है।
    [ipad] यह कहाँ जाता है: इस ब्राउज़र से सामग्री सिर्फ़ इसी iPad पर solstone ऐप तक जाती है। वहाँ से यह उसी लिंक के ज़रिए आपके जर्नल में जाती है जिसका इस्तेमाल solstone ऐप पहले से करता है। solstone ऐप बंद होने पर भी solstone एक्सटेंशन उन साइटों से सामग्री लेता रहता है जिनकी आपने अनुमति दी है। यह सामग्री इसी iPad पर रहती है और अगली बार solstone ऐप खोलने पर आपके जर्नल में जाती है।
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] solstone एक्सटेंशन में कभी भी रोक सकते हैं। solstone ऐप को रोकने पर यह एक्सटेंशन भी रुक जाता है, जब तक कि आप सेटिंग्स में यह विकल्प बंद न कर दें। रोकने से पहले ली जा चुकी सामग्री नहीं रुकती। कोई साइट हटाने पर उससे नई सामग्री नहीं आती। जो पहले से आपके जर्नल में है, वह वहीं रहता है।
    [mobile] solstone एक्सटेंशन में कभी भी रोक सकते हैं। रोकने से पहले ली जा चुकी सामग्री नहीं रुकती। कोई साइट हटाने पर उससे नई सामग्री नहीं आती। जो पहले से आपके जर्नल में है, वह वहीं रहता है।
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] solstone एक्सटेंशन निजी विंडो से कुछ भी नहीं लेता, भले ही आपका ब्राउज़र वहाँ इसे चलने दे। यह सिर्फ़ इस एक्सटेंशन पर लागू है।
    [mobile] solstone एक्सटेंशन निजी ब्राउज़िंग से कुछ भी नहीं लेता, भले ही Safari वहाँ इसे चलने दे। यह सिर्फ़ इस एक्सटेंशन पर लागू है।
}

browser.copy.disclosurerest = आपके ब्राउज़र में जिन साइटों की आपने अनुमति दी है, solstone एक्सटेंशन उन्हीं से सामग्री लेता है। इनमें हर साइट शामिल हो सकती है। उन साइटों पर जब कोई टैब खुला होता है, तो एक्सटेंशन पेज का टेक्स्ट और उसके लेआउट की रूपरेखा लेता है। यह सब आपके जर्नल में जाता है:
    - दिखने वाला टेक्स्ट, स्क्रॉल करने पर दिखने वाला टेक्स्ट, पीछे खुले टैब का टेक्स्ट, स्क्रीन रीडर और टूलटिप के लिए पेज के कुछ लेबल, और वह टेक्स्ट जो पेज में है लेकिन आपको दिखता नहीं
    - हर पेज का पता, ? या # के बाद का हिस्सा छोड़कर, उसका शीर्षक, आप उस पर कब थे, और उसके लिंक किन साइटों पर जाते हैं
    - टैब सामने था या नहीं, उसकी विंडो सक्रिय थी या नहीं, ऑडियो या वीडियो चल रहा था या नहीं, पेज की भाषा, ब्राउज़र का नाम और टैब कितनी देर से खुला था
    - मेल या चैट साइट पर आपके संदेश
    - आपके लिखे हुए लेकिन अभी तक न भेजे गए कुछ शब्द, और साइट पर दिखने वाली कोई भी चीज़, भले ही आप उसे गुप्त मानते हों, जैसे ईमेल में कोई कोड{ $blank }पिक्सेल कभी नहीं लिए जाते। मूल HTML कभी नहीं लिया जाता। जिन साइटों को आप शामिल नहीं करते, उनसे सामग्री नहीं ली जाती, लेकिन उनके पेजों के अंदर दिखाई गई दूसरी साइटों से ली जाती है।{ $blank }कोई ऐनालिटिक्स नहीं। कोई टेलीमेट्री नहीं। एक्सटेंशन अपने सर्वर से संपर्क नहीं करता। किसी व्यक्ति की गिनती नहीं होती।

browser.copy.extensionleftout = solstone एक्सटेंशन इसे शामिल नहीं करता।

browser.copy.failadd = साइट नहीं जुड़ी। फिर कोशिश करें।

browser.copy.failedbody = { $browser ->
    [firefox] Firefox में हर साइट चालू करते समय कुछ गड़बड़ी हुई।
    [edge] Edge में हर साइट चालू करते समय कुछ गड़बड़ी हुई।
    [chrome] Chrome में हर साइट चालू करते समय कुछ गड़बड़ी हुई।
    [safari] Safari में हर साइट चालू करते समय कुछ गड़बड़ी हुई।
   *[other] आपके ब्राउज़र में हर साइट चालू करते समय कुछ गड़बड़ी हुई।
}

browser.copy.failgeneric = कुछ गड़बड़ी हुई। फिर कोशिश करें।

browser.copy.failleftout = यह साइट शामिल नहीं है। पहले इसे फिर शामिल करें।

browser.copy.failpage = इस साइट का एक पेज रखा नहीं जा सका

browser.copy.failpageretry = इस साइट का एक पेज रखा नहीं जा सका। पेज बदलने पर एक्सटेंशन फिर कोशिश करेगा।

browser.copy.failrestartsite = इस साइट पर शुरू नहीं हो सका। इसे हटाकर फिर जोड़ें।

browser.copy.failsave = सहेजा नहीं जा सका। फिर कोशिश करें।

browser.copy.failsetupfirst = पहले सेटअप पूरा करें।

browser.copy.failsite = इस साइट पर कुछ गड़बड़ी हुई

browser.copy.failsitefull = अभी इस साइट से और सामग्री के लिए जगह नहीं है

browser.copy.fielderror = वेबसाइट का पता डालें, जैसे mail.google.com।

browser.copy.hostalready = { $host } पहले से आपकी सूची में है।

browser.copy.hostremoved = { $host } हटा दिया गया। वहाँ से नई सामग्री नहीं आएगी। जो पहले से आपके जर्नल में है, वह वहीं रहेगा।

browser.copy.isleftoutstopleaving = { $value1 } शामिल नहीं है। पहले इसे फिर शामिल करें।

browser.copy.isnolongerleftout = { $value1 } फिर शामिल है।

browser.copy.isntallowingeverywebsite = { $value1 } हर वेबसाइट की अनुमति नहीं देता

browser.copy.leaveouthelp = bank.com को शामिल न करने पर उसकी कोई भी साइट या पेज शामिल नहीं होता, जैसे www.bank.com और login.bank.com। यह तब भी लागू है जब वे किसी दूसरे पेज में दिखते हैं। इसके पेजों में दिखाई गई दूसरी साइटें अब भी साझा होती हैं, सिवाय उनके जिन्हें आप भी शामिल नहीं करते।

browser.copy.leaveoutneedsaccess = साइटों को शामिल न करने के लिए solstone ऐप की सेटिंग्स में ऐक्सेसिबिलिटी की अनुमति दें।

browser.copy.leaveoutnote = { $scope ->
   *[exact] इसे शामिल न करने पर { $host } शामिल नहीं होगा। इसके पेजों में दिखाई गई दूसरी साइटें साझा होती रहेंगी।
    [whole] इसे शामिल न करने पर { $host } की कोई भी साइट या पेज शामिल नहीं होगा। इनमें दिखाई गई दूसरी साइटें साझा होती रहेंगी।
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host } शामिल नहीं है। इसके पेजों में दिखाई गई दूसरी साइटें साझा होती रहेंगी।
    [whole] { $host } की कोई भी साइट या पेज शामिल नहीं है। इनमें दिखाई गई दूसरी साइटें साझा होती रहेंगी।
}

browser.copy.leftoutsummary = { $count ->
    [one] { $count } साइट शामिल नहीं
   *[other] { $count } साइटें शामिल नहीं
}

browser.copy.linuxcantreach = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप शुरू करें। अगर यह पहले से चल रहा है, तो { $doctor } से पता चलेगा कि क्या गड़बड़ी है।
    [iphone] इस iPhone पर solstone ऐप शुरू करें। अगर यह पहले से चल रहा है, तो { $doctor } से पता चलेगा कि क्या गड़बड़ी है।
    [ipad] इस iPad पर solstone ऐप शुरू करें। अगर यह पहले से चल रहा है, तो { $doctor } से पता चलेगा कि क्या गड़बड़ी है।
}

browser.copy.linuxintakeoff = { $cmd } से इन्हें फिर चालू करें।

browser.copy.linuxstep1intake = { $cmd } से इन्हें चालू करें।

browser.copy.linuxupdate = { $place ->
   *[computer] इस कंप्यूटर पर एक्सटेंशन के लिए solstone ऐप का नया वर्शन चाहिए। उसे पाने के लिए { $cmd } चलाएँ।
    [iphone] इस iPhone पर एक्सटेंशन के लिए solstone ऐप का नया वर्शन चाहिए। उसे पाने के लिए { $cmd } चलाएँ।
    [ipad] इस iPad पर एक्सटेंशन के लिए solstone ऐप का नया वर्शन चाहिए। उसे पाने के लिए { $cmd } चलाएँ।
}

browser.copy.nowallowseverywebsiteevery = { $value1 } अब हर वेबसाइट की अनुमति देता है। जिन्हें आप शामिल नहीं करते, उनके अलावा हर साइट चालू है।

browser.copy.onlythesitesalreadyallows = सिर्फ़ वे साइटें चालू हैं जिनकी { $value1 } पहले से अनुमति देता है।

browser.copy.permissionschanged = { $browser ->
    [firefox] सहेजते समय Firefox की अनुमतियाँ बदल गईं। फिर कोशिश करें।
    [edge] सहेजते समय Edge की अनुमतियाँ बदल गईं। फिर कोशिश करें।
    [chrome] सहेजते समय Chrome की अनुमतियाँ बदल गईं। फिर कोशिश करें।
    [safari] सहेजते समय Safari की अनुमतियाँ बदल गईं। फिर कोशिश करें।
   *[other] सहेजते समय आपके ब्राउज़र की अनुमतियाँ बदल गईं। फिर कोशिश करें।
}

browser.copy.privatenote = { $surface ->
   *[desktop] यह एक्सटेंशन निजी ब्राउज़िंग से कुछ नहीं लेता।
    [mobile] यह एक्सटेंशन निजी ब्राउज़िंग से कुछ नहीं लेता।
}

browser.copy.privatestate = { $surface ->
   *[desktop] निजी विंडो
    [mobile] निजी ब्राउज़िंग
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox इस पेज पर एक्सटेंशन चलने नहीं देता
    [edge] Edge इस पेज पर एक्सटेंशन चलने नहीं देता
    [chrome] Chrome इस पेज पर एक्सटेंशन चलने नहीं देता
    [safari] Safari इस पेज पर एक्सटेंशन चलने नहीं देता
   *[other] आपका ब्राउज़र इस पेज पर एक्सटेंशन चलने नहीं देता
}

browser.copy.returnnote = इस पेज पर लौटने पर यह फिर जाँच करता है।

browser.copy.sharegoesin = { $arg1 } अब वहाँ से साझा की गई सामग्री आपके जर्नल में जाती है।

browser.copy.sharegoesinnow = { $arg1 } अब वहाँ से साझा की गई सामग्री आपके जर्नल में जाती है।

browser.copy.sharingallcount = { $count ->
    [one] { $count } साइट शामिल नहीं
   *[other] { $count } साइटें शामिल नहीं
}

browser.copy.sharingevery = हर साइट

browser.copy.sheettitle = { $scope ->
   *[exact] क्या { $host } जोड़ें?
    [whole] क्या { $host } की सभी साइटें और पेज जोड़ें?
}

browser.copy.sownsettingsdont = { $value1 } की अपनी सेटिंग्स में वे साइटें नहीं दिखतीं जिन्हें आप शामिल नहीं करते। वे solstone की अपनी सूची में हैं।

browser.copy.step1cantreach = { $place ->
   *[computer] solstone एक्सटेंशन इस कंप्यूटर पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। अगर solstone ऐप इस कंप्यूटर पर अभी नहीं है, तो उसे { $site } से पाएँ। solstone ऐप का जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
    [iphone] solstone एक्सटेंशन इस iPhone पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। अगर solstone ऐप इस iPhone पर अभी नहीं है, तो उसे { $site } से पाएँ। solstone ऐप का जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
    [ipad] solstone एक्सटेंशन इस iPad पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। अगर solstone ऐप इस iPad पर अभी नहीं है, तो उसे { $site } से पाएँ। solstone ऐप का जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
}

browser.copy.step1intakeoff = solstone ऐप की सेटिंग्स में "डेटा स्रोत" के तहत इन्हें चालू करें। यह पेज अपने आप आगे बढ़ेगा।

browser.copy.step1notpaired = { $place ->
   *[computer] इस कंप्यूटर के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ। जोड़ी बनते ही यह पेज अपने आप आगे बढ़ेगा।
    [iphone] इस iPhone के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ और अपने जर्नल के निशान की पुष्टि करें। पुष्टि होते ही यह पेज अपने आप आगे बढ़ेगा।
    [ipad] इस iPad के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ और अपने जर्नल के निशान की पुष्टि करें। पुष्टि होते ही यह पेज अपने आप आगे बढ़ेगा।
}

browser.copy.step1openapp = { $place ->
   *[computer] solstone एक्सटेंशन इस कंप्यूटर पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। आगे बढ़ने के लिए solstone ऐप खोलें। जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
    [iphone] solstone एक्सटेंशन इस iPhone पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। solstone ऐप अभी जवाब नहीं दे रहा है। एक्सटेंशन अपने आप फिर कोशिश करेगा और जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
    [ipad] solstone एक्सटेंशन इस iPad पर solstone ऐप के साथ काम करता है। ऐप के बिना कोई सामग्री नहीं ली जाती। solstone ऐप अभी जवाब नहीं दे रहा है। एक्सटेंशन अपने आप फिर कोशिश करेगा और जवाब मिलते ही यह पेज अपने आप आगे बढ़ेगा।
}

browser.copy.step2pending = ऊपर का चरण पूरा होने के बाद इस पर सहमति दे सकेंगे।

browser.copy.stepextensionsleft = बाईं ओर "Extensions" में solstone चुनें।

browser.copy.stepforother = "For other websites" के लिए "Allow" चुनें।

browser.copy.stepotherwebsites = "For other websites" के लिए "Allow" चुनें।

browser.copy.stepsafariwebsites = Safari में "Safari › Settings" चुनें, फिर "Websites" खोलें।

browser.copy.stepsettingsapps = "Settings" में क्रम से "Apps", "Safari", "Extensions" और "solstone" खोलें।

browser.copy.stillallowseverywebsite = { $value1 } अब भी हर वेबसाइट की अनुमति देता है।

browser.copy.stillisntallowingevery = { $value1 } अब भी हर वेबसाइट की अनुमति नहीं देता।

browser.copy.thesolstoneextensionleavesit = solstone एक्सटेंशन इसे शामिल नहीं करता। solstone ऐप आपकी स्क्रीन पर { $value1 } की विंडो की जाँच नहीं करता।

browser.copy.truncation = इस साइट से साझा की गई कुछ सामग्री इतनी लंबी थी कि उसे रखा नहीं जा सका

browser.copy.tryagain = फिर कोशिश करें

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] Safari की वेबसाइट सेटिंग्स में इसके लिए "Deny" चुना गया है, तो इससे सामग्री नहीं ली जाती।
    [safari-mobile] "Settings" में "Apps", "Safari", "Extensions", "solstone" के तहत इसके लिए "Deny" चुना गया है, तो इससे सामग्री नहीं ली जाती।
}

browser.copy.unknownstate = यह एक्सटेंशन इस पेज तक नहीं पहुँच सकता

browser.copy.warm1 = solstone में आपका स्वागत है।

browser.copy.warm2 = आप solstone ऐप के साथ जो साझा करें, ऐप उसे लेता है और वह सब आपके जर्नल में जाता है।

browser.copy.warm3 = आपका जर्नल हमेशा निजी है, सिर्फ़ आपका।

browser.extension.addingsitecoversevery = कोई साइट जोड़ने पर उसके तहत आने वाली हर साइट और हर पेज शामिल होता है।

browser.extension.clearedextensionsstorage = आपने इस एक्सटेंशन का स्टोरेज साफ़ किया है। इसलिए यह रुका हुआ है और जिन साइटों को आपने शामिल नहीं किया था, वे अब शामिल हैं। फिर शुरू करने पर Safari से अनुमति पाने वाली हर साइट की सामग्री आपके जर्नल में जाती है।

browser.extension.clearedextensionsstorage2 = आपने इस एक्सटेंशन का स्टोरेज साफ़ किया है, इसलिए यह रुका हुआ है। फिर शुरू करने पर Safari की अनुमति वाली हर साइट की सामग्री आपके जर्नल में जाती है, सिवाय उनके जिन्हें आपने solstone ऐप में शामिल नहीं किया है।

browser.extension.enterwebsiteaddresslike = वेबसाइट का पता डालें, जैसे bank.com।

browser.extension.everysiteoffexcept = एक-एक करके जोड़ी गई साइटों के अलावा हर साइट बंद है।

browser.extension.everysiteoffincluding = हर साइट बंद है, वे भी जिन्हें आपने एक-एक करके जोड़ा था। किसी साइट को फिर साझा करने के लिए उसे जोड़ें।

browser.extension.everywebsiteincludingones = आपके ब्राउज़र की अनुमति मिलने पर हर वेबसाइट, वे भी जिन्हें आप बाद में खोलेंगे। आप साइटें शामिल न कर सकते हैं।

browser.extension.extensiontakesnothingfrom = यह एक्सटेंशन निजी विंडो से कुछ नहीं लेता।

browser.extension.extensiontakesonlysites = यह एक्सटेंशन सिर्फ़ आपकी जोड़ी हुई साइटों से सामग्री लेता है। यह सब आपके जर्नल में जाता है।

browser.extension.onlysitesallowopen = सिर्फ़ वे साइटें जिनकी आप अनुमति देते हैं। कोई साइट खोलें, ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें और "यह साइट जोड़ें" चुनें।

browser.extension.onlysitessafarialready = सिर्फ़ वे साइटें चालू हैं जिनकी Safari पहले से अनुमति देता है। हर साइट साझा करने के लिए:

browser.extension.safaristillisnt = Safari अब भी हर वेबसाइट की अनुमति नहीं देता। "All Websites" या "Other Websites" के लिए "Allow" चुनें।

browser.extension.safaristillisnt2 = Safari अब भी हर वेबसाइट की अनुमति नहीं देता। "For other websites" के लिए "Allow" चुनें।

browser.extension.setallwebsitesother = "All Websites" या "Other Websites" के लिए "Allow" चुनें।

browser.extension.shareall = पूरा साझा करें

browser.extension.sharethemtoo = इन्हें भी साझा करें

browser.extension.sharingeverysiteincludes = हर साइट साझा करने पर मेल और चैट साइटों के संदेश और आपके लिखे हुए लेकिन अभी तक न भेजे गए शब्द भी शामिल होते हैं। यह सब आपके जर्नल में जाता है।

browser.extension.sitesetdenythere = वहाँ जिस साइट के लिए "Deny" चुना गया है, वह बंद रहती है।

browser.extension.solstoneextensionleavesout = solstone एक्सटेंशन इसे शामिल नहीं करता। solstone ऐप ऐक्सेसिबिलिटी की अनुमति मिलने के बाद ही वेबसाइटों को शामिल न करने का विकल्प दे सकता है।

browser.extension.stopsharingeverysite = हर साइट साझा करना बंद करें

browser.extension.stopsharingeverysite2 = हर साइट साझा करना बंद करने के लिए "Settings" में "Apps", "Safari", "Extensions", "solstone" खोलें। "All Websites" या "Other Websites" के लिए "Ask" चुनें।

browser.extension.stopsharingeverysite3 = हर साइट साझा करना बंद करने के लिए Safari की वेबसाइट सेटिंग्स में "For other websites" के लिए "Ask" चुनें।

browser.failure.raw = कुछ गड़बड़ी हुई: { $raw }

browser.labels.onnow = अभी चालू है

browser.labels.opensettings = सेटिंग्स खोलें

browser.labels.updatenow = अभी अपडेट करें

browser.manifest.description = आपकी अनुमति वाली साइटों से solstone एक्सटेंशन पेज का टेक्स्ट, पते और लेआउट की रूपरेखा लेता है। यह सब आपके जर्नल में जाता है।

browser.manifest.safaridescription = आपकी अनुमति वाली साइटों से यह पेज का टेक्स्ट, पते और लेआउट की रूपरेखा लेता है। यह सब आपके जर्नल में जाता है।

browser.options.addasite = साइट जोड़ें

browser.options.addsitesoneat = साइटें एक-एक करके जोड़ें

browser.options.agreeaddsitesone = सहमति दें और साइटें एक-एक करके जोड़ें

browser.options.agreegoon = सहमति दें और आगे बढ़ें

browser.options.agreeshareeverysite = सहमति दें और हर साइट साझा करें

browser.options.choosefirst = पहली साइट चुनें

browser.options.documenttitle = solstone की सेटिंग्स

browser.options.keepmysites = मेरी साइटें रखें

browser.options.leaveout = शामिल न करें

browser.options.leaveoutasite = साइट शामिल न करें

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप की तलाश जारी है…
    [iphone] इस iPhone पर solstone ऐप की तलाश जारी है…
    [ipad] इस iPad पर solstone ऐप की तलाश जारी है…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = रोकें

browser.options.pauseheading = solstone ऐप के साथ रोकें

browser.options.pausehelp = चालू: इस कंप्यूटर पर solstone ऐप रुकने पर यह एक्सटेंशन भी रुक जाता है। बंद: solstone ऐप को रोकने पर भी एक्सटेंशन आपकी साझा की हुई साइटों से सामग्री लेता रहता है। यह सब आपके जर्नल में जाता है।

browser.options.pauselabel = solstone ऐप रुकने पर यह एक्सटेंशन भी रोकें

browser.options.placeholder = mail.google.com

browser.options.readagain = फिर पढ़ें

browser.options.remove = हटाएँ

browser.options.shareeverysite = हर साइट साझा करें

browser.options.siterowaria = { $action ->
   *[remove] { $host } हटाएँ
    [include] { $host } फिर शामिल करें
}

browser.options.stopleavingout = फिर शामिल करें

browser.options.takesin = solstone एक्सटेंशन क्या लेता है

browser.options.version = v{ $version }

browser.options.whatyoushare = आप क्या साझा करते हैं

browser.options.whichsitesdowant = अपने जर्नल में कौन-सी साइटें शामिल करें?

browser.options.yoursites = आपकी साइटें

browser.page.markerstate = { $phase ->
   *[on] चालू
    [paused] रुका हुआ
}

browser.popup.about = जानकारी

browser.popup.added = जोड़ा गया

browser.popup.addedidle = जोड़ दिया गया। टैब खोलें या उसे फिर से लोड करें।

browser.popup.attentionheading = जिन साइटों पर ध्यान देना है

browser.popup.cantadd = यह पेज नहीं जोड़ा जा सकता

browser.popup.copybutton = { $phase ->
   *[copy] कॉपी करें
    [copied] कॉपी हो गई
}

browser.popup.copyfailed = कॉपी नहीं हो सकी। टेक्स्ट चुनें और कॉपी करें।

browser.popup.included = शामिल

browser.popup.leaveoutthis = यह साइट शामिल न करें

browser.popup.leftout = शामिल नहीं है

browser.popup.manage = प्रबंधित करें ›

browser.popup.notadded = जोड़ा नहीं गया

browser.popup.nottakenin = अभी सामग्री नहीं ली जा रही

browser.popup.pauseall = { $phase ->
   *[running] सब रोकें
    [paused] फिर शुरू करें
}

browser.popup.reloadtab = शुरू करने के लिए यह टैब फिर लोड करें

browser.popup.removehost = { $arg1 } हटाएँ

browser.popup.removethis = यह साइट हटाएँ

browser.popup.settings = सेटिंग्स ›

browser.popup.sharing = साझा करना

browser.popup.sitecountallon = { $count ->
    [one] { $count } साइट, सभी चालू
   *[other] { $count } साइटें, सभी चालू
}

browser.popup.sitecountallpaused = { $count ->
    [one] { $count } साइट, सभी रुकी हैं
   *[other] { $count } साइटें, सभी रुकी हैं
}

browser.popup.sitecountmixed = { $count ->
    [one] { $count } साइट, { $on } चालू
   *[other] { $count } साइटें, { $on } चालू
}

browser.popup.sitecountonly = { $count ->
    [one] { $count } साइट
   *[other] { $count } साइटें
}

browser.popup.stopleavinghostout = { $value1 } फिर शामिल करें

browser.popup.stopleavingsiteout = यह साइट फिर शामिल करें

browser.popup.thispage = यह पेज

browser.popup.whattakes = यह क्या लेता है

browser.status.apppausedheadline = { $surface ->
   *[desktop] solstone ऐप रुका हुआ है
    [mobile] solstone ऐप में Safari रुका हुआ है
}

browser.status.apppausednote = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप रुका हुआ है
    [iphone] इस iPhone पर solstone ऐप रुका हुआ है
    [ipad] इस iPad पर solstone ऐप रुका हुआ है
}

browser.status.apppausedreason = { $surface ->
   *[desktop] रोकने से पहले ली जा चुकी सामग्री नहीं रुकती। solstone ऐप से फिर शुरू करें।
    [mobile] रोकने से पहले ली जा चुकी सामग्री नहीं रुकती। solstone ऐप में Safari फिर शुरू करें।
}

browser.status.cantreach = solstone ऐप से कनेक्शन नहीं बन पा रहा

browser.status.cantreachanswering = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप जवाब नहीं दे रहा है। आगे बढ़ने के लिए इसे खोलें।
    [iphone] इस iPhone पर solstone ऐप अभी जवाब नहीं दे रहा है। यह एक्सटेंशन अपने आप फिर कोशिश करेगा।
    [ipad] इस iPad पर solstone ऐप अभी जवाब नहीं दे रहा है। यह एक्सटेंशन अपने आप फिर कोशिश करेगा।
}

browser.status.cantreachgetapp = { $place ->
   *[computer] solstone एक्सटेंशन इस कंप्यूटर पर solstone ऐप के साथ काम करता है। अगर solstone ऐप अभी इस कंप्यूटर पर नहीं है, तो उसे { $site } से पाएँ।
    [iphone] solstone एक्सटेंशन इस iPhone पर solstone ऐप के साथ काम करता है। अगर solstone ऐप अभी इस iPhone पर नहीं है, तो उसे { $site } से पाएँ।
    [ipad] solstone एक्सटेंशन इस iPad पर solstone ऐप के साथ काम करता है। अगर solstone ऐप अभी इस iPad पर नहीं है, तो उसे { $site } से पाएँ।
}

browser.status.cantreachreopen = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप खोलें। अगर वह पहले से खुला है, तो उसकी सेटिंग्स में "डेटा स्रोत" देखें।
    [iphone] इस iPhone पर solstone ऐप अभी जवाब नहीं दे रहा है। यह एक्सटेंशन अपने आप फिर कोशिश करेगा।
    [ipad] इस iPad पर solstone ऐप अभी जवाब नहीं दे रहा है। यह एक्सटेंशन अपने आप फिर कोशिश करेगा।
}

browser.status.changingsites = आपकी साइटों में बदलाव जारी है

browser.status.connecting = solstone ऐप से कनेक्शन बन रहा है

browser.status.finishsetup = सेटअप पूरा करें

browser.status.foundsolstoneapp = solstone ऐप मिल गया

browser.status.foundsolstoneapps = solstone ऐप मिल गया। अभी रुका हुआ है।

browser.status.getapp = solstone ऐप पाएँ

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] अभी आपकी कोई साइट खुली नहीं है।
    [all] अभी आपकी साझा की हुई कोई वेबसाइट खुली नहीं है।
}

browser.status.intakeheld = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप अभी नए पेज नहीं ले रहा है।
    [iphone] इस iPhone पर solstone ऐप अभी नए पेज नहीं ले रहा है।
    [ipad] इस iPad पर solstone ऐप अभी नए पेज नहीं ले रहा है।
}

browser.status.keptfornow = { $place ->
   *[computer] फ़िलहाल इस कंप्यूटर पर रखा गया
    [iphone] फ़िलहाल इस iPhone पर रखा गया
    [ipad] फ़िलहाल इस iPad पर रखा गया
}

browser.status.keptfornowreason = { $place ->
   *[computer] इस ब्राउज़र से साझा की गई आपकी सामग्री फ़िलहाल इसी कंप्यूटर पर रखी गई है। solstone ऐप में ब्यौरा है।
    [iphone] इस ब्राउज़र से साझा की गई आपकी सामग्री फ़िलहाल इसी iPhone पर रखी गई है। solstone ऐप में ब्यौरा है।
    [ipad] इस ब्राउज़र से साझा की गई आपकी सामग्री फ़िलहाल इसी iPad पर रखी गई है। solstone ऐप में ब्यौरा है।
}

browser.status.keptwaiting = { $place ->
   *[computer] इस कंप्यूटर पर रखा है। आपके जर्नल में जाना बाकी है।
    [iphone] इस iPhone पर रखा है। आपके जर्नल में जाना बाकी है।
    [ipad] इस iPad पर रखा है। आपके जर्नल में जाना बाकी है।
}

browser.status.lastpages = आखिरी पेज आपके जर्नल तक पहुँच गए

browser.status.lostbrowsers = आपके ब्राउज़रों से साझा की गई कुछ सामग्री रखी नहीं जा सकी, इसलिए वह आपके जर्नल में नहीं जाएगी। solstone ऐप में ब्यौरा है।

browser.status.lostthis = इस ब्राउज़र से साझा की गई कुछ सामग्री रखी नहीं जा सकी, इसलिए वह आपके जर्नल में नहीं जाएगी।

browser.status.noroom = अभी और जगह नहीं है

browser.status.nosites = अभी कोई साइट नहीं

browser.status.nothingfrombrowser = इस ब्राउज़र से नई सामग्री नहीं ली जाती

browser.status.nothingnew = नई सामग्री नहीं ली जाती

browser.status.nothingrightnow = अभी नई सामग्री नहीं ली जाती

browser.status.nothingwaiting = आपके जर्नल में जाने के लिए कुछ बाकी नहीं

browser.status.notpaired = { $place ->
   *[computer] इस कंप्यूटर के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ, फिर यहाँ लौटें।
    [iphone] इस iPhone के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ और अपने जर्नल के निशान की पुष्टि करें, फिर यहाँ लौटें।
    [ipad] इस iPad के solstone ऐप की अपने जर्नल से जोड़ी बनाएँ और अपने जर्नल के निशान की पुष्टि करें, फिर यहाँ लौटें।
}

browser.status.notpairedheadline = अभी solstone ऐप की जोड़ी नहीं बनी है

browser.status.notreaching = आपके जर्नल तक नहीं पहुँच रहा

browser.status.nowordyet = अभी पता नहीं कि यह आपके जर्नल तक पहुँच रहा है या नहीं

browser.status.openandadd = जिस साइट को साझा करना है, उसे खोलें और "यह साइट जोड़ें" चुनें।

browser.status.pagesoff = solstone ऐप में ब्राउज़र पेज बंद हैं

browser.status.pausedhere = इस ब्राउज़र में रुका हुआ

browser.status.pausedoesnthold = रोकने से पहले ली जा चुकी सामग्री नहीं रुकती।

browser.status.pressure = solstone ऐप को इस ब्राउज़र से साझा की गई सामग्री स्वीकार करनी बाकी है। जगह मिलने पर फिर से नए पेज लिए जाते हैं।

browser.status.reaching = आपके जर्नल तक पहुँच रहा

browser.status.readthenchoose = पढ़ें कि solstone एक्सटेंशन क्या लेता है, फिर अपनी पहली साइट चुनें।

browser.status.sitesneedattention = { $count ->
    [one] { $count } साइट पर ध्यान देना है
   *[other] { $count } साइटों पर ध्यान देना है
}

browser.status.somecouldnt = कुछ पेज रखे नहीं जा सके

browser.status.stopleavinghostout = { $value1 } फिर शामिल करें

browser.status.storefull = { $place ->
   *[computer] आपके ब्राउज़रों से साझा की गई सामग्री के लिए इस कंप्यूटर पर जगह भर गई है। जगह मिलने पर फिर से नए पेज लिए जाते हैं। solstone ऐप में ब्यौरा है।
    [iphone] इस iPhone पर Safari पेजों के लिए जगह भर गई है। जगह बनाने के लिए solstone ऐप खोलें।
    [ipad] इस iPad पर Safari पेजों के लिए जगह भर गई है। जगह बनाने के लिए solstone ऐप खोलें।
}

browser.status.turnpageson = solstone ऐप की सेटिंग्स में "डेटा स्रोत" के तहत ब्राउज़र पेज फिर चालू करें।

browser.status.unavailable = स्थिति उपलब्ध नहीं

browser.status.unavailablereason = solstone एक्सटेंशन अभी अपनी स्थिति नहीं दिखा सकता।

browser.status.untilanswers = जवाब मिलने तक कोई सामग्री नहीं ली जाती

browser.status.untilpaired = जोड़ी बनने तक कोई सामग्री नहीं ली जाती

browser.status.untilroom = जगह मिलने तक नई सामग्री नहीं ली जाती

browser.status.untilsaved = इसे सहेजने तक नई सामग्री नहीं ली जाती

browser.status.untilupdated = अपडेट होने तक नई सामग्री नहीं ली जाती

browser.status.untilyouadd = साइट जोड़ने तक कोई सामग्री नहीं ली जाती

browser.status.untilyoudo = तब तक कोई सामग्री नहीं ली जाती

browser.status.updateapp = { $place ->
   *[computer] इस कंप्यूटर पर एक्सटेंशन के लिए solstone ऐप का नया वर्शन चाहिए। solstone ऐप की सेटिंग्स में "अपडेट" देखें।
    [iphone] इस iPhone पर solstone ऐप अपडेट करें।
    [ipad] इस iPad पर solstone ऐप अपडेट करें।
}

browser.status.updateappheadline = solstone ऐप अपडेट करें

browser.status.updatechecking = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में उसकी तलाश जारी है।
    [iphone] इस iPhone पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में उसकी तलाश जारी है।
    [ipad] इस iPad पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में उसकी तलाश जारी है।
}

browser.status.updateextension = solstone एक्सटेंशन अपडेट करें

browser.status.updatefirefoxmanual =
    { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Firefox में "Extensions and Themes" खोलें और गियर मेनू में "अद्यतन की जाँच करें" चुनें।
    [iphone] इस iPhone पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Firefox में "Extensions and Themes" खोलें और गियर मेनू में "अद्यतन की जाँच करें" चुनें।
    [ipad] इस iPad पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Firefox में "Extensions and Themes" खोलें और गियर मेनू में "अद्यतन की जाँच करें" चुनें।
    }

browser.status.updatepending = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में वह अभी नहीं मिला है। वहाँ अपने आप फिर जाँच होगी।
    [iphone] इस iPhone पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में वह अभी नहीं मिला है। वहाँ अपने आप फिर जाँच होगी।
    [ipad] इस iPad पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। { $browser } में वह अभी नहीं मिला है। वहाँ अपने आप फिर जाँच होगी।
}

browser.status.updateready = अपडेट तैयार है।

browser.status.updatesafarimanual = { $place ->
   *[computer] इस कंप्यूटर पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Safari में यह solstone ऐप के साथ आता है, इसलिए solstone ऐप अपडेट करें।
    [iphone] इस iPhone पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Safari में यह solstone ऐप के साथ आता है, इसलिए solstone ऐप अपडेट करें।
    [ipad] इस iPad पर solstone ऐप को इस एक्सटेंशन का नया वर्शन चाहिए। Safari में यह solstone ऐप के साथ आता है, इसलिए solstone ऐप अपडेट करें।
}

browser.status.waitedweek = { $place ->
   *[computer] आपके ब्राउज़रों के कुछ पेजों को आपके जर्नल में जाने के लिए एक हफ़्ते से ज़्यादा समय से इंतज़ार है। वे अब भी इस कंप्यूटर पर रखे गए हैं। solstone ऐप में इसका विवरण है।
    [iphone] Safari के कुछ पेजों को आपके जर्नल में जाने के लिए एक हफ़्ते से ज़्यादा समय से इंतज़ार है। वे अब भी इस iPhone पर रखे गए हैं। उन्हें देखने के लिए solstone ऐप खोलें।
    [ipad] Safari के कुछ पेजों को आपके जर्नल में जाने के लिए एक हफ़्ते से ज़्यादा समय से इंतज़ार है। वे अब भी इस iPad पर रखे गए हैं। उन्हें देखने के लिए solstone ऐप खोलें।
}

browser.status.waitedweekheadline = कुछ पेज एक हफ़्ते से ज़्यादा समय से बाकी हैं

browser.copy.declineddesktop = { $browser ->
    [firefox] अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Firefox पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।
    [edge] अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Edge पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।
    [chrome] अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Chrome पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।
    [safari] अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Safari पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।
   *[other] अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें आपका ब्राउज़र पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।
    }

browser.copy.declinedipad = अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Safari पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, Safari के एड्रेस बार में एक्सटेंशन बटन से solstone खोलें, और "यह साइट जोड़ें" चुनें।

browser.copy.declinediphone = अनुमति नहीं दी गई। सिर्फ़ वे साइटें चालू हैं जिन्हें Safari पहले से अनुमति देता है। कोई साइट जोड़ने के लिए उसे खोलें, Safari के पेज मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें।

browser.copy.everysiteexcluded = { $count ->
    [one] हर साइट · { $count } शामिल नहीं
   *[other] हर साइट · { $count } शामिल नहीं
    }

browser.copy.step3desktop = { $browser ->
    [firefox] जिस साइट को साझा करना हो उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। Firefox आपसे इसकी अनुमति माँगेगा।
    [edge] जिस साइट को साझा करना हो उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। Edge आपसे इसकी अनुमति माँगेगा।
    [chrome] जिस साइट को साझा करना हो उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। Chrome आपसे इसकी अनुमति माँगेगा।
    [safari] जिस साइट को साझा करना हो उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। Safari आपसे इसकी अनुमति माँगेगा।
   *[other] जिस साइट को साझा करना हो उसे खोलें, अपने ब्राउज़र के टूलबार या एक्सटेंशन मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। आपका ब्राउज़र आपसे इसकी अनुमति माँगेगा।
    }

browser.copy.step3ipad = जिस साइट को साझा करना हो उसे खोलें, Safari के एड्रेस बार में एक्सटेंशन बटन से solstone खोलें, और "यह साइट जोड़ें" चुनें। Safari आपसे इसकी अनुमति माँगेगा।

browser.copy.step3iphone = जिस साइट को साझा करना हो उसे खोलें, Safari के पेज मेनू से solstone खोलें, और "यह साइट जोड़ें" चुनें। Safari आपसे इसकी अनुमति माँगेगा।

browser.status.fencednotgranted = { $surface ->
   *[default] आपकी सूची की किसी भी साइट को अभी तक इस ब्राउज़र में अपनी अलग अनुमति नहीं मिली है। उन्हें ब्राउज़र सेटिंग्स में अनुमति दें, या जिस नई साइट को साझा करना है उसे खोलकर "यह साइट जोड़ें" चुनें।
    [safari-mobile] आपकी सूची की किसी भी साइट को अभी तक इस ब्राउज़र में अपनी अलग अनुमति नहीं मिली है। उन्हें "Settings" में "Apps", "Safari", "Extensions", "solstone" के तहत अनुमति दें, या जिस नई साइट को साझा करना है उसे खोलकर "यह साइट जोड़ें" चुनें।
}

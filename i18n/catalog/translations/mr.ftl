browser.about.block = solstone एक्सटेंशन { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    [one] { $count } दिवसापूर्वी
   *[other] { $count } दिवसांपूर्वी
}

browser.about.extensionversion = solstone एक्सटेंशन { $value1 }

browser.about.hoursago = { $count ->
    [one] { $count } तासापूर्वी
   *[other] { $count } तासांपूर्वी
}

browser.about.journalunknown = जर्नलची आवृत्ती अज्ञात

browser.about.justnow = आत्ताच

browser.about.lastseen = { $space }· शेवटचे दिसले { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    [one] { $count } मिनिटापूर्वी
   *[other] { $count } मिनिटांपूर्वी
}

browser.brand.name = solstone

browser.chrome.addthissite = ही साइट जोडा

browser.chrome.dismiss = डिसमिस करा

browser.chrome.inyourbrowser = तुमच्या ब्राउझरमध्ये

browser.chrome.itgoesto = हे येथे जाते

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] एखादी साइट समाविष्ट करण्यासाठी, Safari च्या वेबसाइट सेटिंग्जमध्ये solstone साठी ती "Allow" वर सेट करा.
    [safari-mobile] एखादी साइट समाविष्ट करण्यासाठी, "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत ती "Allow" वर सेट करा.
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] Safari च्या वेबसाइट सेटिंग्जमध्ये "Deny" वर सेट केलेली साइट बंदच राहते.
    [safari-mobile] "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत "Deny" वर सेट केलेली साइट बंदच राहते.
}

browser.copy.addblockedbelow = { $under } ला अनुमती असताना Safari { $arg1 } विषयी विचारणार नाही. { $arg3 } जोडण्यासाठी, Safari च्या वेबसाइट सेटिंग्जमध्ये ती "Allow" वर सेट करा.

browser.copy.adddenied = परवानगी नाकारली. काहीही जोडले नाही.

browser.copy.added = { $scope ->
   *[exact] { $host } जोडली.
    [whole] सर्व { $host } साइट आणि पेज जोडली.
}

browser.copy.addedjoined = { $scope ->
   *[exact] { $host } जोडली.
    [whole] सर्व { $host } साइट आणि पेज जोडली.
}

browser.copy.addhelp = bank.com जोडल्याने www.bank.com आणि login.bank.com सारख्या bank.com च्या सर्व साइट आणि पेज शेअर होतात. फक्त काही भाग शेअर करायचा असल्यास, mail.google.com सारखा तो पत्ता जोडा.

browser.copy.addhelpjoined = { $browser ->
    [firefox] तुम्ही Firefox च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइटही चालू असते.
    [edge] तुम्ही Edge च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइटही चालू असते.
    [chrome] तुम्ही Chrome च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइटही चालू असते.
    [safari] तुम्ही Safari च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइटही चालू असते.
   *[other] तुम्ही तुमच्या ब्राउझरच्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइटही चालू असते.
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] तुम्ही Firefox च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइट येथेही जोडली जाते.
    [edge] तुम्ही Edge च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइट येथेही जोडली जाते.
    [chrome] तुम्ही Chrome च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइट येथेही जोडली जाते.
    [safari] तुम्ही Safari च्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइट येथेही जोडली जाते.
   *[other] तुम्ही तुमच्या ब्राउझरच्या स्वतःच्या सेटिंग्जमध्ये अनुमती दिलेली साइट येथेही जोडली जाते.
}

browser.copy.addnotnow = आत्ता साइट जोडता येत नाही. वरच्या स्थितीत कारण दिले आहे.

browser.copy.allowin = { $browser ->
    [firefox] Firefox मध्ये अनुमती द्या
    [edge] Edge मध्ये अनुमती द्या
    [chrome] Chrome मध्ये अनुमती द्या
    [safari] Safari मध्ये अनुमती द्या
   *[other] तुमच्या ब्राउझरमध्ये अनुमती द्या
}

browser.copy.allowsallofbutthe = { $value1 } संपूर्ण { $value2 } ला अनुमती देते, पण solstone एक्सटेंशन तुम्ही जोडलेलाच भाग घेते. संपूर्ण साइट शेअर केल्याने मेल आणि चॅट साइटवरील मेसेज आणि तुम्ही टाइप केलेले पण अजून न पाठवलेले शब्द यात येऊ शकतात, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.copy.allowseverywebsitesoevery = { $value1 } प्रत्येक वेबसाइटला अनुमती देते, त्यामुळे तुम्ही वगळलेल्या साइट सोडून प्रत्येक साइट चालू आहे.

browser.copy.allowsmoreofsomesites = { $value1 } तुम्ही जोडलेल्या काही साइटच्या ({ $value2 } सारख्या) जास्त भागाला अनुमती देते, पण solstone एक्सटेंशन तुम्ही जोडलेलेच भाग घेते. त्या पूर्णपणे शेअर केल्याने मेल आणि चॅट साइटवरील मेसेज आणि तुम्ही टाइप केलेले पण अजून न पाठवलेले शब्द यात येऊ शकतात, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.copy.allowsmorethanyoursites = { $value1 } तुमच्या साइटपेक्षा जास्त साइटना अनुमती देते. { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } प्रत्येक वेबसाइटवर solstone एक्सटेंशनला अनुमती देते, पण तुम्ही जोडलेल्याच साइट घेतल्या जातात. प्रत्येक साइट शेअर केल्याने मेल आणि चॅट साइटवरील मेसेज आणि तुम्ही टाइप केलेले पण अजून न पाठवलेले शब्द यात येतात, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.copy.allowsthesolstoneextensionon2 = { $value1 } तुम्ही न जोडलेल्या साइटवरही ({ $value2 } सारख्या) solstone एक्सटेंशनला अनुमती देते, पण तुम्ही जोडलेल्याच साइट घेतल्या जातात. त्या शेअर केल्याने मेल आणि चॅट साइटवरील मेसेज आणि तुम्ही टाइप केलेले पण अजून न पाठवलेले शब्द यात येऊ शकतात, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.copy.allsitesandpagesare = सर्व { $value1 } साइट आणि पेज आता वगळलेली नाहीत.

browser.copy.alreadyallowseverywebsiteso = { $value1 } आधीच प्रत्येक वेबसाइटला अनुमती देते, त्यामुळे संमती दिल्याने प्रत्येक साइट शेअर होते. त्याऐवजी एक-एक साइट निवडण्यासाठी, आधी { $value2 } मध्ये ते बदला.

browser.copy.appleftoutaway = solstone ॲपही ही साइट वगळते.

browser.copy.appleftoutsiteson = तुमच्या स्क्रीनवरील या ब्राउझर विंडो आणि ॲक्टिव्हिटीसह, तुमच्या जर्नलमधून वगळले आहे.

browser.copy.appleftoutunreadable = solstone एक्सटेंशन ही साइट वगळते. solstone ॲपला आत्ता या ब्राउझरचे ({ $value1 }) पेज पत्ते वाचता येत नाहीत, त्यामुळे ते वाचता येईपर्यंत ॲप तुमच्या स्क्रीनवरून जे घेते त्यातून { $value1 } बाहेर राहील.

browser.copy.apponlyleftout = solstone ॲपमध्ये वगळलेले

browser.copy.browsername = { $brand ->
        [firefox] Firefox
        [edge] Edge
        [chrome] Chrome
        [safari] Safari
       *[other] तुमचा ब्राउझर
    }

browser.copy.checkagain = पुन्हा तपासा

browser.copy.checking = { $browser ->
    [firefox] Firefox तपासत आहे…
    [edge] Edge तपासत आहे…
    [chrome] Chrome तपासत आहे…
    [safari] Safari तपासत आहे…
   *[other] तुमचा ब्राउझर तपासत आहे…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] Firefox कशास अनुमती देते ते तपासता आले नाही. पुन्हा प्रयत्न करा.
    [edge] Edge कशास अनुमती देते ते तपासता आले नाही. पुन्हा प्रयत्न करा.
    [chrome] Chrome कशास अनुमती देते ते तपासता आले नाही. पुन्हा प्रयत्न करा.
    [safari] Safari कशास अनुमती देते ते तपासता आले नाही. पुन्हा प्रयत्न करा.
   *[other] तुमचा ब्राउझर कशास अनुमती देतो ते तपासता आले नाही. पुन्हा प्रयत्न करा.
}

browser.copy.couldntstart = तुमच्या साइटवर सुरू करता आले नाही

browser.copy.declineddesktop = { $browser ->
    [firefox] परवानगी नाकारली. फक्त Firefox आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.
    [edge] परवानगी नाकारली. फक्त Edge आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.
    [chrome] परवानगी नाकारली. फक्त Chrome आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.
    [safari] परवानगी नाकारली. फक्त Safari आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.
   *[other] परवानगी नाकारली. फक्त तुमचा ब्राउझर आधीच अनुमती देतो त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.
}

browser.copy.declinedipad = परवानगी नाकारली. फक्त Safari आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, Safari च्या ॲड्रेस बारमधील एक्सटेंशन बटणातून solstone उघडा आणि "ही साइट जोडा" निवडा.

browser.copy.declinediphone = परवानगी नाकारली. फक्त Safari आधीच अनुमती देते त्या साइट चालू आहेत. एखादी साइट जोडण्यासाठी ती उघडा, Safari च्या पेज मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.

browser.copy.deniednote = { $surface ->
   *[safari-desktop] समाविष्ट करण्यासाठी, Safari च्या वेबसाइट सेटिंग्जमध्ये ती "Allow" वर सेट करा.
    [safari-mobile] समाविष्ट करण्यासाठी, "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत ती "Allow" वर सेट करा.
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox या एक्सटेंशनला या साइट घेऊ देत नाही:
    [edge] Edge या एक्सटेंशनला या साइट घेऊ देत नाही:
    [chrome] Chrome या एक्सटेंशनला या साइट घेऊ देत नाही:
    [safari] Safari या साइटना नकार देत आहे, त्यामुळे त्या घेतल्या जात नाहीत:
   *[other] तुमचा ब्राउझर या एक्सटेंशनला या साइट घेऊ देत नाही:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox या साइटला नकार देत आहे
    [edge] Edge या साइटला नकार देत आहे
    [chrome] Chrome या साइटला नकार देत आहे
    [safari] Safari या साइटला नकार देत आहे
   *[other] तुमचा ब्राउझर या साइटला नकार देत आहे
}

browser.copy.desktopactivityon = solstone एक्सटेंशन ही साइट घेत नाहीये. या ब्राउझरची ॲक्टिव्हिटी अजूनही तुमच्या जर्नलमध्ये जाते.

browser.copy.desktopscreenon = solstone एक्सटेंशन ही साइट घेत नाहीये. तुमची स्क्रीन अजूनही तुमच्या जर्नलमध्ये जाते.

browser.copy.disclosure = { $place ->
   *[computer] हे कुठे जाते: या कॉम्प्युटरवरील solstone ॲपशिवाय या ब्राउझरमधून काहीही बाहेर जात नाही. तिथून ते solstone ॲप आधीच वापरत असलेल्या लिंकवरून तुमच्या जर्नलमध्ये जाते.
    [iphone] हे कुठे जाते: या iphone वरील solstone ॲपशिवाय या ब्राउझरमधून काहीही बाहेर जात नाही. तिथून ते solstone ॲप आधीच वापरत असलेल्या लिंकवरून तुमच्या जर्नलमध्ये जाते. solstone ॲप बंद असतानाही तुम्ही अनुमती दिलेल्या साइट solstone एक्सटेंशन घेत राहते. त्याने घेतलेला डेटा या iphone वर प्रतीक्षेत राहतो आणि तुम्ही पुढच्या वेळी solstone ॲप उघडाल तेव्हा तुमच्या जर्नलमध्ये जातो.
    [ipad] हे कुठे जाते: या ipad वरील solstone ॲपशिवाय या ब्राउझरमधून काहीही बाहेर जात नाही. तिथून ते solstone ॲप आधीच वापरत असलेल्या लिंकवरून तुमच्या जर्नलमध्ये जाते. solstone ॲप बंद असतानाही तुम्ही अनुमती दिलेल्या साइट solstone एक्सटेंशन घेत राहते. त्याने घेतलेला डेटा या ipad वर प्रतीक्षेत राहतो आणि तुम्ही पुढच्या वेळी solstone ॲप उघडाल तेव्हा तुमच्या जर्नलमध्ये जातो.
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] solstone एक्सटेंशनमध्ये कधीही पॉज करा. तुम्ही सेटिंग्जमध्ये ते बंद केले नसेल, तर solstone ॲप पॉज केल्याने हे एक्सटेंशनही थांबते. पॉज केल्याने आधीच घेतलेला डेटा रोखला जात नाही. तुम्ही एखादी साइट काढून टाकल्यास, त्यातून काहीही नवीन येत नाही. तुमच्या जर्नलमध्ये आधीच असलेला डेटा तिथेच राहतो.
    [mobile] solstone एक्सटेंशनमध्ये कधीही पॉज करा. पॉज केल्याने आधीच घेतलेला डेटा रोखला जात नाही. तुम्ही एखादी साइट काढून टाकल्यास, त्यातून काहीही नवीन येत नाही. तुमच्या जर्नलमध्ये आधीच असलेला डेटा तिथेच राहतो.
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] तुमचा ब्राउझर तिथे चालण्यास अनुमती देत असला, तरीही solstone एक्सटेंशन खाजगी विंडोमधून काहीही घेत नाही. हे फक्त या एक्सटेंशनला लागू आहे.
    [mobile] Safari तिथे चालण्यास अनुमती देत असले, तरीही solstone एक्सटेंशन खाजगी ब्राउझिंगमधून काहीही घेत नाही. हे फक्त या एक्सटेंशनला लागू आहे.
}

browser.copy.disclosurerest = तुम्ही तुमच्या ब्राउझरमध्ये ज्या साइटना अनुमती देता, त्याच साइट solstone एक्सटेंशन घेते, आणि त्यात प्रत्येक साइट असू शकते. त्या साइटवर, टॅब उघडा असेल तेव्हा हे एक्सटेंशन पेजचा मजकूर आणि ढोबळ मांडणी घेते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते:
    - तुम्हाला दिसणारा मजकूर, स्क्रोल केल्यावर दिसणारा मजकूर, बॅकग्राउंड टॅबमधील मजकूर, स्क्रीन रीडर आणि टूलटिपसाठी पेजने दिलेली काही लेबले, आणि पेजमध्ये असलेला पण तुम्हाला न दिसणारा मजकूर
    - प्रत्येक पेजचा पत्ता (? किंवा # नंतरच्या भागाशिवाय), त्याचे शीर्षक, तुम्ही त्यावर केव्हा होता ते, आणि त्यावरील लिंक कोणत्या साइटकडे जातात ते
    - टॅब समोर होता का, त्याच्या विंडोवर फोकस होता का, ऑडिओ किंवा व्हिडिओ सुरू होता का, पेजची भाषा, कोणता ब्राउझर आहे, आणि टॅब किती वेळ उघडा आहे
    - मेल किंवा चॅट साइटवरील तुमचे मेसेज
    - तुम्ही टाइप केलेले पण अजून न पाठवलेले काही शब्द, आणि साइटने दाखवलेली कोणतीही गोष्ट, जरी ती तुम्हाला गोपनीय वाटत असली तरी (जसे ईमेलमधील कोड){ $blank }पिक्सेल कधीही घेतले जात नाहीत. कच्चा HTML कधीही घेतला जात नाही. तुम्ही वगळलेल्या साइट घेतल्या जात नाहीत, पण त्या पेजमध्ये दिसणाऱ्या इतर साइट तरीही घेतल्या जातात.{ $blank }ॲनालिटिक्स नाही. टेलिमेट्री नाही. हे एक्सटेंशन sol pbc ला काहीही पाठवत नाही. कोणाचीही मोजणी नाही.

browser.copy.everysiteexcluded = { $count ->
    [one] प्रत्येक साइट · { $count } वगळली
   *[other] प्रत्येक साइट · { $count } वगळल्या
}

browser.copy.extensionleftout = solstone एक्सटेंशन ही साइट वगळते.

browser.copy.failadd = साइट जोडता आली नाही. पुन्हा प्रयत्न करा.

browser.copy.failedbody = { $browser ->
    [firefox] Firefox मध्ये प्रत्येक साइट चालू करताना काहीतरी चुकले.
    [edge] Edge मध्ये प्रत्येक साइट चालू करताना काहीतरी चुकले.
    [chrome] Chrome मध्ये प्रत्येक साइट चालू करताना काहीतरी चुकले.
    [safari] Safari मध्ये प्रत्येक साइट चालू करताना काहीतरी चुकले.
   *[other] तुमच्या ब्राउझरमध्ये प्रत्येक साइट चालू करताना काहीतरी चुकले.
}

browser.copy.failgeneric = काहीतरी चुकले. पुन्हा प्रयत्न करा.

browser.copy.failleftout = ही साइट वगळलेली आहे. आधी ती वगळणे थांबवा.

browser.copy.failpage = या साइटवरील एक पेज ठेवता आले नाही

browser.copy.failpageretry = या साइटवरील एक पेज ठेवता आले नाही. पेज बदलल्यावर एक्सटेंशन पुन्हा प्रयत्न करते.

browser.copy.failrestartsite = या साइटवर सुरू करता आले नाही. ती काढून टाका आणि पुन्हा जोडा.

browser.copy.failsave = ते सेव्ह करता आले नाही. पुन्हा प्रयत्न करा.

browser.copy.failsetupfirst = आधी सेटअप पूर्ण करा.

browser.copy.failsite = या साइटवर काहीतरी चुकले

browser.copy.failsitefull = आत्ता या साइटवरून आणखी डेटा ठेवण्यासाठी जागा नाही

browser.copy.fielderror = mail.google.com सारखा वेबसाइटचा पत्ता टाका.

browser.copy.hostalready = { $host } आधीच तुमच्या सूचीमध्ये आहे.

browser.copy.hostremoved = { $host } काढून टाकली. त्यातून काहीही नवीन येत नाही. तुमच्या जर्नलमध्ये आधीच असलेला डेटा तिथेच राहतो.

browser.copy.isleftoutstopleaving = { $value1 } वगळली आहे. आधी ती वगळणे थांबवा.

browser.copy.isnolongerleftout = { $value1 } आता वगळलेली नाही.

browser.copy.isntallowingeverywebsite = { $value1 } प्रत्येक वेबसाइटला अनुमती देत नाहीये

browser.copy.leaveouthelp = bank.com वगळल्याने, दुसऱ्या पेजमध्ये दिसत असली तरीही, www.bank.com आणि login.bank.com सारख्या bank.com च्या सर्व साइट आणि पेज वगळली जातात. त्याच्या पेजमध्ये दिसणाऱ्या इतर साइट, तुम्ही त्याही वगळल्या नाहीत तर, शेअर होत राहतात.

browser.copy.leaveoutneedsaccess = साइट वगळण्यासाठी, solstone ॲपच्या सेटिंग्जमध्ये "ॲक्सेसिबिलिटी" ला अनुमती द्या.

browser.copy.leaveoutnote = { $scope ->
   *[exact] हे वगळल्याने { $host } वगळली जाते. त्या पेजमध्ये दिसणाऱ्या इतर साइट तरीही शेअर होतात.
    [whole] हे वगळल्याने सर्व { $host } साइट आणि पेज वगळली जातात. त्यामध्ये दिसणाऱ्या इतर साइट तरीही शेअर होतात.
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] { $host } वगळली. त्या पेजमध्ये दिसणाऱ्या इतर साइट तरीही शेअर होतात.
    [whole] सर्व { $host } साइट आणि पेज वगळली. त्यामध्ये दिसणाऱ्या इतर साइट तरीही शेअर होतात.
}

browser.copy.leftoutsummary = { $count ->
    [one] { $count } साइट वगळली
   *[other] { $count } साइट वगळल्या
}

browser.copy.linuxcantreach = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप सुरू करा. ते आधीच सुरू असल्यास, { $doctor } समस्या काय आहे ते सांगते.
    [iphone] या iphone वरील solstone ॲप सुरू करा. ते आधीच सुरू असल्यास, { $doctor } समस्या काय आहे ते सांगते.
    [ipad] या ipad वरील solstone ॲप सुरू करा. ते आधीच सुरू असल्यास, { $doctor } समस्या काय आहे ते सांगते.
}

browser.copy.linuxintakeoff = { $cmd } वापरून त्या पुन्हा चालू करा.

browser.copy.linuxstep1intake = { $cmd } वापरून त्या चालू करा.

browser.copy.linuxupdate = { $place ->
   *[computer] या एक्सटेंशनला या कॉम्प्युटरवरील solstone ॲपची नवीन आवृत्ती हवी आहे. ती मिळवण्यासाठी { $cmd } चालवा.
    [iphone] या एक्सटेंशनला या iphone वरील solstone ॲपची नवीन आवृत्ती हवी आहे. ती मिळवण्यासाठी { $cmd } चालवा.
    [ipad] या एक्सटेंशनला या ipad वरील solstone ॲपची नवीन आवृत्ती हवी आहे. ती मिळवण्यासाठी { $cmd } चालवा.
}

browser.copy.nowallowseverywebsiteevery = { $value1 } आता प्रत्येक वेबसाइटला अनुमती देते. तुम्ही वगळलेल्या साइट सोडून प्रत्येक साइट चालू आहे.

browser.copy.onlythesitesalreadyallows = फक्त { $value1 } आधीच अनुमती देते त्या साइट चालू आहेत.

browser.copy.permissionschanged = { $browser ->
    [firefox] सेव्ह करताना Firefox च्या परवानग्या बदलल्या. पुन्हा प्रयत्न करा.
    [edge] सेव्ह करताना Edge च्या परवानग्या बदलल्या. पुन्हा प्रयत्न करा.
    [chrome] सेव्ह करताना Chrome च्या परवानग्या बदलल्या. पुन्हा प्रयत्न करा.
    [safari] सेव्ह करताना Safari च्या परवानग्या बदलल्या. पुन्हा प्रयत्न करा.
   *[other] सेव्ह करताना तुमच्या ब्राउझरच्या परवानग्या बदलल्या. पुन्हा प्रयत्न करा.
}

browser.copy.privatenote = { $surface ->
   *[desktop] हे एक्सटेंशन खाजगी ब्राउझिंगमधून काहीही घेत नाही.
    [mobile] हे एक्सटेंशन खाजगी ब्राउझिंगमधून काहीही घेत नाही.
}

browser.copy.privatestate = { $surface ->
   *[desktop] खाजगी विंडो
    [mobile] खाजगी ब्राउझिंग
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox या पेजवर एक्सटेंशनना काम करू देत नाही
    [edge] Edge या पेजवर एक्सटेंशनना काम करू देत नाही
    [chrome] Chrome या पेजवर एक्सटेंशनना काम करू देत नाही
    [safari] Safari या पेजवर एक्सटेंशनना काम करू देत नाही
   *[other] तुमचा ब्राउझर या पेजवर एक्सटेंशनना काम करू देत नाही
}

browser.copy.returnnote = तुम्ही परत आल्यावर हे पेज पुन्हा तपासते.

browser.copy.sharegoesin = { $arg1 } तुम्ही तिथे जे शेअर करता ते आता तुमच्या जर्नलमध्ये जाते.

browser.copy.sharegoesinnow = { $arg1 } तुम्ही तिथे जे शेअर करता ते आता तुमच्या जर्नलमध्ये जाते.

browser.copy.sharingallcount = { $count ->
    [one] { $count } साइट वगळली
   *[other] { $count } साइट वगळल्या
}

browser.copy.sharingevery = प्रत्येक साइट

browser.copy.sheettitle = { $scope ->
   *[exact] { $host } जोडायची का?
    [whole] सर्व { $host } साइट आणि पेज जोडायची का?
}

browser.copy.sownsettingsdont = { $value1 }: स्वतःच्या सेटिंग्जमध्ये तुम्ही वगळलेल्या साइट दिसत नाहीत. त्या solstone च्या स्वतःच्या सूचीमध्ये आहेत.

browser.copy.step1cantreach = { $place ->
   *[computer] solstone एक्सटेंशन या कॉम्प्युटरवरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. solstone ॲप या कॉम्प्युटरवर अजून नसल्यास, { $site } वरून ते घ्या. solstone ॲपने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
    [iphone] solstone एक्सटेंशन या iphone वरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. solstone ॲप या iphone वर अजून नसल्यास, { $site } वरून ते घ्या. solstone ॲपने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
    [ipad] solstone एक्सटेंशन या ipad वरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. solstone ॲप या ipad वर अजून नसल्यास, { $site } वरून ते घ्या. solstone ॲपने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
}

browser.copy.step1intakeoff = solstone ॲपच्या सेटिंग्जमध्ये "स्रोत" अंतर्गत त्या चालू करा. हे पेज आपोआप पुढे जाईल.

browser.copy.step1notpaired = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप तुमच्या जर्नलशी पेअर करा. ते झाल्यावर हे पेज आपोआप पुढे जाईल.
    [iphone] या iphone वरील solstone ॲप तुमच्या जर्नलशी पेअर करा आणि तुमच्या जर्नलच्या खुणेची पुष्टी करा. तुम्ही ते केल्यावर हे पेज आपोआप पुढे जाईल.
    [ipad] या ipad वरील solstone ॲप तुमच्या जर्नलशी पेअर करा आणि तुमच्या जर्नलच्या खुणेची पुष्टी करा. तुम्ही ते केल्यावर हे पेज आपोआप पुढे जाईल.
}

browser.copy.step1openapp = { $place ->
   *[computer] solstone एक्सटेंशन या कॉम्प्युटरवरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. पुढे जाण्यासाठी solstone ॲप उघडा. त्याने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
    [iphone] solstone एक्सटेंशन या iphone वरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते, आणि त्याने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
    [ipad] solstone एक्सटेंशन या ipad वरील solstone ॲपसोबत काम करते, आणि त्याशिवाय काहीही घेतले जात नाही. solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते, आणि त्याने प्रतिसाद दिल्यावर हे पेज आपोआप पुढे जाईल.
}

browser.copy.step2pending = वरची पायरी पूर्ण झाल्यावर तुम्ही याला संमती द्याल.

browser.copy.step3desktop = { $browser ->
    [firefox] शेअर करायची साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. Firefox तुम्हाला अनुमती देण्यास विचारेल.
    [edge] शेअर करायची साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. Edge तुम्हाला अनुमती देण्यास विचारेल.
    [chrome] शेअर करायची साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. Chrome तुम्हाला अनुमती देण्यास विचारेल.
    [safari] शेअर करायची साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. Safari तुम्हाला अनुमती देण्यास विचारेल.
   *[other] शेअर करायची साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. तुमचा ब्राउझर तुम्हाला अनुमती देण्यास विचारेल.
}

browser.copy.step3ipad = शेअर करायची साइट उघडा, Safari च्या ॲड्रेस बारमधील एक्सटेंशन बटणातून solstone उघडा आणि "ही साइट जोडा" निवडा. Safari तुम्हाला अनुमती देण्यास विचारेल.

browser.copy.step3iphone = शेअर करायची साइट उघडा, Safari च्या पेज मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा. Safari तुम्हाला अनुमती देण्यास विचारेल.

browser.copy.stepextensionsleft = डावीकडील "Extensions" अंतर्गत solstone निवडा.

browser.copy.stepforother = "For other websites" हे "Allow" वर सेट करा.

browser.copy.stepotherwebsites = "For other websites" हे "Allow" वर सेट करा.

browser.copy.stepsafariwebsites = Safari मध्ये "Safari › Settings" निवडा, नंतर "Websites" निवडा.

browser.copy.stepsettingsapps = "सेटिंग्ज" मध्ये "ॲप्स", नंतर "Safari", नंतर "एक्सटेंशन", नंतर "solstone" उघडा.

browser.copy.stillallowseverywebsite = { $value1 } अजूनही प्रत्येक वेबसाइटला अनुमती देते.

browser.copy.stillisntallowingevery = { $value1 } अजूनही प्रत्येक वेबसाइटला अनुमती देत नाहीये.

browser.copy.thesolstoneextensionleavesit = solstone एक्सटेंशन ही साइट वगळते. solstone ॲप तुमच्या स्क्रीनवरील { $value1 } विंडो तपासत नाही.

browser.copy.truncation = या साइटवर तुम्ही जे शेअर केले त्याचा काही भाग ठेवण्यासाठी खूप मोठा होता

browser.copy.tryagain = पुन्हा प्रयत्न करा

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] Safari च्या वेबसाइट सेटिंग्जमध्ये ती "Deny" वर सेट असेल, तर ती घेतली जात नाही.
    [safari-mobile] "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत ती "Deny" वर सेट असेल, तर ती घेतली जात नाही.
}

browser.copy.unknownstate = हे एक्सटेंशन या पेजपर्यंत पोहोचू शकत नाही

browser.copy.warm1 = solstone मध्ये तुमचे स्वागत आहे.

browser.copy.warm2 = तुम्ही solstone ॲपसोबत जे शेअर करता ते हे ॲप घेते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.copy.warm3 = तुमचे जर्नल नेहमी खाजगी असते, फक्त तुमचे.

browser.extension.addingsitecoversevery = एखादी साइट जोडल्याने त्याखालील प्रत्येक साइट आणि पेज समाविष्ट होते.

browser.extension.clearedextensionsstorage = तुम्ही या एक्सटेंशनचे स्टोरेज साफ केले, त्यामुळे ते पॉज झाले आहे आणि तुम्ही वगळलेल्या साइट आता वगळलेल्या नाहीत. तुम्ही पुन्हा सुरू केल्यावर Safari अनुमती देत असलेली प्रत्येक साइट तुमच्या जर्नलमध्ये जाईल.

browser.extension.clearedextensionsstorage2 = तुम्ही या एक्सटेंशनचे स्टोरेज साफ केले, त्यामुळे ते पॉज झाले आहे. तुम्ही पुन्हा सुरू केल्यावर, solstone ॲपमध्ये वगळलेल्या साइट सोडून Safari अनुमती देत असलेली प्रत्येक साइट तुमच्या जर्नलमध्ये जाईल.

browser.extension.enterwebsiteaddresslike = bank.com सारखा वेबसाइटचा पत्ता टाका.

browser.extension.everysiteoffexcept = तुम्ही एक-एक करून जोडलेल्या साइट सोडून प्रत्येक साइट बंद आहे.

browser.extension.everysiteoffincluding = तुम्ही एक-एक करून जोडलेल्या साइटसह प्रत्येक साइट बंद आहे. पुन्हा शेअर करण्यासाठी साइट जोडा.

browser.extension.everywebsiteincludingones = तुमच्या ब्राउझरने अनुमती दिल्यावर तुम्ही नंतर उघडाल त्या साइटसह प्रत्येक वेबसाइट. तुम्ही साइट वगळू शकता.

browser.extension.extensiontakesnothingfrom = हे एक्सटेंशन खाजगी विंडोमधून काहीही घेत नाही.

browser.extension.extensiontakesonlysites = हे एक्सटेंशन फक्त तुम्ही जोडलेल्या साइट घेते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.extension.onlysitesallowopen = फक्त तुम्ही अनुमती दिलेल्या साइट. साइट उघडा, तुमच्या ब्राउझरच्या टूलबार किंवा एक्सटेंशन मेनूमधून solstone उघडा आणि "ही साइट जोडा" निवडा.

browser.extension.onlysitessafarialready = फक्त Safari आधीच अनुमती देते त्या साइट चालू आहेत. प्रत्येक साइट शेअर करण्यासाठी:

browser.extension.safaristillisnt = Safari अजूनही प्रत्येक वेबसाइटला अनुमती देत नाहीये. "All Websites" (किंवा "Other Websites") हे "Allow" वर सेट करा.

browser.extension.safaristillisnt2 = Safari अजूनही प्रत्येक वेबसाइटला अनुमती देत नाहीये. "For other websites" हे "Allow" वर सेट करा.

browser.extension.setallwebsitesother = "All Websites" (किंवा "Other Websites") हे "Allow" वर सेट करा.

browser.extension.shareall = सर्व शेअर करा

browser.extension.sharethemtoo = त्याही शेअर करा

browser.extension.sharingeverysiteincludes = प्रत्येक साइट शेअर केल्याने मेल आणि चॅट साइटवरील मेसेज आणि तुम्ही टाइप केलेले पण अजून न पाठवलेले शब्द यात येतात, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.extension.sitesetdenythere = तिथे "Deny" वर सेट केलेली साइट बंदच राहते.

browser.extension.solstoneextensionleavesout = solstone एक्सटेंशन ही साइट वगळते. solstone ॲपला "ॲक्सेसिबिलिटी" मिळेपर्यंत ते वेबसाइट वगळू शकत नाही.

browser.extension.stopsharingeverysite = प्रत्येक साइट शेअर करणे थांबवा

browser.extension.stopsharingeverysite2 = प्रत्येक साइट शेअर करणे थांबवण्यासाठी, "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत "All Websites" (किंवा "Other Websites") हे "Ask" वर सेट करा.

browser.extension.stopsharingeverysite3 = प्रत्येक साइट शेअर करणे थांबवण्यासाठी, Safari च्या वेबसाइट सेटिंग्जमध्ये "For other websites" हे "Ask" वर सेट करा.

browser.failure.raw = काहीतरी चुकले: { $raw }

browser.labels.onnow = आत्ता चालू

browser.labels.opensettings = सेटिंग्ज उघडा

browser.labels.updatenow = आता अपडेट करा

browser.manifest.description = तुम्ही अनुमती दिलेल्या साइटवर, solstone एक्सटेंशन पेजचा मजकूर, पत्ते आणि ढोबळ मांडणी घेते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.manifest.safaridescription = तुम्ही अनुमती दिलेल्या साइटवर, हे पेजचा मजकूर, पत्ते आणि ढोबळ मांडणी घेते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.options.addasite = साइट जोडा

browser.options.addsitesoneat = एक-एक करून साइट जोडा

browser.options.agreeaddsitesone = मान्य करा आणि एक-एक करून साइट जोडा

browser.options.agreegoon = मान्य करा आणि पुढे जा

browser.options.agreeshareeverysite = मान्य करा आणि प्रत्येक साइट शेअर करा

browser.options.choosefirst = तुमची पहिली साइट निवडा

browser.options.documenttitle = solstone सेटिंग्ज

browser.options.keepmysites = माझ्या साइट ठेवा

browser.options.leaveout = वगळा

browser.options.leaveoutasite = साइट वगळा

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] या कॉम्प्युटरवर solstone ॲप शोधत आहे…
    [iphone] या iphone वर solstone ॲप शोधत आहे…
    [ipad] या ipad वर solstone ॲप शोधत आहे…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = पॉज करा

browser.options.pauseheading = solstone ॲपसोबत पॉज करा

browser.options.pausehelp = चालू: या कॉम्प्युटरवरील solstone ॲप पॉज झाल्यावर हे एक्सटेंशनही पॉज होते. बंद: तुम्ही solstone ॲप पॉज केले, तरीही हे एक्सटेंशन तुम्ही शेअर केलेल्या साइट घेत राहते, आणि ते सर्व तुमच्या जर्नलमध्ये जाते.

browser.options.pauselabel = solstone ॲप पॉज झाल्यावर हे एक्सटेंशन पॉज करा

browser.options.placeholder = mail.google.com

browser.options.readagain = पुन्हा वाचा

browser.options.remove = काढून टाका

browser.options.shareeverysite = प्रत्येक साइट शेअर करा

browser.options.siterowaria = { $action ->
   *[remove] { $host } काढून टाका
    [include] { $host } पुन्हा समाविष्ट करा
}

browser.options.stopleavingout = वगळणे थांबवा

browser.options.takesin = solstone एक्सटेंशन काय घेते

browser.options.version = v{ $version }

browser.options.whatyoushare = तुम्ही काय शेअर करता

browser.options.whichsitesdowant = कोणत्या साइट तुम्हाला तुमच्या जर्नलमध्ये हव्या आहेत?

browser.options.yoursites = तुमच्या साइट

browser.page.markerstate = { $phase ->
   *[on] चालू
    [paused] पॉज केले
}

browser.popup.about = माहिती

browser.popup.added = जोडले

browser.popup.addedidle = जोडले. टॅब उघडा किंवा पुन्हा लोड करा

browser.popup.attentionheading = लक्ष देण्याची गरज असलेल्या साइट

browser.popup.cantadd = हे पेज जोडता येत नाही

browser.popup.copybutton = { $phase ->
   *[copy] कॉपी करा
    [copied] कॉपी केले
}

browser.popup.copyfailed = कॉपी करता आले नाही. मजकूर निवडा आणि कॉपी करा.

browser.popup.included = समाविष्ट केले

browser.popup.leaveoutthis = ही साइट वगळा

browser.popup.leftout = वगळले

browser.popup.manage = व्यवस्थापित करा ›

browser.popup.notadded = जोडले नाही

browser.popup.nottakenin = आत्ता घेतले जात नाही

browser.popup.pauseall = { $phase ->
   *[running] सर्व पॉज करा
    [paused] पुन्हा सुरू करा
}

browser.popup.reloadtab = सुरू करण्यासाठी हा टॅब पुन्हा लोड करा

browser.popup.removehost = { $arg1 } काढून टाका

browser.popup.removethis = ही साइट काढून टाका

browser.popup.settings = सेटिंग्ज ›

browser.popup.sharing = शेअरिंग

browser.popup.sitecountallon = { $count ->
    [one] { $count } साइट, सर्व चालू
   *[other] { $count } साइट, सर्व चालू
}

browser.popup.sitecountallpaused = { $count ->
    [one] { $count } साइट, पॉज केलेली
   *[other] { $count } साइट, सर्व पॉज केलेल्या
}

browser.popup.sitecountmixed = { $count ->
    [one] { $count } साइट, { $on } चालू
   *[other] { $count } साइट, { $on } चालू
}

browser.popup.sitecountonly = { $count ->
    [one] { $count } साइट
   *[other] { $count } साइट
}

browser.popup.stopleavinghostout = { $value1 } वगळणे थांबवा

browser.popup.stopleavingsiteout = ही साइट वगळणे थांबवा

browser.popup.thispage = हे पेज

browser.popup.whattakes = हे काय घेते

browser.status.apppausedheadline = { $surface ->
   *[desktop] solstone ॲप पॉज केले आहे
    [mobile] solstone ॲपमध्ये Safari पॉज केले आहे
}

browser.status.apppausednote = { $place ->
   *[computer] या कॉम्प्युटरवर solstone ॲप पॉज केले आहे
    [iphone] या iphone वर solstone ॲप पॉज केले आहे
    [ipad] या ipad वर solstone ॲप पॉज केले आहे
}

browser.status.apppausedreason = { $surface ->
   *[desktop] पॉज केल्याने आधीच घेतलेला डेटा रोखला जात नाही. solstone ॲपमधून पुन्हा सुरू करा.
    [mobile] पॉज केल्याने आधीच घेतलेला डेटा रोखला जात नाही. solstone ॲपमध्ये Safari पुन्हा सुरू करा.
}

browser.status.cantreach = solstone ॲपशी संपर्क होत नाही

browser.status.cantreachanswering = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप प्रतिसाद देत नाहीये. पुढे जाण्यासाठी ते उघडा.
    [iphone] या iphone वरील solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते.
    [ipad] या ipad वरील solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते.
}

browser.status.cantreachgetapp = { $place ->
   *[computer] solstone एक्सटेंशन या कॉम्प्युटरवरील solstone ॲपसोबत काम करते. solstone ॲप या कॉम्प्युटरवर अजून नसल्यास, { $site } वरून ते घ्या.
    [iphone] solstone एक्सटेंशन या iphone वरील solstone ॲपसोबत काम करते. solstone ॲप या iphone वर अजून नसल्यास, { $site } वरून ते घ्या.
    [ipad] solstone एक्सटेंशन या ipad वरील solstone ॲपसोबत काम करते. solstone ॲप या ipad वर अजून नसल्यास, { $site } वरून ते घ्या.
}

browser.status.cantreachreopen = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप उघडा. ते आधीच उघडे असल्यास, त्याच्या सेटिंग्जमध्ये "स्रोत" पहा.
    [iphone] या iphone वरील solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते.
    [ipad] या ipad वरील solstone ॲप आत्ता प्रतिसाद देत नाहीये. हे एक्सटेंशन स्वतः पुन्हा प्रयत्न करते.
}

browser.status.changingsites = तुमच्या साइट बदलत आहे

browser.status.connecting = solstone ॲपशी कनेक्ट होत आहे

browser.status.fencednotgranted = { $surface ->
   *[default] तुमच्या सूचीमधील कोणत्याही साइटला या ब्राउझरमध्ये अजून स्वतःची परवानगी नाही. त्यांना ब्राउझर सेटिंग्जमध्ये अनुमती द्या, किंवा शेअर करायची नवीन साइट उघडून "ही साइट जोडा" निवडा.
    [safari-mobile] तुमच्या सूचीमधील कोणत्याही साइटला या ब्राउझरमध्ये अजून स्वतःची परवानगी नाही. त्यांना "सेटिंग्ज" मध्ये "ॲप्स", "Safari", "एक्सटेंशन", "solstone" अंतर्गत अनुमती द्या, किंवा शेअर करायची नवीन साइट उघडून "ही साइट जोडा" निवडा.
}

browser.status.finishsetup = सेटअप पूर्ण करा

browser.status.foundsolstoneapp = solstone ॲप सापडले

browser.status.foundsolstoneapps = solstone ॲप सापडले. ते आत्ता पॉज केले आहे.

browser.status.getapp = solstone ॲप घ्या

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] तुमची कोणतीही साइट आत्ता उघडी नाही.
    [all] तुम्ही शेअर करत असलेली कोणतीही वेबसाइट आत्ता उघडी नाही.
}

browser.status.intakeheld = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप आत्ता नवीन पेज घेत नाहीये.
    [iphone] या iphone वरील solstone ॲप आत्ता नवीन पेज घेत नाहीये.
    [ipad] या ipad वरील solstone ॲप आत्ता नवीन पेज घेत नाहीये.
}

browser.status.keptfornow = { $place ->
   *[computer] आत्ता या कॉम्प्युटरवर ठेवले आहे
    [iphone] आत्ता या iphone वर ठेवले आहे
    [ipad] आत्ता या ipad वर ठेवले आहे
}

browser.status.keptfornowreason = { $place ->
   *[computer] तुम्ही या ब्राउझरमधून जे शेअर करता ते आत्ता या कॉम्प्युटरवर ठेवले आहे. तपशील solstone ॲपमध्ये आहेत.
    [iphone] तुम्ही या ब्राउझरमधून जे शेअर करता ते आत्ता या iphone वर ठेवले आहे. तपशील solstone ॲपमध्ये आहेत.
    [ipad] तुम्ही या ब्राउझरमधून जे शेअर करता ते आत्ता या ipad वर ठेवले आहे. तपशील solstone ॲपमध्ये आहेत.
}

browser.status.keptwaiting = { $place ->
   *[computer] या कॉम्प्युटरवर ठेवले आहे, तुमच्या जर्नलमध्ये जाण्याच्या प्रतीक्षेत
    [iphone] या iphone वर ठेवले आहे, तुमच्या जर्नलमध्ये जाण्याच्या प्रतीक्षेत
    [ipad] या ipad वर ठेवले आहे, तुमच्या जर्नलमध्ये जाण्याच्या प्रतीक्षेत
}

browser.status.lastpages = शेवटची पेज तुमच्या जर्नलपर्यंत पोहोचली

browser.status.lostbrowsers = तुम्ही तुमच्या ब्राउझरमधून जे शेअर केले त्याचा काही भाग ठेवता आला नाही, त्यामुळे तो तुमच्या जर्नलमध्ये जाणार नाही. तपशील solstone ॲपमध्ये आहेत.

browser.status.lostthis = तुम्ही या ब्राउझरमधून जे शेअर केले त्याचा काही भाग ठेवता आला नाही, त्यामुळे तो तुमच्या जर्नलमध्ये जाणार नाही.

browser.status.noroom = आत्ता आणखी डेटासाठी जागा नाही

browser.status.nosites = अजून साइट नाहीत

browser.status.nothingfrombrowser = या ब्राउझरमधून काहीही नवीन घेतले जात नाही

browser.status.nothingnew = काहीही नवीन घेतले जात नाही

browser.status.nothingrightnow = आत्ता काहीही नवीन घेतले जात नाही

browser.status.nothingwaiting = तुमच्या जर्नलमध्ये जाण्याच्या प्रतीक्षेत काहीही नाही

browser.status.notpaired = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲप तुमच्या जर्नलशी पेअर करा, मग परत या.
    [iphone] या iphone वरील solstone ॲप तुमच्या जर्नलशी पेअर करा आणि तुमच्या जर्नलच्या खुणेची पुष्टी करा, मग परत या.
    [ipad] या ipad वरील solstone ॲप तुमच्या जर्नलशी पेअर करा आणि तुमच्या जर्नलच्या खुणेची पुष्टी करा, मग परत या.
}

browser.status.notpairedheadline = solstone ॲप अजून पेअर केलेले नाही

browser.status.notreaching = तुमच्या जर्नलपर्यंत पोहोचत नाही

browser.status.nowordyet = हे तुमच्या जर्नलपर्यंत पोहोचत आहे की नाही याची अजून माहिती नाही

browser.status.openandadd = शेअर करायची साइट उघडा आणि "ही साइट जोडा" निवडा.

browser.status.pagesoff = solstone ॲपमध्ये ब्राउझर पेज बंद आहेत

browser.status.pausedhere = या ब्राउझरमध्ये पॉज केले आहे

browser.status.pausedoesnthold = पॉज केल्याने आधीच घेतलेला डेटा रोखला जात नाही.

browser.status.pressure = तुम्ही या ब्राउझरमधून जे शेअर केले ते solstone ॲपने स्वीकारण्याच्या प्रतीक्षेत आहे. जागा मोकळी झाल्यावर नवीन पेज पुन्हा घेतली जातील.

browser.status.reaching = तुमच्या जर्नलपर्यंत पोहोचत आहे

browser.status.readthenchoose = solstone एक्सटेंशन काय घेते ते वाचा, मग तुमची पहिली साइट निवडा.

browser.status.sitesneedattention = { $count ->
    [one] { $count } साइटकडे लक्ष देण्याची गरज आहे
   *[other] { $count } साइटकडे लक्ष देण्याची गरज आहे
}

browser.status.somecouldnt = काही पेज ठेवता आली नाहीत

browser.status.stopleavinghostout = { $value1 } वगळणे थांबवा

browser.status.storefull = { $place ->
   *[computer] तुम्ही तुमच्या ब्राउझरमधून जे शेअर करता त्यासाठी या कॉम्प्युटरवरील जागा भरली आहे. जागा मोकळी झाल्यावर नवीन पेज पुन्हा घेतली जातील. तपशील solstone ॲपमध्ये आहेत.
    [iphone] Safari पेजसाठी या iphone वरील जागा भरली आहे. जागा मोकळी करण्यासाठी solstone ॲप उघडा.
    [ipad] Safari पेजसाठी या ipad वरील जागा भरली आहे. जागा मोकळी करण्यासाठी solstone ॲप उघडा.
}

browser.status.turnpageson = solstone ॲपच्या सेटिंग्जमधील "स्रोत" अंतर्गत ब्राउझर पेज पुन्हा चालू करा.

browser.status.unavailable = स्थिती उपलब्ध नाही

browser.status.unavailablereason = solstone एक्सटेंशन आत्ता त्याची स्थिती दाखवू शकत नाही.

browser.status.untilanswers = ते प्रतिसाद देईपर्यंत काहीही घेतले जात नाही

browser.status.untilpaired = ते होईपर्यंत काहीही घेतले जात नाही

browser.status.untilroom = जागा मोकळी होईपर्यंत काहीही नवीन घेतले जात नाही

browser.status.untilsaved = हे सेव्ह होईपर्यंत काहीही नवीन घेतले जात नाही

browser.status.untilupdated = ते अपडेट होईपर्यंत काहीही नवीन घेतले जात नाही

browser.status.untilyouadd = तुम्ही साइट जोडेपर्यंत काहीही घेतले जात नाही

browser.status.untilyoudo = तुम्ही ते करेपर्यंत काहीही घेतले जात नाही

browser.status.updateapp = { $place ->
   *[computer] या एक्सटेंशनला या कॉम्प्युटरवरील solstone ॲपची नवीन आवृत्ती हवी आहे. solstone ॲपच्या सेटिंग्जमध्ये "अपडेट" पहा.
    [iphone] या iphone वरील solstone ॲप अपडेट करा.
    [ipad] या ipad वरील solstone ॲप अपडेट करा.
}

browser.status.updateappheadline = solstone ॲप अपडेट करा

browser.status.updatechecking = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } आत्ता ती तपासत आहे.
    [iphone] या iphone वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } आत्ता ती तपासत आहे.
    [ipad] या ipad वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } आत्ता ती तपासत आहे.
}

browser.status.updateextension = solstone एक्सटेंशन अपडेट करा

browser.status.updatefirefoxmanual = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Firefox मध्ये "Extensions and Themes" उघडा, नंतर गिअर मेनूमधून "Check for Updates" निवडा.
    [iphone] या iphone वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Firefox मध्ये "Extensions and Themes" उघडा, नंतर गिअर मेनूमधून "Check for Updates" निवडा.
    [ipad] या ipad वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Firefox मध्ये "Extensions and Themes" उघडा, नंतर गिअर मेनूमधून "Check for Updates" निवडा.
}

browser.status.updatepending = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } ला ती अजून सापडलेली नाही. ते स्वतः पुन्हा तपासते.
    [iphone] या iphone वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } ला ती अजून सापडलेली नाही. ते स्वतः पुन्हा तपासते.
    [ipad] या ipad वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. { $browser } ला ती अजून सापडलेली नाही. ते स्वतः पुन्हा तपासते.
}

browser.status.updateready = अपडेट तयार आहे.

browser.status.updatesafarimanual = { $place ->
   *[computer] या कॉम्प्युटरवरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Safari मध्ये ते solstone ॲपसोबत येते, त्यामुळे solstone ॲप अपडेट करा.
    [iphone] या iphone वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Safari मध्ये ते solstone ॲपसोबत येते, त्यामुळे solstone ॲप अपडेट करा.
    [ipad] या ipad वरील solstone ॲपला या एक्सटेंशनची नवीन आवृत्ती हवी आहे. Safari मध्ये ते solstone ॲपसोबत येते, त्यामुळे solstone ॲप अपडेट करा.
}

browser.status.waitedweek = { $place ->
   *[computer] तुमच्या ब्राउझरमधील काही पेज तुमच्या जर्नलमध्ये जाण्यासाठी आठवड्यापेक्षा जास्त वेळ वाट पाहत आहेत. ती अजूनही या कॉम्प्युटरवर ठेवली आहेत. तपशील solstone ॲपमध्ये आहेत.
    [iphone] Safari मधील काही पेज तुमच्या जर्नलमध्ये जाण्यासाठी आठवड्यापेक्षा जास्त वेळ वाट पाहत आहेत. ती अजूनही या iphone वर ठेवली आहेत. ती तपासण्यासाठी solstone ॲप उघडा.
    [ipad] Safari मधील काही पेज तुमच्या जर्नलमध्ये जाण्यासाठी आठवड्यापेक्षा जास्त वेळ वाट पाहत आहेत. ती अजूनही या ipad वर ठेवली आहेत. ती तपासण्यासाठी solstone ॲप उघडा.
}

browser.status.waitedweekheadline = काही पेज आठवड्यापेक्षा जास्त वेळ वाट पाहत आहेत

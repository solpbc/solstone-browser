browser.about.block = solstone အက်ပ်တိုးချဲ့ချက် { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
   *[other] လွန်ခဲ့သည့် { $count } ရက်က
}

browser.about.extensionversion = solstone အက်ပ်တိုးချဲ့ချက် { $value1 }

browser.about.hoursago = { $count ->
   *[other] လွန်ခဲ့သည့် { $count } နာရီက
}

browser.about.journalunknown = ဂျာနယ်ကို မသိရသေးပါ

browser.about.justnow = ခုနက

browser.about.lastseen = { $space }· နောက်ဆုံးတွေ့ခဲ့သည်မှာ { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
   *[other] လွန်ခဲ့သည့် { $count } မိနစ်က
}

browser.brand.name = solstone

browser.chrome.addthissite = ဒီဝဘ်ဆိုက် ထည့်

browser.chrome.dismiss = ပိတ်

browser.chrome.inyourbrowser = ဘရောက်ဇာထဲမှာ

browser.chrome.itgoesto = ရောက်မည့်နေရာ

browser.copy.accessdeniedhelp = { $surface ->
    *[safari-desktop] ထည့်လိုပါက Safari တွင် solstone အတွက် ဝဘ်ဆိုက်ဆက်တင်များမှ Allow ကို ရွေးပါ။
    [safari-mobile] ထည့်လိုပါက Settings ထဲက Apps၊ Safari၊ Extensions၊ solstone အောက်တွင် Allow ကို ရွေးပါ။
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
    *[safari-desktop] Safari ၏ ဝဘ်ဆိုက်ဆက်တင်များတွင် Deny ရွေးထားသည့် ဝဘ်ဆိုက်သည် ပိတ်လျက်ရှိသည်။
    [safari-mobile] Settings ထဲက Apps၊ Safari၊ Extensions၊ solstone အောက်တွင် Deny ရွေးထားသည့် ဝဘ်ဆိုက်သည် ပိတ်လျက်ရှိသည်။
}

browser.copy.addblockedbelow = { $under } ကို ခွင့်ပြုထားစဉ် Safari က { $arg1 } အတွက် မမေးပါ။ { $arg3 } ကို ထည့်ရန် Safari ၏ ဝဘ်ဆိုက်ဆက်တင်များတွင် Allow ကို ရွေးပါ။

browser.copy.adddenied = ခွင့်မပြုခဲ့ပါ။ ဘာမှမထည့်ထားပါ။

browser.copy.added = { $scope ->
    *[exact] { $host } ကို ထည့်ပြီး။
    [whole] { $host } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို ထည့်ပြီး။
}

browser.copy.addedjoined = { $scope ->
    *[exact] { $host } ကို ထည့်ပြီး။
    [whole] { $host } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို ထည့်ပြီး။
}

browser.copy.addhelp = bank.com ကို ထည့်လျှင် www.bank.com နှင့် login.bank.com အပါအဝင် bank.com ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို မျှဝေသည်။ တစ်ပိုင်းသာ မျှဝေလိုပါက mail.google.com ကဲ့သို့ ထိုလိပ်စာကို ထည့်ပါ။

browser.copy.addhelpjoined = { $browser ->
    [firefox] Firefox ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်လည်း ဖွင့်ထားသည်။
    [edge] Edge ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်လည်း ဖွင့်ထားသည်။
    [chrome] Chrome ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်လည်း ဖွင့်ထားသည်။
    [safari] Safari ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်လည်း ဖွင့်ထားသည်။
    *[other] ဘရောက်ဇာ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်လည်း ဖွင့်ထားသည်။
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] Firefox ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်ကို ဒီမှာလည်း ထည့်ထားသည်။
    [edge] Edge ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်ကို ဒီမှာလည်း ထည့်ထားသည်။
    [chrome] Chrome ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်ကို ဒီမှာလည်း ထည့်ထားသည်။
    [safari] Safari ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်ကို ဒီမှာလည်း ထည့်ထားသည်။
    *[other] ဘရောက်ဇာ၏ ဆက်တင်များတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်ကို ဒီမှာလည်း ထည့်ထားသည်။
}

browser.copy.addnotnow = အခု ဝဘ်ဆိုက်ထည့်မရပါ။ အကြောင်းရင်းကို အပေါ်က အခြေအနေမှာ ကြည့်ပါ။

browser.copy.allowin = { $browser ->
    [firefox] Firefox တွင် ခွင့်ပြု
    [edge] Edge တွင် ခွင့်ပြု
    [chrome] Chrome တွင် ခွင့်ပြု
    [safari] Safari တွင် ခွင့်ပြု
    *[other] ဘရောက်ဇာတွင် ခွင့်ပြု
}

browser.copy.allowsallofbutthe = { $value1 } က { $value2 } အားလုံးကို ခွင့်ပြုထားသော်လည်း solstone အက်ပ်တိုးချဲ့ချက်က ထည့်ထားသည့် အပိုင်းကိုသာ လက်ခံသည်။ အားလုံးကို မျှဝေလျှင် မေးလ်နှင့် စကားပြောဝဘ်ဆိုက်များရှိ စာများ၊ ရိုက်ထားပြီး မပို့ရသေးသည့် စကားလုံးများ ပါဝင်နိုင်ပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.allowseverywebsitesoevery = { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်ပြုထားသဖြင့် ချန်ထားသည်များမှလွဲ၍ ဝဘ်ဆိုက်အားလုံး ဖွင့်ထားသည်။

browser.copy.allowsmoreofsomesites = { $value1 } က { $value2 } ကဲ့သို့ ထည့်ထားသည့် ဝဘ်ဆိုက်အချို့၏ နောက်ထပ်အစိတ်အပိုင်းများကိုလည်း ခွင့်ပြုထားသော်လည်း solstone အက်ပ်တိုးချဲ့ချက်က ထည့်ထားသည့် အပိုင်းများကိုသာ လက်ခံသည်။ ၎င်းတို့အားလုံးကို မျှဝေလျှင် မေးလ်နှင့် စကားပြောဝဘ်ဆိုက်များရှိ စာများ၊ ရိုက်ထားပြီး မပို့ရသေးသည့် စကားလုံးများ ပါဝင်နိုင်ပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.allowsmorethanyoursites = { $value1 } က ရွေးထားသည်ထက် ဝဘ်ဆိုက် ပိုများများကို ခွင့်ပြုထားသည်။ { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } က solstone အက်ပ်တိုးချဲ့ချက်ကို ဝဘ်ဆိုက်အားလုံးတွင် ခွင့်ပြုထားသော်လည်း ထည့်ထားသည့် ဝဘ်ဆိုက်များကိုသာ လက်ခံသည်။ ဝဘ်ဆိုက်အားလုံးကို မျှဝေလျှင် မေးလ်နှင့် စကားပြောဝဘ်ဆိုက်များရှိ စာများ၊ ရိုက်ထားပြီး မပို့ရသေးသည့် စကားလုံးများပါဝင်ပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.allowsthesolstoneextensionon2 = { $value1 } က { $value2 } ကဲ့သို့ မထည့်ထားသည့် ဝဘ်ဆိုက်များတွင် solstone အက်ပ်တိုးချဲ့ချက်ကို ခွင့်ပြုထားသော်လည်း ထည့်ထားသည့် ဝဘ်ဆိုက်များကိုသာ လက်ခံသည်။ ၎င်းတို့ကို မျှဝေလျှင် မေးလ်နှင့် စကားပြောဝဘ်ဆိုက်များရှိ စာများ၊ ရိုက်ထားပြီး မပို့ရသေးသည့် စကားလုံးများ ပါဝင်နိုင်ပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.allsitesandpagesare = { $value1 } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို ချန်မထားတော့ပါ။

browser.copy.alreadyallowseverywebsiteso = { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်ပြုထားပြီးသားဖြစ်၍ သဘောတူလျှင် ဝဘ်ဆိုက်အားလုံးကို မျှဝေမည်။ ဝဘ်ဆိုက်များကို တစ်ခုချင်း ရွေးလိုပါက { $value2 } တွင် အရင် ပြောင်းပါ။

browser.copy.appleftoutaway = solstone အက်ပ်ကလည်း ချန်ထားသည်။

browser.copy.appleftoutsiteson = ဒီဘရောက်ဇာဝင်းဒိုး၏ မျက်နှာပြင်နှင့် အသုံးပြုမှုအပါအဝင် ဂျာနယ်ထဲ မဝင်အောင် ချန်ထားသည်။

browser.copy.appleftoutunreadable = solstone အက်ပ်တိုးချဲ့ချက်က ချန်ထားသည်။ solstone အက်ပ်က { $value1 } ၏ စာမျက်နှာလိပ်စာများကို အခု ဖတ်မရသေးပါ။ ဖတ်နိုင်သည်အထိ { $value1 } ကို အက်ပ်က မျက်နှာပြင်မှ လက်ခံသည့်အရာများထဲက ချန်ထားသည်။

browser.copy.apponlyleftout = solstone အက်ပ်မှာ ချန်ထားသည်

browser.copy.browsermenu = ဘရောက်ဇာ၏ ကိရိယာဘား သို့မဟုတ် အက်ပ်တိုးချဲ့ချက်များ မီနူး

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
    *[other] သင့်ဘရောက်ဇာ
}

browser.copy.checkagain = ပြန်စစ်

browser.copy.checking = { $browser ->
    [firefox] Firefox ကို စစ်ဆေးနေသည်…
    [edge] Edge ကို စစ်ဆေးနေသည်…
    [chrome] Chrome ကို စစ်ဆေးနေသည်…
    [safari] Safari ကို စစ်ဆေးနေသည်…
    *[other] ဘရောက်ဇာကို စစ်ဆေးနေသည်…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] Firefox က ဘာကို ခွင့်ပြုထားသည်ကို စစ်ဆေးမရပါ။ ထပ်စမ်းပါ။
    [edge] Edge က ဘာကို ခွင့်ပြုထားသည်ကို စစ်ဆေးမရပါ။ ထပ်စမ်းပါ။
    [chrome] Chrome က ဘာကို ခွင့်ပြုထားသည်ကို စစ်ဆေးမရပါ။ ထပ်စမ်းပါ။
    [safari] Safari က ဘာကို ခွင့်ပြုထားသည်ကို စစ်ဆေးမရပါ။ ထပ်စမ်းပါ။
    *[other] ဘရောက်ဇာက ဘာကို ခွင့်ပြုထားသည်ကို စစ်ဆေးမရပါ။ ထပ်စမ်းပါ။
}

browser.copy.couldntstart = ဝဘ်ဆိုက်များတွင် စတင်မရပါ

browser.copy.deniednote = { $surface ->
    *[safari-desktop] ထည့်လိုပါက Safari ၏ ဝဘ်ဆိုက်ဆက်တင်များတွင် Allow ကို ရွေးပါ။
    [safari-mobile] ထည့်လိုပါက Settings ထဲက Apps၊ Safari၊ Extensions၊ solstone အောက်တွင် Allow ကို ရွေးပါ။
}

browser.copy.deniedtitle = { $browser ->
    [firefox] ဒီဝဘ်ဆိုက်များကို အက်ပ်တိုးချဲ့ချက်က လက်ခံရန် Firefox က ခွင့်မပြုပါ။
    [edge] ဒီဝဘ်ဆိုက်များကို အက်ပ်တိုးချဲ့ချက်က လက်ခံရန် Edge က ခွင့်မပြုပါ။
    [chrome] ဒီဝဘ်ဆိုက်များကို အက်ပ်တိုးချဲ့ချက်က လက်ခံရန် Chrome က ခွင့်မပြုပါ။
    [safari] ဒီဝဘ်ဆိုက်များကို Safari က ခွင့်မပြုသဖြင့် လက်မခံပါ။
    *[other] ဒီဝဘ်ဆိုက်များကို အက်ပ်တိုးချဲ့ချက်က လက်ခံရန် ဘရောက်ဇာက ခွင့်မပြုပါ။
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox က ဒီဝဘ်ဆိုက်ကို ခွင့်မပြုပါ
    [edge] Edge က ဒီဝဘ်ဆိုက်ကို ခွင့်မပြုပါ
    [chrome] Chrome က ဒီဝဘ်ဆိုက်ကို ခွင့်မပြုပါ
    [safari] Safari က ဒီဝဘ်ဆိုက်ကို ခွင့်မပြုပါ
    *[other] ဘရောက်ဇာက ဒီဝဘ်ဆိုက်ကို ခွင့်မပြုပါ
}

browser.copy.desktopactivityon = solstone အက်ပ်တိုးချဲ့ချက်က ဒီဝဘ်ဆိုက်ကို လက်မခံပါ။ ဒီဘရောက်ဇာ၏ အသုံးပြုမှုကတော့ ဂျာနယ်ထဲ ဝင်နေဆဲဖြစ်သည်။

browser.copy.desktopscreenon = solstone အက်ပ်တိုးချဲ့ချက်က ဒီဝဘ်ဆိုက်ကို လက်မခံပါ။ မျက်နှာပြင်ကတော့ ဂျာနယ်ထဲ ဝင်နေဆဲဖြစ်သည်။

browser.copy.disclosure = { $place ->
    *[computer] ရောက်မည့်နေရာမှာ ဒီကွန်ပျူတာရှိ solstone အက်ပ်ဖြစ်သည်။ ဒီဘရောက်ဇာမှ အခြားဘယ်နေရာကိုမှ မပို့ပါ။ အက်ပ်က သုံးနေပြီးသား ချိတ်ဆက်မှုမှတစ်ဆင့် ဂျာနယ်ထဲ ရောက်သည်။
    [iphone] ရောက်မည့်နေရာမှာ ဒီ iphone ရှိ solstone အက်ပ်ဖြစ်သည်။ ဒီဘရောက်ဇာမှ အခြားဘယ်နေရာကိုမှ မပို့ပါ။ အက်ပ်က သုံးနေပြီးသား ချိတ်ဆက်မှုမှတစ်ဆင့် ဂျာနယ်ထဲ ရောက်သည်။ solstone အက်ပ်ပိတ်ထားစဉ် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များကို solstone အက်ပ်တိုးချဲ့ချက်က ဆက်လက် လက်ခံသည်။ လက်ခံထားသည်များက ဒီ iphone မှာ စောင့်နေပြီး solstone အက်ပ် နောက်တစ်ကြိမ်ဖွင့်သည့်အခါ ဂျာနယ်ထဲ ရောက်သည်။
    [ipad] ရောက်မည့်နေရာမှာ ဒီ ipad ရှိ solstone အက်ပ်ဖြစ်သည်။ ဒီဘရောက်ဇာမှ အခြားဘယ်နေရာကိုမှ မပို့ပါ။ အက်ပ်က သုံးနေပြီးသား ချိတ်ဆက်မှုမှတစ်ဆင့် ဂျာနယ်ထဲ ရောက်သည်။ solstone အက်ပ်ပိတ်ထားစဉ် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များကို solstone အက်ပ်တိုးချဲ့ချက်က ဆက်လက် လက်ခံသည်။ လက်ခံထားသည်များက ဒီ ipad မှာ စောင့်နေပြီး solstone အက်ပ် နောက်တစ်ကြိမ်ဖွင့်သည့်အခါ ဂျာနယ်ထဲ ရောက်သည်။
}

browser.copy.disclosurepause = { $surface ->
    *[desktop] solstone အက်ပ်တိုးချဲ့ချက်ကို အချိန်မရွေး ခဏရပ်နိုင်သည်။ ဆက်တင်များတွင် သီးခြား မပိတ်ထားလျှင် solstone အက်ပ်ကို ခဏရပ်သည့်အခါ အက်ပ်တိုးချဲ့ချက်လည်း ရပ်သည်။ ခဏရပ်ထားခြင်းကြောင့် လက်ခံထားပြီးသားများ ပို့ခြင်း မရပ်ပါ။ ဝဘ်ဆိုက်တစ်ခုကို ဖယ်ရှားလျှင် ထိုဝဘ်ဆိုက်မှ အသစ်ဝင်လာမည်မဟုတ်ပါ။ ဂျာနယ်ထဲ ရောက်ပြီးသားများ ဆက်ရှိနေမည်။
    [mobile] solstone အက်ပ်တိုးချဲ့ချက်ကို အချိန်မရွေး ခဏရပ်နိုင်သည်။ ခဏရပ်ထားခြင်းကြောင့် လက်ခံထားပြီးသားများ ပို့ခြင်း မရပ်ပါ။ ဝဘ်ဆိုက်တစ်ခုကို ဖယ်ရှားလျှင် ထိုဝဘ်ဆိုက်မှ အသစ်ဝင်လာမည်မဟုတ်ပါ။ ဂျာနယ်ထဲ ရောက်ပြီးသားများ ဆက်ရှိနေမည်။
}

browser.copy.disclosureprivate = { $surface ->
    *[desktop] ဘရောက်ဇာက သီးသန့်ဝင်းဒိုးတွင် အလုပ်လုပ်ခွင့်ပြုထားလျှင်ပင် ထိုဝင်းဒိုးမှ ဘာကိုမျှ solstone အက်ပ်တိုးချဲ့ချက်က လက်မခံပါ။ ဒီသတ်မှတ်ချက်သည် အက်ပ်တိုးချဲ့ချက်အတွက်သာ ဖြစ်သည်။
    [mobile] Safari က သီးသန့်ကြည့်ရှုမှုတွင် အလုပ်လုပ်ခွင့်ပြုထားလျှင်ပင် ထိုနေရာမှ ဘာကိုမျှ solstone အက်ပ်တိုးချဲ့ချက်က လက်မခံပါ။ ဒီသတ်မှတ်ချက်သည် အက်ပ်တိုးချဲ့ချက်အတွက်သာ ဖြစ်သည်။
}

browser.copy.disclosurerest = ဘရောက်ဇာတွင် ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များကို solstone အက်ပ်တိုးချဲ့ချက်က လက်ခံသည်။ ဝဘ်ဆိုက်အားလုံးကိုလည်း ခွင့်ပြုနိုင်သည်။ ထိုဝဘ်ဆိုက်များ၏ တဘ်ဖွင့်ထားတိုင်း စာမျက်နှာ၏ စာသားနှင့် အကြမ်းဖျင်း ဖွဲ့စည်းပုံကို လက်ခံပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။
    - မြင်ရသည့် စာသား၊ အောက်သို့ဆွဲကြည့်လျှင် မြင်ရမည့် စာသား၊ နောက်ခံတဘ်များရှိ စာသား၊ မျက်နှာပြင်ဖတ်ကိရိယာနှင့် အချက်ပြစာတို့အတွက် စာမျက်နှာက ပေးထားသည့် အညွှန်းအချို့၊ စာမျက်နှာမှာရှိသော်လည်း မပြထားသည့် စာသား
    - စာမျက်နှာတိုင်း၏ လိပ်စာ (? သို့မဟုတ် # နောက်ပိုင်းကို ချန်ထားသည်)၊ ခေါင်းစဉ်၊ ကြည့်ခဲ့သည့် အချိန်နှင့် လင့်ခ်များ ညွှန်းထားသော ဝဘ်ဆိုက်များ
    - တဘ်က ရှေ့မှာရှိမရှိ၊ ဝင်းဒိုးကို အသုံးပြုနေခြင်း ရှိမရှိ၊ အသံ သို့မဟုတ် ဗီဒီယို ဖွင့်ထားခြင်း ရှိမရှိ၊ စာမျက်နှာ၏ ဘာသာစကား၊ ဘယ်ဘရောက်ဇာဖြစ်သည်နှင့် တဘ်ဖွင့်ထားသည့် ကြာချိန်
    - မေးလ် သို့မဟုတ် စကားပြော ဝဘ်ဆိုက်တွင် ရှိသည့် သင့်စာများ
    - ရိုက်ထည့်ထားပြီး မပို့ရသေးသော စကားလုံးအချို့နှင့် ဝဘ်ဆိုက်က ပြသမျှ၊ အီးမေးလ်ထဲက ကုဒ်ကဲ့သို့ လျှို့ဝှက်သည်ဟု ယူဆသည့် အရာအပါအဝင်{ $blank }ပစ်ဇယ်များကို လုံးဝ လက်မခံပါ။ မူရင်း HTML ကိုလည်း လုံးဝ လက်မခံပါ။ ချန်ထားသည့် ဝဘ်ဆိုက်များကို လက်မခံသော်လည်း ထိုစာမျက်နှာများအတွင်း ပြသထားသည့် အခြားဝဘ်ဆိုက်များကို လက်ခံဆဲဖြစ်သည်။{ $blank }အသုံးပြုမှု ခွဲခြမ်းစိတ်ဖြာခြင်း မရှိပါ။ စနစ်တိုင်းတာချက်များ မပို့ပါ။ ထုတ်လုပ်သူထံ အလိုအလျောက် သတင်းပို့ခြင်း မရှိပါ။ ဘယ်သူမှ မရေတွက်ခဲ့ပါ။

browser.copy.everysiteleftout = ဝဘ်ဆိုက်အားလုံး · { $value1 } ခု ချန်ထားသည်

browser.copy.extensionleftout = solstone အက်ပ်တိုးချဲ့ချက်က ချန်ထားသည်။

browser.copy.failadd = ဝဘ်ဆိုက် ထည့်မရပါ။ ထပ်စမ်းပါ။

browser.copy.failedbody = { $browser ->
    [firefox] Firefox တွင် ဝဘ်ဆိုက်အားလုံးကို ဖွင့်ရာ၌ ပြဿနာတစ်ခု ဖြစ်သွားသည်။
    [edge] Edge တွင် ဝဘ်ဆိုက်အားလုံးကို ဖွင့်ရာ၌ ပြဿနာတစ်ခု ဖြစ်သွားသည်။
    [chrome] Chrome တွင် ဝဘ်ဆိုက်အားလုံးကို ဖွင့်ရာ၌ ပြဿနာတစ်ခု ဖြစ်သွားသည်။
    [safari] Safari တွင် ဝဘ်ဆိုက်အားလုံးကို ဖွင့်ရာ၌ ပြဿနာတစ်ခု ဖြစ်သွားသည်။
    *[other] ဘရောက်ဇာတွင် ဝဘ်ဆိုက်အားလုံးကို ဖွင့်ရာ၌ ပြဿနာတစ်ခု ဖြစ်သွားသည်။
}

browser.copy.failgeneric = ပြဿနာတစ်ခု ဖြစ်သွားသည်။ ထပ်စမ်းပါ။

browser.copy.failleftout = ဒီဝဘ်ဆိုက်ကို ချန်ထားသည်။ ချန်ထားမှုကို အရင်ဖြုတ်ပါ။

browser.copy.failpage = ဒီဝဘ်ဆိုက်မှ စာမျက်နှာတစ်ခုကို သိမ်းထားမရပါ

browser.copy.failpageretry = ဒီဝဘ်ဆိုက်မှ စာမျက်နှာတစ်ခုကို သိမ်းထားမရပါ။ စာမျက်နှာ ပြောင်းသည့်အခါ အက်ပ်တိုးချဲ့ချက်က ထပ်စမ်းမည်။

browser.copy.failrestartsite = ဒီဝဘ်ဆိုက်တွင် စတင်မရပါ။ ဖယ်ရှားပြီး ပြန်ထည့်ပါ။

browser.copy.failsave = သိမ်းမရပါ။ ထပ်စမ်းပါ။

browser.copy.failsetupfirst = ကနဦး စီစဉ်သတ်မှတ်မှုကို အရင် အပြီးသတ်ပါ။

browser.copy.failsite = ဒီဝဘ်ဆိုက်မှာ ပြဿနာတစ်ခု ဖြစ်သွားသည်

browser.copy.failsitefull = ဒီဝဘ်ဆိုက်မှ နောက်ထပ်လက်ခံရန် အခု နေရာမရှိပါ

browser.copy.fielderror = mail.google.com ကဲ့သို့ ဝဘ်ဆိုက်လိပ်စာ ထည့်ပါ။

browser.copy.hostalready = { $host } က စာရင်းမှာ ရှိပြီးသားပါ။

browser.copy.hostremoved = { $host } ကို ဖယ်ရှားပြီး။ ထိုဝဘ်ဆိုက်မှ အသစ်ဝင်လာမည်မဟုတ်ပါ။ ဂျာနယ်ထဲ ရောက်ပြီးသားများ ဆက်ရှိနေမည်။

browser.copy.isleftoutstopleaving = { $value1 } ကို ချန်ထားသည်။ ချန်ထားမှုကို အရင်ဖြုတ်ပါ။

browser.copy.isnolongerleftout = { $value1 } ကို ချန်မထားတော့ပါ။

browser.copy.isntallowingeverywebsite = { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်မပြုပါ

browser.copy.leaveouthelp = bank.com ကို ချန်ထားလျှင် www.bank.com နှင့် login.bank.com အပါအဝင် bank.com ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို အခြားစာမျက်နှာထဲ ပေါ်နေသည့်အခါပါ ချန်ထားသည်။ ထိုစာမျက်နှာများထဲ ပေါ်နေသည့် အခြားဝဘ်ဆိုက်များကိုပါ ချန်မထားလျှင် ဆက်မျှဝေသည်။

browser.copy.leaveoutneedsaccess = ဝဘ်ဆိုက်များ ချန်ထားရန် solstone အက်ပ်၏ ဆက်တင်များတွင် Accessibility ကို ခွင့်ပြုပါ။

browser.copy.leaveoutnote = { $scope ->
    *[exact] ချန်ထားမှုသည် { $host } ကို အကျုံးဝင်သည်။ ၎င်း၏ စာမျက်နှာများထဲ ပေါ်နေသည့် အခြားဝဘ်ဆိုက်များကို ဆက်မျှဝေသည်။
    [whole] ချန်ထားမှုသည် { $host } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို အကျုံးဝင်သည်။ ထိုစာမျက်နှာများထဲ ပေါ်နေသည့် အခြားဝဘ်ဆိုက်များကို ဆက်မျှဝေသည်။
}

browser.copy.leftoutannouncement = { $scope ->
    *[exact] { $host } ကို ချန်ထားသည်။ ၎င်း၏ စာမျက်နှာများထဲ ပေါ်နေသည့် အခြားဝဘ်ဆိုက်များကို ဆက်မျှဝေသည်။
    [whole] { $host } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို ချန်ထားသည်။ ထိုစာမျက်နှာများထဲ ပေါ်နေသည့် အခြားဝဘ်ဆိုက်များကို ဆက်မျှဝေသည်။
}

browser.copy.leftoutsummary = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခုကို ချန်ထားသည်
}

browser.copy.linuxcantreach = { $place ->
    *[computer] ဒီကွန်ပျူတာမှာ solstone အက်ပ်ကို စတင်ပါ။ ဖွင့်ထားပြီးသားဆိုလျှင် ပြဿနာကို { $doctor } က ဖော်ပြသည်။
    [iphone] ဒီ iphone မှာ solstone အက်ပ်ကို စတင်ပါ။ ဖွင့်ထားပြီးသားဆိုလျှင် ပြဿနာကို { $doctor } က ဖော်ပြသည်။
    [ipad] ဒီ ipad မှာ solstone အက်ပ်ကို စတင်ပါ။ ဖွင့်ထားပြီးသားဆိုလျှင် ပြဿနာကို { $doctor } က ဖော်ပြသည်။
}

browser.copy.linuxintakeoff = { $cmd } ဖြင့် ပြန်ဖွင့်ပါ။

browser.copy.linuxstep1intake = { $cmd } ဖြင့် ဖွင့်ပါ။

browser.copy.linuxupdate = { $place ->
    *[computer] ဒီအက်ပ်တိုးချဲ့ချက်အတွက် ဒီကွန်ပျူတာရှိ solstone အက်ပ် ဗားရှင်းအသစ် လိုသည်။ ရယူရန် { $cmd } ကို သုံးပါ။
    [iphone] ဒီအက်ပ်တိုးချဲ့ချက်အတွက် ဒီ iphone ရှိ solstone အက်ပ် ဗားရှင်းအသစ် လိုသည်။ ရယူရန် { $cmd } ကို သုံးပါ။
    [ipad] ဒီအက်ပ်တိုးချဲ့ချက်အတွက် ဒီ ipad ရှိ solstone အက်ပ် ဗားရှင်းအသစ် လိုသည်။ ရယူရန် { $cmd } ကို သုံးပါ။
}

browser.copy.nowallowseverywebsiteevery = အခု { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်ပြုထားသည်။ ချန်ထားသည်များမှလွဲ၍ ဝဘ်ဆိုက်အားလုံး ဖွင့်ထားသည်။

browser.copy.onlythesitesalreadyallows = { $value1 } က ခွင့်ပြုထားပြီးသား ဝဘ်ဆိုက်များသာ ဖွင့်ထားသည်။

browser.copy.permissiondeclinedonlythesites = ခွင့်မပြုခဲ့ပါ။ { $value1 } က ခွင့်ပြုထားပြီးသား ဝဘ်ဆိုက်များသာ ဖွင့်ထားသည်။ ဝဘ်ဆိုက်ထည့်ရန် ထိုဝဘ်ဆိုက်ကို ဖွင့်ပါ။ { $value2 } မှ solstone ကို ဖွင့်ပြီး "ဒီဝဘ်ဆိုက် ထည့်" ကို ရွေးပါ။

browser.copy.permissionschanged = { $browser ->
    [firefox] သိမ်းနေစဉ် Firefox ၏ ခွင့်ပြုချက်များ ပြောင်းသွားသည်။ ထပ်စမ်းပါ။
    [edge] သိမ်းနေစဉ် Edge ၏ ခွင့်ပြုချက်များ ပြောင်းသွားသည်။ ထပ်စမ်းပါ။
    [chrome] သိမ်းနေစဉ် Chrome ၏ ခွင့်ပြုချက်များ ပြောင်းသွားသည်။ ထပ်စမ်းပါ။
    [safari] သိမ်းနေစဉ် Safari ၏ ခွင့်ပြုချက်များ ပြောင်းသွားသည်။ ထပ်စမ်းပါ။
    *[other] သိမ်းနေစဉ် ဘရောက်ဇာ၏ ခွင့်ပြုချက်များ ပြောင်းသွားသည်။ ထပ်စမ်းပါ။
}

browser.copy.privatenote = { $surface ->
    *[desktop] ဒီအက်ပ်တိုးချဲ့ချက်က သီးသန့်ကြည့်ရှုမှုမှ ဘာကိုမျှ လက်မခံပါ။
    [mobile] ဒီအက်ပ်တိုးချဲ့ချက်က သီးသန့်ကြည့်ရှုမှုမှ ဘာကိုမျှ လက်မခံပါ။
}

browser.copy.privatestate = { $surface ->
    *[desktop] သီးသန့်ဝင်းဒိုး
    [mobile] သီးသန့်ကြည့်ရှုမှု
}

browser.copy.restricted = { $browser ->
    [firefox] ဒီစာမျက်နှာမှာ အက်ပ်တိုးချဲ့ချက်များ အလုပ်လုပ်ရန် Firefox က ခွင့်မပြုပါ
    [edge] ဒီစာမျက်နှာမှာ အက်ပ်တိုးချဲ့ချက်များ အလုပ်လုပ်ရန် Edge က ခွင့်မပြုပါ
    [chrome] ဒီစာမျက်နှာမှာ အက်ပ်တိုးချဲ့ချက်များ အလုပ်လုပ်ရန် Chrome က ခွင့်မပြုပါ
    [safari] ဒီစာမျက်နှာမှာ အက်ပ်တိုးချဲ့ချက်များ အလုပ်လုပ်ရန် Safari က ခွင့်မပြုပါ
    *[other] ဒီစာမျက်နှာမှာ အက်ပ်တိုးချဲ့ချက်များ အလုပ်လုပ်ရန် ဘရောက်ဇာက ခွင့်မပြုပါ
}

browser.copy.returnnote = ဒီစာမျက်နှာကို ပြန်လာသည့်အခါ ထပ်စစ်မည်။

browser.copy.sharegoesin = { $arg1 } အခု အဲဒီမှာ မျှဝေသမျှ ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.sharegoesinnow = { $arg1 } အခု အဲဒီမှာ မျှဝေသမျှ ဂျာနယ်ထဲ ဝင်သည်။

browser.copy.sharingallcount = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခုကို ချန်ထားသည်
}

browser.copy.sharingevery = ဝဘ်ဆိုက်အားလုံး

browser.copy.sharingexcluded = ဝဘ်ဆိုက်အားလုံး · { $count } ခု ချန်ထားသည်

browser.copy.sheettitle = { $scope ->
    *[exact] { $host } ကို ထည့်မလား။
    [whole] { $host } ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံးကို ထည့်မလား။
}

browser.copy.sownsettingsdont = ချန်ထားသည့် ဝဘ်ဆိုက်များကို { $value1 } ၏ ဆက်တင်များမှာ မပြပါ။ ၎င်းတို့သည် solstone ၏ သီးခြားစာရင်းထဲတွင် ရှိသည်။

browser.copy.step1cantreach = { $place ->
    *[computer] solstone အက်ပ်တိုးချဲ့ချက်က ဒီကွန်ပျူတာရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ ဒီကွန်ပျူတာမှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။ solstone အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [iphone] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ iphone ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ ဒီ iphone မှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။ solstone အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [ipad] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ ipad ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ ဒီ ipad မှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။ solstone အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
}

browser.copy.step1intakeoff = solstone အက်ပ်၏ ဆက်တင်များထဲက ရင်းမြစ်များအောက်တွင် ဖွင့်ပါ။ ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။

browser.copy.step1notpaired = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပါ။ တွဲချိတ်ပြီးလျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပြီး ဂျာနယ်၏ အမှတ်အသားကို အတည်ပြုပါ။ ပြီးလျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပြီး ဂျာနယ်၏ အမှတ်အသားကို အတည်ပြုပါ။ ပြီးလျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
}

browser.copy.step1openapp = { $place ->
    *[computer] solstone အက်ပ်တိုးချဲ့ချက်က ဒီကွန်ပျူတာရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ ဆက်လုပ်ရန် solstone အက်ပ်ကို ဖွင့်ပါ။ အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [iphone] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ iphone ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။ အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
    [ipad] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ ipad ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ အက်ပ်မရှိလျှင် ဘာမှလက်မခံပါ။ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။ အက်ပ် တုံ့ပြန်လျှင် ဒီစာမျက်နှာက အလိုအလျောက် ဆက်သွားမည်။
}

browser.copy.step2pending = အပေါ်က အဆင့်ပြီးလျှင် ဒါကို သဘောတူရမည်။

browser.copy.step3body = { $browser ->
    [firefox] ခွင့်ပြုရန် Firefox က မေးမည်။
    [edge] ခွင့်ပြုရန် Edge က မေးမည်။
    [chrome] ခွင့်ပြုရန် Chrome က မေးမည်။
    [safari] ခွင့်ပြုရန် Safari က မေးမည်။
    *[other] ခွင့်ပြုရန် ဘရောက်ဇာက မေးမည်။
}

browser.copy.stepextensionsleft = ဘယ်ဘက်ရှိ Extensions အောက်တွင် solstone ကို ရွေးပါ။

browser.copy.stepforother = For other websites ကို Allow သို့ သတ်မှတ်ပါ။

browser.copy.stepotherwebsites = For other websites ကို Allow သို့ သတ်မှတ်ပါ။

browser.copy.stepsafariwebsites = Safari တွင် Safari › Settings ကို ရွေးပြီး Websites ကို ရွေးပါ။

browser.copy.stepsettingsapps = Settings တွင် Apps၊ Safari၊ Extensions၊ solstone အစဉ်လိုက် ဖွင့်ပါ။

browser.copy.stillallowseverywebsite = { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်ပြုထားဆဲဖြစ်သည်။

browser.copy.stillisntallowingevery = { $value1 } က ဝဘ်ဆိုက်အားလုံးကို ခွင့်မပြုသေးပါ။

browser.copy.thesolstoneextensionleavesit = solstone အက်ပ်တိုးချဲ့ချက်က ချန်ထားသည်။ solstone အက်ပ်က မျက်နှာပြင်ရှိ { $value1 } ဝင်းဒိုးများကို မစစ်ဆေးပါ။

browser.copy.truncation = ဒီဝဘ်ဆိုက်တွင် မျှဝေခဲ့သမျှထဲမှ တစ်ပိုင်းက ရှည်လွန်းသဖြင့် သိမ်းထားမရပါ

browser.copy.tryagain = ထပ်စမ်းပါ

browser.copy.unknownnote = { $surface ->
    *[safari-desktop] Safari ၏ ဝဘ်ဆိုက်ဆက်တင်များတွင် Deny သတ်မှတ်ထားလျှင် လက်မခံပါ။
    [safari-mobile] Settings ထဲက Apps၊ Safari၊ Extensions၊ solstone အောက်တွင် Deny သတ်မှတ်ထားလျှင် လက်မခံပါ။
}

browser.copy.unknownstate = ဒီအက်ပ်တိုးချဲ့ချက်က ဒီစာမျက်နှာကို ရောက်မရပါ

browser.copy.warm1 = solstone မှ ကြိုဆိုပါတယ်။

browser.copy.warm2 = solstone အက်ပ်က ၎င်းနှင့် မျှဝေသည့်အရာကို လက်ခံပြီး အားလုံး သင့်ဂျာနယ်ထဲ ရောက်မည်။

browser.copy.warm3 = သင့်ဂျာနယ်က အမြဲ သီးသန့်ဖြစ်ပြီး သင်တစ်ဦးတည်းပိုင်ပါတယ်။

browser.extension.addingsitecoversevery = ဝဘ်ဆိုက်တစ်ခု ထည့်လျှင် ၎င်းအောက်ရှိ ဝဘ်ဆိုက်နှင့် စာမျက်နှာအားလုံး အကျုံးဝင်သည်။

browser.extension.clearedextensionsstorage = ဒီအက်ပ်တိုးချဲ့ချက်၏ သိုလှောင်မှုကို ရှင်းလိုက်သဖြင့် ခဏရပ်ထားပြီး ချန်ထားခဲ့သည့် ဝဘ်ဆိုက်များကို ချန်မထားတော့ပါ။ ဆက်လုပ်လျှင် Safari က ခွင့်ပြုသည့် ဝဘ်ဆိုက်အားလုံး ဂျာနယ်ထဲ ဝင်မည်။

browser.extension.clearedextensionsstorage2 = ဒီအက်ပ်တိုးချဲ့ချက်၏ သိုလှောင်မှုကို ရှင်းလိုက်သဖြင့် ခဏရပ်ထားသည်။ ဆက်လုပ်လျှင် solstone အက်ပ်မှာ ချန်ထားသည့် ဝဘ်ဆိုက်များမှလွဲ၍ Safari က ခွင့်ပြုသည့် ဝဘ်ဆိုက်အားလုံး ဂျာနယ်ထဲ ဝင်မည်။

browser.extension.enterwebsiteaddresslike = bank.com ကဲ့သို့ ဝဘ်ဆိုက်လိပ်စာ ထည့်ပါ။

browser.extension.everysiteoffexcept = တစ်ခုချင်း ထည့်ခဲ့သည့် ဝဘ်ဆိုက်များမှလွဲ၍ ဝဘ်ဆိုက်အားလုံး ပိတ်ထားသည်။

browser.extension.everysiteoffincluding = တစ်ခုချင်း ထည့်ခဲ့သည့် ဝဘ်ဆိုက်များအပါအဝင် ဝဘ်ဆိုက်အားလုံး ပိတ်ထားသည်။ ပြန်မျှဝေရန် ဝဘ်ဆိုက်တစ်ခု ထည့်ပါ။

browser.extension.everywebsiteincludingones = ဘရောက်ဇာက ခွင့်ပြုပြီးလျှင် နောက်မှ ကြည့်မည့် ဝဘ်ဆိုက်များအပါအဝင် ဝဘ်ဆိုက်အားလုံး။ ဝဘ်ဆိုက်များကို ချန်ထားနိုင်သည်။

browser.extension.extensionsbuttonsafaris = Safari ၏ လိပ်စာဘားရှိ အက်ပ်တိုးချဲ့ချက်များ ခလုတ်

browser.extension.extensiontakesnothingfrom = ဒီအက်ပ်တိုးချဲ့ချက်က သီးသန့်ဝင်းဒိုးများမှ ဘာကိုမျှ လက်မခံပါ။

browser.extension.extensiontakesonlysites = ဒီအက်ပ်တိုးချဲ့ချက်က ထည့်ထားသည့် ဝဘ်ဆိုက်များကိုသာ လက်ခံပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.extension.onlysitesallowopen = ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များသာ။ ဝဘ်ဆိုက်တစ်ခုကို ဖွင့်ပါ။ ဘရောက်ဇာ၏ ကိရိယာဘား သို့မဟုတ် အက်ပ်တိုးချဲ့ချက်များ မီနူးမှ solstone ကို ဖွင့်ပြီး "ဒီဝဘ်ဆိုက် ထည့်" ကို ရွေးပါ။

browser.extension.onlysitessafarialready = Safari က ခွင့်ပြုထားပြီးသား ဝဘ်ဆိုက်များသာ ဖွင့်ထားသည်။ ဝဘ်ဆိုက်အားလုံး မျှဝေရန်—

browser.extension.safarispagemenu = Safari ၏ စာမျက်နှာ မီနူး

browser.extension.safaristillisnt = Safari က ဝဘ်ဆိုက်အားလုံးကို ခွင့်မပြုသေးပါ။ All Websites (သို့မဟုတ် Other Websites) ကို Allow သို့ သတ်မှတ်ပါ။

browser.extension.safaristillisnt2 = Safari က ဝဘ်ဆိုက်အားလုံးကို ခွင့်မပြုသေးပါ။ For other websites ကို Allow သို့ သတ်မှတ်ပါ။

browser.extension.setallwebsitesother = All Websites (သို့မဟုတ် Other Websites) ကို Allow သို့ သတ်မှတ်ပါ။

browser.extension.shareall = အားလုံး မျှဝေ

browser.extension.sharethemtoo = အဲဒါတွေပါ မျှဝေ

browser.extension.sharingeverysiteincludes = ဝဘ်ဆိုက်အားလုံးကို မျှဝေလျှင် မေးလ်နှင့် စကားပြောဝဘ်ဆိုက်များရှိ စာများ၊ ရိုက်ထားပြီး မပို့ရသေးသည့် စကားလုံးများပါဝင်ပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.extension.sitesetdenythere = အဲဒီမှာ Deny သတ်မှတ်ထားသည့် ဝဘ်ဆိုက်သည် ပိတ်လျက်ရှိသည်။

browser.extension.solstoneextensionleavesout = solstone အက်ပ်တိုးချဲ့ချက်က ချန်ထားသည်။ solstone အက်ပ်က Accessibility ခွင့်ပြုချက် ရမှ ဝဘ်ဆိုက်များကို ချန်ထားနိုင်မည်။

browser.extension.stopsharingeverysite = ဝဘ်ဆိုက်အားလုံး မျှဝေမှု ရပ်

browser.extension.stopsharingeverysite2 = ဝဘ်ဆိုက်အားလုံး မျှဝေခြင်းကို ရပ်ရန် Settings ထဲက Apps၊ Safari၊ Extensions၊ solstone အောက်တွင် All Websites (သို့မဟုတ် Other Websites) ကို Ask သို့ သတ်မှတ်ပါ။

browser.extension.stopsharingeverysite3 = ဝဘ်ဆိုက်အားလုံး မျှဝေခြင်းကို ရပ်ရန် Safari ၏ ဝဘ်ဆိုက်ဆက်တင်များတွင် For other websites ကို Ask သို့ သတ်မှတ်ပါ။

browser.failure.raw = ပြဿနာတစ်ခု ဖြစ်သွားသည် — { $raw }

browser.labels.onnow = အခု ဖွင့်ထားသည်

browser.labels.opensettings = ဆက်တင်များ ဖွင့်

browser.labels.updatenow = အခု အပ်ဒိတ်လုပ်

browser.manifest.description = ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များ၏ စာသား၊ လိပ်စာနှင့် အကြမ်းဖျင်း ဖွဲ့စည်းပုံကို solstone အက်ပ်တိုးချဲ့ချက်က လက်ခံပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.manifest.safaridescription = ခွင့်ပြုထားသည့် ဝဘ်ဆိုက်များ၏ စာသား၊ လိပ်စာနှင့် အကြမ်းဖျင်း ဖွဲ့စည်းပုံကို လက်ခံပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.options.addasite = ဝဘ်ဆိုက် ထည့်

browser.options.addsitesoneat = ဝဘ်ဆိုက် တစ်ခုချင်း ထည့်

browser.options.agreeaddsitesone = သဘောတူပြီး ဝဘ်ဆိုက် တစ်ခုချင်း ထည့်

browser.options.agreegoon = သဘောတူပြီး ဆက်လုပ်

browser.options.agreeshareeverysite = သဘောတူပြီး ဝဘ်ဆိုက်အားလုံး မျှဝေ

browser.options.choosefirst = ပထမဆုံး ဝဘ်ဆိုက် ရွေး

browser.options.documenttitle = solstone ဆက်တင်များ

browser.options.keepmysites = ရှိပြီးသား ဝဘ်ဆိုက်များ ဆက်ထား

browser.options.leaveout = ချန်ထား

browser.options.leaveoutasite = ဝဘ်ဆိုက် ချန်ထား

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
    *[computer] ဒီကွန်ပျူတာမှာ solstone အက်ပ်ကို ရှာဖွေနေသည်…
    [iphone] ဒီ iphone မှာ solstone အက်ပ်ကို ရှာဖွေနေသည်…
    [ipad] ဒီ ipad မှာ solstone အက်ပ်ကို ရှာဖွေနေသည်…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = ခဏရပ်

browser.options.pauseheading = solstone အက်ပ်နှင့်အတူ ခဏရပ်

browser.options.pausehelp = ဖွင့်ထားလျှင် ဒီကွန်ပျူတာရှိ solstone အက်ပ်ကို ခဏရပ်သည့်အခါ ဒီအက်ပ်တိုးချဲ့ချက်လည်း ခဏရပ်သည်။ ပိတ်ထားလျှင် solstone အက်ပ်ကို ခဏရပ်ထားသော်လည်း ဒီအက်ပ်တိုးချဲ့ချက်က မျှဝေထားသည့် ဝဘ်ဆိုက်များကို ဆက်လက် လက်ခံပြီး အားလုံး ဂျာနယ်ထဲ ဝင်သည်။

browser.options.pauselabel = solstone အက်ပ် ခဏရပ်လျှင် ဒီအက်ပ်တိုးချဲ့ချက်ပါ ခဏရပ်

browser.options.placeholder = mail.google.com

browser.options.readagain = ပြန်ဖတ်

browser.options.remove = ဖယ်ရှား

browser.options.shareeverysite = ဝဘ်ဆိုက်အားလုံး မျှဝေ

browser.options.siterowaria = { $action ->
    *[remove] { $host } ကို ဖယ်ရှား
    [include] { $host } ကို ပြန်ထည့်
}

browser.options.stopleavingout = ချန်ထားမှု ဖြုတ်

browser.options.takesin = solstone အက်ပ်တိုးချဲ့ချက်က လက်ခံသည့်အရာများ

browser.options.version = v{ $version }

browser.options.whatyoushare = မျှဝေသည့်အရာများ

browser.options.whichsitesdowant = ဂျာနယ်ထဲ ဘယ်ဝဘ်ဆိုက်တွေ ထည့်လိုပါသလဲ။

browser.options.yoursites = သင့်ဝဘ်ဆိုက်များ

browser.page.markerstate = { $phase ->
    *[on] ဖွင့်ထားသည်
    [paused] ခဏရပ်ထားသည်
}

browser.popup.about = အကြောင်း

browser.popup.added = ထည့်ပြီး

browser.popup.addedidle = ထည့်ပြီး။ တဘ်တစ်ခု ဖွင့်ပါ သို့မဟုတ် ပြန်ဖွင့်ပါ။

browser.popup.attentionheading = ဂရုစိုက်ရန် လိုသည့် ဝဘ်ဆိုက်များ

browser.popup.cantadd = ဒီစာမျက်နှာကို ထည့်မရပါ

browser.popup.copybutton = { $phase ->
    *[copy] ကူးယူ
    [copied] ကူးယူပြီး
}

browser.popup.copyfailed = ကူးယူမရပါ။ စာသားကို ရွေးပြီး ကူးယူပါ။

browser.popup.included = ပါဝင်သည်

browser.popup.leaveoutthis = ဒီဝဘ်ဆိုက်ကို ချန်ထား

browser.popup.leftout = ချန်ထားသည်

browser.popup.manage = စီမံ ›

browser.popup.notadded = မထည့်ရသေးပါ

browser.popup.nottakenin = အခု လက်မခံပါ

browser.popup.pauseall = { $phase ->
    *[running] အားလုံး ခဏရပ်
    [paused] ဆက်လုပ်
}

browser.popup.reloadtab = စတင်ရန် ဒီတဘ်ကို ပြန်ဖွင့်ပါ

browser.popup.removehost = { $arg1 } ကို ဖယ်ရှား

browser.popup.removethis = ဒီဝဘ်ဆိုက် ဖယ်ရှား

browser.popup.settings = ဆက်တင်များ ›

browser.popup.sharing = မျှဝေမှု

browser.popup.sitecountallon = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခု၊ အားလုံး ဖွင့်ထားသည်
}

browser.popup.sitecountallpaused = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခု၊ အားလုံး ခဏရပ်ထားသည်
}

browser.popup.sitecountmixed = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခု၊ { $on } ခု ဖွင့်ထားသည်
}

browser.popup.sitecountonly = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခု
}

browser.popup.stopleavinghostout = { $value1 } ၏ ချန်ထားမှု ဖြုတ်

browser.popup.stopleavingsiteout = ဒီဝဘ်ဆိုက်၏ ချန်ထားမှု ဖြုတ်

browser.popup.thispage = ဒီစာမျက်နှာ

browser.popup.whattakes = လက်ခံသည့်အရာများ

browser.status.apppausedheadline = { $surface ->
    *[desktop] solstone အက်ပ် ခဏရပ်ထားသည်
    [mobile] solstone အက်ပ်မှာ Safari ကို ခဏရပ်ထားသည်
}

browser.status.apppausednote = { $place ->
    *[computer] ဒီကွန်ပျူတာမှာ solstone အက်ပ် ခဏရပ်ထားသည်
    [iphone] ဒီ iphone မှာ solstone အက်ပ် ခဏရပ်ထားသည်
    [ipad] ဒီ ipad မှာ solstone အက်ပ် ခဏရပ်ထားသည်
}

browser.status.apppausedreason = { $surface ->
    *[desktop] ခဏရပ်ထားခြင်းကြောင့် လက်ခံထားပြီးသားများ ပို့ခြင်း မရပ်ပါ။ solstone အက်ပ်မှ ဆက်လုပ်ပါ။
    [mobile] ခဏရပ်ထားခြင်းကြောင့် လက်ခံထားပြီးသားများ ပို့ခြင်း မရပ်ပါ။ solstone အက်ပ်မှာ Safari ကို ပြန်ဖွင့်ပါ။
}

browser.status.cantreach = solstone အက်ပ်ကို ဆက်သွယ်မရပါ

browser.status.cantreachanswering = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်က မတုံ့ပြန်ပါ။ ဆက်လုပ်ရန် အက်ပ်ကို ဖွင့်ပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။
}

browser.status.cantreachgetapp = { $place ->
    *[computer] solstone အက်ပ်တိုးချဲ့ချက်က ဒီကွန်ပျူတာရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ ဒီကွန်ပျူတာမှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။
    [iphone] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ iphone ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ ဒီ iphone မှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။
    [ipad] solstone အက်ပ်တိုးချဲ့ချက်က ဒီ ipad ရှိ solstone အက်ပ်နှင့် တွဲအလုပ်လုပ်သည်။ ဒီ ipad မှာ solstone အက်ပ် မရှိသေးလျှင် { $site } မှ ရယူပါ။
}

browser.status.cantreachreopen = { $place ->
    *[computer] ဒီကွန်ပျူတာမှာ solstone အက်ပ်ကို ဖွင့်ပါ။ ဖွင့်ထားပြီးသားဆိုလျှင် အက်ပ်၏ ဆက်တင်များထဲက ရင်းမြစ်များအောက်တွင် ကြည့်ပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်က အခု မတုံ့ပြန်ပါ။ အက်ပ်တိုးချဲ့ချက်က အလိုအလျောက် ထပ်စမ်းမည်။
}

browser.status.changingsites = ဝဘ်ဆိုက်များ ပြောင်းနေသည်

browser.status.connecting = solstone အက်ပ်နှင့် ချိတ်ဆက်နေသည်

browser.status.finishsetup = ကနဦး စီစဉ်သတ်မှတ်မှု အပြီးသတ်

browser.status.foundsolstoneapp = solstone အက်ပ်ကို တွေ့ပြီ

browser.status.foundsolstoneapps = solstone အက်ပ်ကို တွေ့ပြီ။ အခု ခဏရပ်ထားသည်။

browser.status.getapp = solstone အက်ပ် ရယူ

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
    *[selected] အခု သင့်ဝဘ်ဆိုက် တစ်ခုမှ ဖွင့်မထားပါ။
    [all] အခု မျှဝေထားသည့် ဝဘ်ဆိုက် တစ်ခုမှ ဖွင့်မထားပါ။
}

browser.status.intakeheld = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်က အခု စာမျက်နှာအသစ်များကို လက်မခံပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်က အခု စာမျက်နှာအသစ်များကို လက်မခံပါ။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်က အခု စာမျက်နှာအသစ်များကို လက်မခံပါ။
}

browser.status.keptfornow = { $place ->
    *[computer] လောလောဆယ် ဒီကွန်ပျူတာမှာ သိမ်းထားသည်
    [iphone] လောလောဆယ် ဒီ iphone မှာ သိမ်းထားသည်
    [ipad] လောလောဆယ် ဒီ ipad မှာ သိမ်းထားသည်
}

browser.status.keptfornowreason = { $place ->
    *[computer] ဒီဘရောက်ဇာမှ မျှဝေထားသမျှကို လောလောဆယ် ဒီကွန်ပျူတာမှာ သိမ်းထားသည်။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။
    [iphone] ဒီဘရောက်ဇာမှ မျှဝေထားသမျှကို လောလောဆယ် ဒီ iphone မှာ သိမ်းထားသည်။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။
    [ipad] ဒီဘရောက်ဇာမှ မျှဝေထားသမျှကို လောလောဆယ် ဒီ ipad မှာ သိမ်းထားသည်။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။
}

browser.status.keptwaiting = { $place ->
    *[computer] ဒီကွန်ပျူတာမှာ သိမ်းထားပြီး ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်
    [iphone] ဒီ iphone မှာ သိမ်းထားပြီး ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်
    [ipad] ဒီ ipad မှာ သိမ်းထားပြီး ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်
}

browser.status.lastpages = နောက်ဆုံး စာမျက်နှာများ ဂျာနယ်ထဲ ရောက်ပြီး

browser.status.lostbrowsers = ဘရောက်ဇာများမှ မျှဝေခဲ့သမျှထဲမှ တစ်ပိုင်းကို သိမ်းမရသဖြင့် ဂျာနယ်ထဲ ဝင်မည်မဟုတ်ပါ။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။

browser.status.lostthis = ဒီဘရောက်ဇာမှ မျှဝေခဲ့သမျှထဲမှ တစ်ပိုင်းကို သိမ်းမရသဖြင့် ဂျာနယ်ထဲ ဝင်မည်မဟုတ်ပါ။

browser.status.noroom = အခု နောက်ထပ်လက်ခံရန် နေရာမရှိပါ

browser.status.nosites = ဝဘ်ဆိုက် မရှိသေးပါ

browser.status.nothingfrombrowser = ဒီဘရောက်ဇာမှ အသစ် ဘာမှလက်မခံပါ

browser.status.nothingnew = အသစ် ဘာမှလက်မခံပါ

browser.status.nothingrightnow = အခု အသစ် ဘာမှလက်မခံပါ

browser.status.nothingwaiting = ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည့်အရာ မရှိပါ

browser.status.notpaired = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပြီး ပြန်လာပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပြီး ဂျာနယ်၏ အမှတ်အသားကို အတည်ပြုပါ။ ပြီးလျှင် ပြန်လာပါ။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်ကို ဂျာနယ်နှင့် တွဲချိတ်ပြီး ဂျာနယ်၏ အမှတ်အသားကို အတည်ပြုပါ။ ပြီးလျှင် ပြန်လာပါ။
}

browser.status.notpairedheadline = solstone အက်ပ်ကို တွဲမချိတ်ရသေးပါ

browser.status.notreaching = ဂျာနယ်ထဲ မရောက်ပါ

browser.status.nowordyet = ဂျာနယ်ထဲ ရောက်နေခြင်း ရှိမရှိ မသိရသေးပါ

browser.status.openandadd = မျှဝေလိုသည့် ဝဘ်ဆိုက်ကို ဖွင့်ပြီး "ဒီဝဘ်ဆိုက် ထည့်" ကို ရွေးပါ။

browser.status.pagesoff = solstone အက်ပ်မှာ ဘရောက်ဇာ စာမျက်နှာများကို ပိတ်ထားသည်

browser.status.pausedhere = ဒီဘရောက်ဇာမှာ ခဏရပ်ထားသည်

browser.status.pausedoesnthold = ခဏရပ်ထားခြင်းကြောင့် လက်ခံထားပြီးသားများ ပို့ခြင်း မရပ်ပါ။

browser.status.pressure = ဒီဘရောက်ဇာမှ မျှဝေထားသမျှကို solstone အက်ပ်က လက်ခံရန် စောင့်နေသည်။ နေရာလွတ်လာလျှင် စာမျက်နှာအသစ်များကို ပြန်လက်ခံမည်။

browser.status.reaching = ဂျာနယ်ထဲ ရောက်နေသည်

browser.status.readthenchoose = solstone အက်ပ်တိုးချဲ့ချက်က ဘာတွေ လက်ခံသည်ကို ဖတ်ပြီး ပထမဆုံး ဝဘ်ဆိုက်ကို ရွေးပါ။

browser.status.sitesneedattention = { $count ->
    *[other] ဝဘ်ဆိုက် { $count } ခုကို ဂရုစိုက်ရန် လိုသည်
}

browser.status.somecouldnt = စာမျက်နှာအချို့ကို သိမ်းမရပါ

browser.status.stopleavinghostout = { $value1 } ၏ ချန်ထားမှု ဖြုတ်

browser.status.storefull = { $place ->
    *[computer] ဘရောက်ဇာများမှ မျှဝေသမျှအတွက် ဒီကွန်ပျူတာရှိ နေရာ ပြည့်နေသည်။ နေရာလွတ်လာလျှင် စာမျက်နှာအသစ်များကို ပြန်လက်ခံမည်။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။
    [iphone] ဒီ iphone မှာ Safari စာမျက်နှာများအတွက် နေရာ ပြည့်နေသည်။ နေရာလွတ်ရန် solstone အက်ပ်ကို ဖွင့်ပါ။
    [ipad] ဒီ ipad မှာ Safari စာမျက်နှာများအတွက် နေရာ ပြည့်နေသည်။ နေရာလွတ်ရန် solstone အက်ပ်ကို ဖွင့်ပါ။
}

browser.status.turnpageson = solstone အက်ပ်၏ ဆက်တင်များထဲက ရင်းမြစ်များအောက်တွင် ဘရောက်ဇာ စာမျက်နှာများကို ပြန်ဖွင့်ပါ။

browser.status.unavailable = အခြေအနေ မရနိုင်ပါ

browser.status.unavailablereason = solstone အက်ပ်တိုးချဲ့ချက်က အခု အခြေအနေကို မပြနိုင်ပါ။

browser.status.untilanswers = မတုံ့ပြန်မချင်း ဘာမှလက်မခံပါ

browser.status.untilpaired = မတွဲချိတ်မချင်း ဘာမှလက်မခံပါ

browser.status.untilroom = နေရာမလွတ်မချင်း အသစ် ဘာမှလက်မခံပါ

browser.status.untilsaved = ဒါကို မသိမ်းမချင်း အသစ် ဘာမှလက်မခံပါ

browser.status.untilupdated = အပ်ဒိတ်မလုပ်မချင်း အသစ် ဘာမှလက်မခံပါ

browser.status.untilyouadd = ဝဘ်ဆိုက်တစ်ခု မထည့်မချင်း ဘာမှလက်မခံပါ

browser.status.untilyoudo = အဲဒီအဆင့် မပြီးမချင်း ဘာမှလက်မခံပါ

browser.status.updateapp = { $place ->
    *[computer] ဒီအက်ပ်တိုးချဲ့ချက်အတွက် ဒီကွန်ပျူတာရှိ solstone အက်ပ် ဗားရှင်းအသစ် လိုသည်။ solstone အက်ပ်၏ ဆက်တင်များထဲက အပ်ဒိတ်များအောက်တွင် ကြည့်ပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်ကို အပ်ဒိတ်လုပ်ပါ။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်ကို အပ်ဒိတ်လုပ်ပါ။
}

browser.status.updateappheadline = solstone အက်ပ် အပ်ဒိတ်လုပ်

browser.status.updatechecking = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က အခု စစ်ဆေးနေသည်။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က အခု စစ်ဆေးနေသည်။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က အခု စစ်ဆေးနေသည်။
}

browser.status.updateextension = solstone အက်ပ်တိုးချဲ့ချက် အပ်ဒိတ်လုပ်

browser.status.updatefirefoxmanual = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Firefox တွင် Add-ons and themes ကို ဖွင့်ပြီး ဂီယာမီနူးမှ Check for Updates ကို ရွေးပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Firefox တွင် Add-ons and themes ကို ဖွင့်ပြီး ဂီယာမီနူးမှ Check for Updates ကို ရွေးပါ။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Firefox တွင် Add-ons and themes ကို ဖွင့်ပြီး ဂီယာမီနူးမှ Check for Updates ကို ရွေးပါ။
}

browser.status.updatepending = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က မတွေ့သေးပါ။ အလိုအလျောက် ထပ်စစ်မည်။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က မတွေ့သေးပါ။ အလိုအလျောက် ထပ်စစ်မည်။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ { $browser } က မတွေ့သေးပါ။ အလိုအလျောက် ထပ်စစ်မည်။
}

browser.status.updateready = အပ်ဒိတ်လုပ်ရန် အဆင်သင့်ဖြစ်ပြီ။

browser.status.updatesafarimanual = { $place ->
    *[computer] ဒီကွန်ပျူတာရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Safari တွင် ၎င်းက solstone အက်ပ်နှင့်အတူ ပါလာသဖြင့် solstone အက်ပ်ကို အပ်ဒိတ်လုပ်ပါ။
    [iphone] ဒီ iphone ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Safari တွင် ၎င်းက solstone အက်ပ်နှင့်အတူ ပါလာသဖြင့် solstone အက်ပ်ကို အပ်ဒိတ်လုပ်ပါ။
    [ipad] ဒီ ipad ရှိ solstone အက်ပ်အတွက် ဒီအက်ပ်တိုးချဲ့ချက် ဗားရှင်းအသစ် လိုသည်။ Safari တွင် ၎င်းက solstone အက်ပ်နှင့်အတူ ပါလာသဖြင့် solstone အက်ပ်ကို အပ်ဒိတ်လုပ်ပါ။
}

browser.status.waitedweek = { $place ->
    *[computer] ဘရောက်ဇာများမှ စာမျက်နှာအချို့ ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်မှာ တစ်ပတ်ကျော်ပြီ။ ဒီကွန်ပျူတာမှာ ဆက်သိမ်းထားသည်။ solstone အက်ပ်မှာ အသေးစိတ် ကြည့်နိုင်သည်။
    [iphone] Safari မှ စာမျက်နှာအချို့ ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်မှာ တစ်ပတ်ကျော်ပြီ။ ဒီ iphone မှာ ဆက်သိမ်းထားသည်။ solstone အက်ပ်ကို ဖွင့်သည့်အခါ ဂျာနယ်ထဲ ဝင်မည်။
    [ipad] Safari မှ စာမျက်နှာအချို့ ဂျာနယ်ထဲ ဝင်ရန် စောင့်နေသည်မှာ တစ်ပတ်ကျော်ပြီ။ ဒီ ipad မှာ ဆက်သိမ်းထားသည်။ solstone အက်ပ်ကို ဖွင့်သည့်အခါ ဂျာနယ်ထဲ ဝင်မည်။
}

browser.status.waitedweekheadline = စာမျက်နှာအချို့ စောင့်နေသည်မှာ တစ်ပတ်ကျော်ပြီ

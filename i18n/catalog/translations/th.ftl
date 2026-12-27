browser.about.block = ส่วนขยาย solstone { $version } · { $os } { $os_version } · { $arch }
    { $journal }

browser.about.daysago = { $count ->
    *[other] { $count } วันก่อน
    }

browser.about.extensionversion = ส่วนขยาย solstone { $value1 }

browser.about.hoursago = { $count ->
    *[other] { $count } ชั่วโมงก่อน
    }

browser.about.journalunknown = ไม่ทราบเวอร์ชันของ journal

browser.about.justnow = เมื่อสักครู่

browser.about.lastseen = { $space }· พบล่าสุด { $value1 }

browser.about.lines = { $own }
    { $journal }

browser.about.minutesago = { $count ->
    *[other] { $count } นาทีก่อน
    }

browser.brand.name = solstone

browser.chrome.addthissite = เพิ่มเว็บไซต์นี้

browser.chrome.dismiss = ปิด

browser.chrome.inyourbrowser = ในเบราว์เซอร์ของคุณ

browser.chrome.itgoesto = ส่งไปที่

browser.copy.accessdeniedhelp = { $surface ->
   *[safari-desktop] หากต้องการรวมเว็บไซต์ ให้ตั้งค่าเป็น "อนุญาต" ในการตั้งค่าเว็บไซต์ของ Safari สำหรับ solstone
    [safari-mobile] หากต้องการรวมเว็บไซต์ ให้ตั้งค่าเป็น "อนุญาต" ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone
}

browser.copy.accessgrantedjoin = { $granted }

browser.copy.accessgrantednote = { $surface ->
   *[safari-desktop] เว็บไซต์ที่ตั้งเป็น "ปฏิเสธ" ในการตั้งค่าเว็บไซต์ของ Safari จะยังปิดอยู่
    [safari-mobile] เว็บไซต์ที่ตั้งเป็น "ปฏิเสธ" ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone จะยังปิดอยู่
}

browser.copy.addblockedbelow = Safari จะไม่ถามเกี่ยวกับ { $arg1 } ตราบใดที่ยังอนุญาต { $under } หากต้องการเพิ่ม { $arg3 } ให้ตั้งเป็น "อนุญาต" ในการตั้งค่าเว็บไซต์ของ Safari

browser.copy.adddenied = ไม่ได้รับสิทธิ์ ยังไม่ได้เพิ่มอะไร

browser.copy.added = { $scope ->
   *[exact] เพิ่ม { $host } แล้ว
    [whole] เพิ่มเว็บไซต์และหน้าทั้งหมดภายใต้ { $host } แล้ว
}

browser.copy.addedjoined = { $scope ->
   *[exact] เพิ่ม { $host } แล้ว
    [whole] เพิ่มเว็บไซต์และหน้าทั้งหมดภายใต้ { $host } แล้ว
}

browser.copy.addhelp = การเพิ่ม bank.com จะแชร์ทุกเว็บไซต์และหน้าภายใต้ bank.com เช่น www.bank.com และ login.bank.com หากต้องการแชร์เฉพาะบางส่วน ให้เพิ่มที่อยู่นั้น เช่น mail.google.com

browser.copy.addhelpjoined = { $browser ->
    [firefox] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Firefox จะเปิดด้วย
    [edge] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Edge จะเปิดด้วย
    [chrome] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Chrome จะเปิดด้วย
    [safari] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Safari จะเปิดด้วย
   *[other] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของเบราว์เซอร์จะเปิดด้วย
}

browser.copy.addhelpsuffix = { $browser ->
    [firefox] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Firefox จะเพิ่มไว้ที่นี่ด้วย
    [edge] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Edge จะเพิ่มไว้ที่นี่ด้วย
    [chrome] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Chrome จะเพิ่มไว้ที่นี่ด้วย
    [safari] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของ Safari จะเพิ่มไว้ที่นี่ด้วย
   *[other] เว็บไซต์ที่คุณอนุญาตในการตั้งค่าของเบราว์เซอร์จะเพิ่มไว้ที่นี่ด้วย
}

browser.copy.addnotnow = เพิ่มเว็บไซต์ตอนนี้ไม่ได้ ดูสาเหตุจากสถานะด้านบน

browser.copy.allowin = { $browser ->
    [firefox] อนุญาตใน Firefox
    [edge] อนุญาตใน Edge
    [chrome] อนุญาตใน Chrome
    [safari] อนุญาตใน Safari
   *[other] อนุญาตในเบราว์เซอร์ของคุณ
}

browser.copy.allowsallofbutthe = { $value1 } อนุญาตทั้ง { $value2 } แต่ส่วนขยาย solstone รับข้อมูลเฉพาะส่วนที่คุณเพิ่ม การแชร์ทั้งหมดอาจรวมถึงข้อความบนเว็บไซต์อีเมลและแชต รวมทั้งคำที่คุณพิมพ์แต่ยังไม่ได้ส่ง ทั้งหมดจะไปยัง journal ของคุณ

browser.copy.allowseverywebsitesoevery = { $value1 } อนุญาตทุกเว็บไซต์ ทุกเว็บไซต์จึงเปิดอยู่ ยกเว้นที่คุณเว้นไว้

browser.copy.allowsmoreofsomesites = { $value1 } อนุญาตให้เข้าถึงบางเว็บไซต์ที่คุณเพิ่มในขอบเขตที่กว้างขึ้น เช่น { $value2 } แต่ส่วนขยาย solstone รับข้อมูลเฉพาะส่วนที่คุณเพิ่ม การแชร์ทั้งหมดอาจรวมถึงข้อความบนเว็บไซต์อีเมลและแชต รวมทั้งคำที่คุณพิมพ์แต่ยังไม่ได้ส่ง ทั้งหมดจะไปยัง journal ของคุณ

browser.copy.allowsmorethanyoursites = { $value1 } อนุญาตให้เข้าถึงมากกว่าเว็บไซต์ที่คุณเลือก { $value2 }

browser.copy.allowsthesolstoneextensionon = { $value1 } อนุญาตให้ส่วนขยาย solstone ทำงานบนทุกเว็บไซต์ แต่ส่วนขยายจะรับข้อมูลจากเว็บไซต์ที่คุณเพิ่มเท่านั้น การแชร์ทุกเว็บไซต์รวมถึงข้อความบนเว็บไซต์อีเมลและแชต รวมทั้งคำที่คุณพิมพ์แต่ยังไม่ได้ส่ง ทั้งหมดจะไปยัง journal ของคุณ

browser.copy.allowsthesolstoneextensionon2 = { $value1 } อนุญาตให้ส่วนขยาย solstone ทำงานบนเว็บไซต์ที่คุณไม่ได้เพิ่ม เช่น { $value2 } แต่ส่วนขยายจะรับข้อมูลจากเว็บไซต์ที่คุณเพิ่มเท่านั้น การแชร์เว็บไซต์เหล่านั้นอาจรวมถึงข้อความบนเว็บไซต์อีเมลและแชต รวมทั้งคำที่คุณพิมพ์แต่ยังไม่ได้ส่ง ทั้งหมดจะไปยัง journal ของคุณ

browser.copy.allsitesandpagesare = ยกเลิกการเว้นทุกเว็บไซต์และหน้าภายใต้ { $value1 } แล้ว

browser.copy.alreadyallowseverywebsiteso = { $value1 } อนุญาตทุกเว็บไซต์อยู่แล้ว หากยอมรับ คุณจะแชร์ทุกเว็บไซต์ หากต้องการเลือกทีละเว็บไซต์ ให้เปลี่ยนตัวเลือกนี้ใน { $value2 } ก่อน

browser.copy.appleftoutaway = แอป solstone เว้นไว้ด้วย

browser.copy.appleftoutsiteson = เว้นไว้จาก journal ของคุณ รวมถึงหน้าต่างเบราว์เซอร์นี้ในข้อมูลหน้าจอและกิจกรรม

browser.copy.appleftoutunreadable = ส่วนขยาย solstone เว้นไว้ แอป solstone อ่านที่อยู่หน้าเว็บของ { $value1 } ไม่ได้ในตอนนี้ จึงเว้น { $value1 } จากข้อมูลหน้าจอที่แอปรับจนกว่าจะอ่านที่อยู่ได้

browser.copy.apponlyleftout = เว้นไว้ในแอป solstone

browser.copy.browsername = { $brand ->
    [firefox] Firefox
    [edge] Edge
    [chrome] Chrome
    [safari] Safari
   *[other] เบราว์เซอร์ของคุณ
}

browser.copy.checkagain = ตรวจสอบอีกครั้ง

browser.copy.checking = { $browser ->
    [firefox] กำลังตรวจสอบ Firefox…
    [edge] กำลังตรวจสอบ Edge…
    [chrome] กำลังตรวจสอบ Chrome…
    [safari] กำลังตรวจสอบ Safari…
   *[other] กำลังตรวจสอบเบราว์เซอร์ของคุณ…
}

browser.copy.couldntcheck = { $browser ->
    [firefox] ตรวจสอบสิ่งที่ Firefox อนุญาตไม่ได้ ลองอีกครั้ง
    [edge] ตรวจสอบสิ่งที่ Edge อนุญาตไม่ได้ ลองอีกครั้ง
    [chrome] ตรวจสอบสิ่งที่ Chrome อนุญาตไม่ได้ ลองอีกครั้ง
    [safari] ตรวจสอบสิ่งที่ Safari อนุญาตไม่ได้ ลองอีกครั้ง
   *[other] ตรวจสอบสิ่งที่เบราว์เซอร์ของคุณอนุญาตไม่ได้ ลองอีกครั้ง
}

browser.copy.couldntstart = เริ่มรับข้อมูลจากเว็บไซต์ของคุณไม่ได้

browser.copy.deniednote = { $surface ->
   *[safari-desktop] หากต้องการรวมเว็บไซต์นี้ ให้ตั้งเป็น "อนุญาต" ในการตั้งค่าเว็บไซต์ของ Safari
    [safari-mobile] หากต้องการรวมเว็บไซต์นี้ ให้ตั้งเป็น "อนุญาต" ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone
}

browser.copy.deniedtitle = { $browser ->
    [firefox] Firefox ไม่อนุญาตให้ส่วนขยายนี้รับข้อมูลจากเว็บไซต์เหล่านี้:
    [edge] Edge ไม่อนุญาตให้ส่วนขยายนี้รับข้อมูลจากเว็บไซต์เหล่านี้:
    [chrome] Chrome ไม่อนุญาตให้ส่วนขยายนี้รับข้อมูลจากเว็บไซต์เหล่านี้:
    [safari] Safari ปฏิเสธสิทธิ์สำหรับเว็บไซต์เหล่านี้ จึงไม่มีการรับข้อมูล:
   *[other] เบราว์เซอร์ของคุณไม่อนุญาตให้ส่วนขยายนี้รับข้อมูลจากเว็บไซต์เหล่านี้:
}

browser.copy.denyingsite = { $browser ->
    [firefox] Firefox ปฏิเสธสิทธิ์สำหรับเว็บไซต์นี้
    [edge] Edge ปฏิเสธสิทธิ์สำหรับเว็บไซต์นี้
    [chrome] Chrome ปฏิเสธสิทธิ์สำหรับเว็บไซต์นี้
    [safari] Safari ปฏิเสธสิทธิ์สำหรับเว็บไซต์นี้
   *[other] เบราว์เซอร์ของคุณปฏิเสธสิทธิ์สำหรับเว็บไซต์นี้
}

browser.copy.desktopactivityon = ส่วนขยาย solstone ไม่รับข้อมูลจากเว็บไซต์นี้ แต่กิจกรรมในเบราว์เซอร์นี้ยังส่งไปยัง journal ของคุณ

browser.copy.desktopscreenon = ส่วนขยาย solstone ไม่รับข้อมูลจากเว็บไซต์นี้ แต่ข้อมูลหน้าจอของคุณยังส่งไปยัง journal ของคุณ

browser.copy.disclosure = { $place ->
   *[computer] ข้อมูลไปที่ไหน: ไม่มีข้อมูลออกจากเบราว์เซอร์นี้ ยกเว้นที่ส่งไปยังแอป solstone บนเครื่องนี้ จากนั้นข้อมูลจะไปยัง journal ของคุณผ่านการเชื่อมต่อที่แอป solstone ใช้อยู่แล้ว
    [iphone] ข้อมูลไปที่ไหน: ไม่มีข้อมูลออกจากเบราว์เซอร์นี้ ยกเว้นที่ส่งไปยังแอป solstone บน iphone เครื่องนี้ จากนั้นข้อมูลจะไปยัง journal ของคุณผ่านการเชื่อมต่อที่แอป solstone ใช้อยู่แล้ว ส่วนขยาย solstone ยังรับข้อมูลจากเว็บไซต์ที่คุณอนุญาตขณะที่แอป solstone ปิดอยู่ ข้อมูลที่รับจะรออยู่บน iphone เครื่องนี้และส่งไปยัง journal ของคุณเมื่อเปิดแอป solstone ครั้งถัดไป
    [ipad] ข้อมูลไปที่ไหน: ไม่มีข้อมูลออกจากเบราว์เซอร์นี้ ยกเว้นที่ส่งไปยังแอป solstone บน ipad เครื่องนี้ จากนั้นข้อมูลจะไปยัง journal ของคุณผ่านการเชื่อมต่อที่แอป solstone ใช้อยู่แล้ว ส่วนขยาย solstone ยังรับข้อมูลจากเว็บไซต์ที่คุณอนุญาตขณะที่แอป solstone ปิดอยู่ ข้อมูลที่รับจะรออยู่บน ipad เครื่องนี้และส่งไปยัง journal ของคุณเมื่อเปิดแอป solstone ครั้งถัดไป
}

browser.copy.disclosurepause = { $surface ->
   *[desktop] คุณพักได้ทุกเมื่อในส่วนขยาย solstone เมื่อพักแอป solstone ส่วนขยายนี้จะหยุดด้วย เว้นแต่คุณปิดตัวเลือกนี้ในการตั้งค่า การพักไม่ระงับการส่งข้อมูลที่รับมาแล้ว ถ้านำเว็บไซต์ออก จะไม่มีข้อมูลใหม่จากเว็บไซต์นั้น ข้อมูลที่อยู่ใน journal ของคุณแล้วจะยังอยู่ที่เดิม
    [mobile] คุณพักได้ทุกเมื่อในส่วนขยาย solstone การพักไม่ระงับการส่งข้อมูลที่รับมาแล้ว ถ้านำเว็บไซต์ออก จะไม่มีข้อมูลใหม่จากเว็บไซต์นั้น ข้อมูลที่อยู่ใน journal ของคุณแล้วจะยังอยู่ที่เดิม
}

browser.copy.disclosureprivate = { $surface ->
   *[desktop] ส่วนขยาย solstone ไม่รับข้อมูลจากหน้าต่างส่วนตัว แม้เบราว์เซอร์ของคุณจะอนุญาตให้ส่วนขยายทำงานในหน้าต่างนั้น ข้อนี้ใช้กับส่วนขยายนี้เท่านั้น
    [mobile] ส่วนขยาย solstone ไม่รับข้อมูลจากการเลือกชมเว็บแบบส่วนตัว แม้ Safari จะอนุญาตให้ส่วนขยายทำงานในโหมดนั้น ข้อนี้ใช้กับส่วนขยายนี้เท่านั้น
}

browser.copy.disclosurerest = ส่วนขยาย solstone รับข้อมูลจากเว็บไซต์ที่คุณอนุญาตในเบราว์เซอร์ ซึ่งอาจเป็นทุกเว็บไซต์ เมื่อเปิดแท็บของเว็บไซต์เหล่านั้น ส่วนขยายจะรับข้อความและโครงร่างคร่าว ๆ ของหน้า ทั้งหมดจะไปยัง journal ของคุณ:
    - ข้อความที่เห็นได้ ข้อความที่ต้องเลื่อนจึงเห็น ข้อความในแท็บเบื้องหลัง ป้ายกำกับบางส่วนที่หน้ามีให้โปรแกรมอ่านหน้าจอและข้อความแนะนำเครื่องมือ รวมถึงข้อความที่มีอยู่ในหน้าแต่ไม่ได้แสดง
    - ที่อยู่ของแต่ละหน้า โดยตัดส่วนหลัง ? หรือ # ชื่อหน้า เวลาที่คุณเปิดดู และเว็บไซต์ปลายทางของลิงก์
    - แท็บอยู่เบื้องหน้าหรือไม่ หน้าต่างได้รับโฟกัสหรือไม่ มีเสียงหรือวิดีโอกำลังเล่นหรือไม่ ภาษาของหน้า เบราว์เซอร์ที่ใช้ และระยะเวลาที่เปิดแท็บ
    - ข้อความของคุณบนเว็บไซต์อีเมลหรือแชต
    - คำบางส่วนที่พิมพ์แต่ยังไม่ได้ส่ง และสิ่งใดก็ตามที่เว็บไซต์แสดง รวมถึงสิ่งที่คุณอาจถือว่าเป็นความลับ เช่น รหัสในอีเมล{ $blank }ไม่รับพิกเซลหรือ HTML ดิบ ไม่รับข้อมูลจากเว็บไซต์ที่คุณเว้นไว้ แต่ยังรับจากเว็บไซต์อื่นที่แสดงอยู่ภายในหน้าเหล่านั้น{ $blank }ไม่มีการวิเคราะห์ข้อมูล (analytics) ไม่มีการส่งข้อมูลวัดการทำงาน ไม่มีการส่งข้อมูลกลับ ไม่มีการนับจำนวนคน

browser.copy.extensionleftout = ส่วนขยาย solstone เว้นไว้

browser.copy.failadd = เพิ่มเว็บไซต์ไม่ได้ ลองอีกครั้ง

browser.copy.failedbody = { $browser ->
    [firefox] เกิดข้อผิดพลาดขณะเปิดทุกเว็บไซต์ใน Firefox
    [edge] เกิดข้อผิดพลาดขณะเปิดทุกเว็บไซต์ใน Edge
    [chrome] เกิดข้อผิดพลาดขณะเปิดทุกเว็บไซต์ใน Chrome
    [safari] เกิดข้อผิดพลาดขณะเปิดทุกเว็บไซต์ใน Safari
   *[other] เกิดข้อผิดพลาดขณะเปิดทุกเว็บไซต์ในเบราว์เซอร์ของคุณ
}

browser.copy.failgeneric = เกิดข้อผิดพลาด ลองอีกครั้ง

browser.copy.failleftout = เว็บไซต์นี้ถูกเว้นไว้ ยกเลิกการเว้นไว้ก่อน

browser.copy.failpage = เก็บหน้าจากเว็บไซต์นี้ไม่ได้

browser.copy.failpageretry = เก็บหน้าจากเว็บไซต์นี้ไม่ได้ ส่วนขยายจะลองอีกครั้งเมื่อหน้าเปลี่ยน

browser.copy.failrestartsite = เริ่มรับข้อมูลจากเว็บไซต์นี้ไม่ได้ ให้นำออกแล้วเพิ่มอีกครั้ง

browser.copy.failsave = บันทึกรายการนั้นไม่ได้ ลองอีกครั้ง

browser.copy.failsetupfirst = ตั้งค่าให้เสร็จก่อน

browser.copy.failsite = เกิดข้อผิดพลาดกับเว็บไซต์นี้

browser.copy.failsitefull = ตอนนี้ไม่มีพื้นที่รับข้อมูลเพิ่มจากเว็บไซต์นี้

browser.copy.fielderror = ป้อนที่อยู่เว็บไซต์ เช่น mail.google.com

browser.copy.hostalready = { $host } อยู่ในรายการของคุณแล้ว

browser.copy.hostremoved = นำ { $host } ออกแล้ว จะไม่มีข้อมูลใหม่จากเว็บไซต์นี้ ข้อมูลที่อยู่ใน journal ของคุณแล้วจะยังอยู่ที่เดิม

browser.copy.isleftoutstopleaving = { $value1 } ถูกเว้นไว้ ยกเลิกการเว้นไว้ก่อน

browser.copy.isnolongerleftout = ยกเลิกการเว้น { $value1 } แล้ว

browser.copy.isntallowingeverywebsite = { $value1 } ไม่ได้อนุญาตทุกเว็บไซต์

browser.copy.leaveouthelp = การเว้น bank.com จะเว้นทุกเว็บไซต์และหน้าภายใต้ bank.com เช่น www.bank.com และ login.bank.com แม้จะแสดงอยู่ในหน้าอื่น เว็บไซต์อื่นที่แสดงอยู่ในหน้าเหล่านั้นยังถูกแชร์ เว้นแต่คุณจะเว้นไว้ด้วย

browser.copy.leaveoutneedsaccess = หากต้องการเว้นเว็บไซต์ ให้เปิดสิทธิ์ "การช่วยการเข้าถึง" ในการตั้งค่าของแอป solstone

browser.copy.leaveoutnote = { $scope ->
   *[exact] การเว้นนี้ครอบคลุม { $host } เว็บไซต์อื่นที่แสดงอยู่ในหน้าของเว็บไซต์นี้ยังถูกแชร์
    [whole] การเว้นนี้ครอบคลุมทุกเว็บไซต์และหน้าภายใต้ { $host } เว็บไซต์อื่นที่แสดงอยู่ในหน้าเหล่านั้นยังถูกแชร์
}

browser.copy.leftoutannouncement = { $scope ->
   *[exact] เว้น { $host } ไว้แล้ว เว็บไซต์อื่นที่แสดงอยู่ในหน้าของเว็บไซต์นี้ยังถูกแชร์
    [whole] เว้นทุกเว็บไซต์และหน้าภายใต้ { $host } ไว้แล้ว เว็บไซต์อื่นที่แสดงอยู่ในหน้าเหล่านั้นยังถูกแชร์
}

browser.copy.leftoutsummary = { $count ->
   *[other] เว้นไว้ { $count } เว็บไซต์
}

browser.copy.linuxcantreach = { $place ->
   *[computer] เปิดแอป solstone บนเครื่องนี้ หากแอปทำงานอยู่แล้ว ใช้ { $doctor } เพื่อดูปัญหา
    [iphone] เปิดแอป solstone บน iphone เครื่องนี้ หากแอปทำงานอยู่แล้ว ใช้ { $doctor } เพื่อดูปัญหา
    [ipad] เปิดแอป solstone บน ipad เครื่องนี้ หากแอปทำงานอยู่แล้ว ใช้ { $doctor } เพื่อดูปัญหา
}

browser.copy.linuxintakeoff = เปิดอีกครั้งด้วย { $cmd }

browser.copy.linuxstep1intake = เปิดด้วย { $cmd }

browser.copy.linuxupdate = { $place ->
   *[computer] ส่วนขยายนี้ต้องใช้แอป solstone เวอร์ชันใหม่กว่าบนเครื่องนี้ ให้รัน { $cmd } เพื่ออัปเดต
    [iphone] ส่วนขยายนี้ต้องใช้แอป solstone เวอร์ชันใหม่กว่าบน iphone เครื่องนี้ ให้รัน { $cmd } เพื่ออัปเดต
    [ipad] ส่วนขยายนี้ต้องใช้แอป solstone เวอร์ชันใหม่กว่าบน ipad เครื่องนี้ ให้รัน { $cmd } เพื่ออัปเดต
}

browser.copy.nowallowseverywebsiteevery = ตอนนี้ { $value1 } อนุญาตทุกเว็บไซต์ ทุกเว็บไซต์เปิดอยู่ ยกเว้นที่คุณเว้นไว้

browser.copy.onlythesitesalreadyallows = เปิดเฉพาะเว็บไซต์ที่ { $value1 } อนุญาตอยู่แล้ว

browser.copy.permissionschanged = { $browser ->
    [firefox] สิทธิ์ของ Firefox เปลี่ยนระหว่างบันทึก ลองอีกครั้ง
    [edge] สิทธิ์ของ Edge เปลี่ยนระหว่างบันทึก ลองอีกครั้ง
    [chrome] สิทธิ์ของ Chrome เปลี่ยนระหว่างบันทึก ลองอีกครั้ง
    [safari] สิทธิ์ของ Safari เปลี่ยนระหว่างบันทึก ลองอีกครั้ง
   *[other] สิทธิ์ของเบราว์เซอร์เปลี่ยนระหว่างบันทึก ลองอีกครั้ง
}

browser.copy.privatenote = { $surface ->
   *[desktop] ส่วนขยายนี้ไม่รับข้อมูลจากการท่องเว็บแบบส่วนตัว
    [mobile] ส่วนขยายนี้ไม่รับข้อมูลจากการเลือกชมเว็บแบบส่วนตัว
}

browser.copy.privatestate = { $surface ->
   *[desktop] หน้าต่างส่วนตัว
    [mobile] การเลือกชมเว็บแบบส่วนตัว
}

browser.copy.restricted = { $browser ->
    [firefox] Firefox ไม่อนุญาตให้ส่วนขยายทำงานบนหน้านี้
    [edge] Edge ไม่อนุญาตให้ส่วนขยายทำงานบนหน้านี้
    [chrome] Chrome ไม่อนุญาตให้ส่วนขยายทำงานบนหน้านี้
    [safari] Safari ไม่อนุญาตให้ส่วนขยายทำงานบนหน้านี้
   *[other] เบราว์เซอร์ของคุณไม่อนุญาตให้ส่วนขยายทำงานบนหน้านี้
}

browser.copy.returnnote = หน้านี้จะตรวจสอบอีกครั้งเมื่อคุณกลับมา

browser.copy.sharegoesin = { $arg1 } จากนี้สิ่งที่คุณแชร์ที่นั่นจะไปยัง journal ของคุณ

browser.copy.sharegoesinnow = { $arg1 } จากนี้สิ่งที่คุณแชร์ที่นั่นจะไปยัง journal ของคุณ

browser.copy.sharingallcount = { $count ->
   *[other] เว้นไว้ { $count } เว็บไซต์
}

browser.copy.sharingevery = ทุกเว็บไซต์

browser.copy.sheettitle = { $scope ->
   *[exact] เพิ่ม { $host } ไหม?
    [whole] เพิ่มเว็บไซต์และหน้าทั้งหมดภายใต้ { $host } ไหม?
}

browser.copy.sownsettingsdont = การตั้งค่าของ { $value1 } ไม่แสดงเว็บไซต์ที่คุณเว้นไว้ เว็บไซต์เหล่านั้นอยู่ในรายการของ solstone

browser.copy.step1cantreach = { $place ->
   *[computer] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บนเครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล ถ้ายังไม่มีแอป solstone บนเครื่องนี้ ให้ดาวน์โหลดที่ { $site } หน้านี้จะไปต่อเองเมื่อแอป solstone ตอบกลับ
    [iphone] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน iphone เครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล ถ้ายังไม่มีแอป solstone บน iphone เครื่องนี้ ให้ดาวน์โหลดที่ { $site } หน้านี้จะไปต่อเองเมื่อแอป solstone ตอบกลับ
    [ipad] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน ipad เครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล ถ้ายังไม่มีแอป solstone บน ipad เครื่องนี้ ให้ดาวน์โหลดที่ { $site } หน้านี้จะไปต่อเองเมื่อแอป solstone ตอบกลับ
}

browser.copy.step1intakeoff = เปิดในหัวข้อ "แหล่งข้อมูล" ในการตั้งค่าของแอป solstone หน้านี้จะไปต่อเอง

browser.copy.step1notpaired = { $place ->
   *[computer] จับคู่แอป solstone บนเครื่องนี้กับ journal ของคุณ หน้านี้จะไปต่อเองเมื่อจับคู่แล้ว
    [iphone] จับคู่แอป solstone บน iphone เครื่องนี้กับ journal ของคุณ แล้วยืนยันเครื่องหมายของ journal ของคุณ หน้านี้จะไปต่อเองเมื่อยืนยันแล้ว
    [ipad] จับคู่แอป solstone บน ipad เครื่องนี้กับ journal ของคุณ แล้วยืนยันเครื่องหมายของ journal ของคุณ หน้านี้จะไปต่อเองเมื่อยืนยันแล้ว
}

browser.copy.step1openapp = { $place ->
   *[computer] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บนเครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล เปิดแอป solstone เพื่อดำเนินการต่อ หน้านี้จะไปต่อเองเมื่อแอปตอบกลับ
    [iphone] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน iphone เครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล ตอนนี้แอป solstone ไม่ตอบกลับ ส่วนขยายจะลองอีกครั้งเอง แล้วหน้านี้จะไปต่อเองเมื่อแอปตอบกลับ
    [ipad] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน ipad เครื่องนี้ หากไม่มีแอปจะไม่มีการรับข้อมูล ตอนนี้แอป solstone ไม่ตอบกลับ ส่วนขยายจะลองอีกครั้งเอง แล้วหน้านี้จะไปต่อเองเมื่อแอปตอบกลับ
}

browser.copy.step2pending = คุณจะยอมรับข้อตกลงนี้เมื่อทำขั้นตอนด้านบนเสร็จ

browser.copy.stepextensionsleft = ใน "ส่วนขยาย" ทางซ้าย เลือก solstone

browser.copy.stepforother = ตั้ง "สำหรับเว็บไซต์อื่น" เป็น "อนุญาต"

browser.copy.stepotherwebsites = ตั้ง "สำหรับเว็บไซต์อื่น" เป็น "อนุญาต"

browser.copy.stepsafariwebsites = ใน Safari เลือก Safari › "การตั้งค่า" แล้วเลือก "เว็บไซต์"

browser.copy.stepsettingsapps = ใน "การตั้งค่า" เปิด "แอป" › Safari › "ส่วนขยาย" › solstone

browser.copy.stillallowseverywebsite = { $value1 } ยังอนุญาตทุกเว็บไซต์

browser.copy.stillisntallowingevery = { $value1 } ยังไม่อนุญาตทุกเว็บไซต์

browser.copy.thesolstoneextensionleavesit = ส่วนขยาย solstone เว้นไว้ แอป solstone ไม่ตรวจสอบหน้าต่าง { $value1 } บนหน้าจอของคุณ

browser.copy.truncation = บางส่วนที่คุณแชร์จากเว็บไซต์นี้ยาวเกินกว่าจะเก็บได้

browser.copy.tryagain = ลองอีกครั้ง

browser.copy.unknownnote = { $surface ->
   *[safari-desktop] หากตั้งเป็น "ปฏิเสธ" ในการตั้งค่าเว็บไซต์ของ Safari จะไม่มีการรับข้อมูล
    [safari-mobile] หากตั้งเป็น "ปฏิเสธ" ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone จะไม่มีการรับข้อมูล
}

browser.copy.unknownstate = ส่วนขยายนี้เข้าถึงหน้านี้ไม่ได้

browser.copy.warm1 = ยินดีต้อนรับสู่ solstone

browser.copy.warm2 = แอป solstone รับสิ่งที่คุณแชร์กับแอป และทุกอย่างจะเข้า journal ของคุณ

browser.copy.warm3 = journal ของคุณเป็นส่วนตัวเสมอและเป็นของคุณคนเดียว

browser.extension.addingsitecoversevery = การเพิ่มเว็บไซต์ครอบคลุมทุกเว็บไซต์และหน้าภายใต้ที่อยู่นั้น

browser.extension.clearedextensionsstorage = คุณล้างพื้นที่จัดเก็บของส่วนขยายนี้ ส่วนขยายจึงพักอยู่ และเว็บไซต์ที่เคยเว้นไว้จะไม่ถูกเว้นอีก เมื่อทำต่อ ทุกเว็บไซต์ที่ Safari อนุญาตจะไปยัง journal ของคุณ

browser.extension.clearedextensionsstorage2 = คุณล้างพื้นที่จัดเก็บของส่วนขยายนี้ ส่วนขยายจึงพักอยู่ เมื่อทำต่อ ทุกเว็บไซต์ที่ Safari อนุญาตจะไปยัง journal ของคุณ ยกเว้นที่คุณเว้นไว้ในแอป solstone

browser.extension.enterwebsiteaddresslike = ป้อนที่อยู่เว็บไซต์ เช่น bank.com

browser.extension.everysiteoffexcept = ปิดทุกเว็บไซต์ ยกเว้นเว็บไซต์ที่คุณเพิ่มทีละรายการ

browser.extension.everysiteoffincluding = ปิดทุกเว็บไซต์ รวมถึงที่คุณเพิ่มทีละรายการ หากต้องการแชร์อีกครั้ง ให้เพิ่มเว็บไซต์นั้น

browser.extension.everywebsiteincludingones = ทุกเว็บไซต์ รวมถึงเว็บไซต์ที่คุณจะเข้าชมภายหลัง เมื่อเบราว์เซอร์อนุญาต คุณเลือกเว้นเว็บไซต์ได้

browser.extension.extensiontakesnothingfrom = ส่วนขยายนี้ไม่รับข้อมูลจากหน้าต่างส่วนตัว

browser.extension.extensiontakesonlysites = ส่วนขยายนี้รับข้อมูลเฉพาะเว็บไซต์ที่คุณเพิ่ม และทั้งหมดจะไปยัง journal ของคุณ

browser.extension.onlysitesallowopen = เฉพาะเว็บไซต์ที่คุณอนุญาต เปิดเว็บไซต์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"

browser.extension.onlysitessafarialready = เปิดเฉพาะเว็บไซต์ที่ Safari อนุญาตอยู่แล้ว หากต้องการแชร์ทุกเว็บไซต์:

browser.extension.safaristillisnt = Safari ยังไม่อนุญาตทุกเว็บไซต์ ตั้ง "เว็บไซต์ทั้งหมด" (หรือ "เว็บไซต์อื่น") เป็น "อนุญาต"

browser.extension.safaristillisnt2 = Safari ยังไม่อนุญาตทุกเว็บไซต์ ตั้ง "สำหรับเว็บไซต์อื่น" เป็น "อนุญาต"

browser.extension.setallwebsitesother = ตั้ง "เว็บไซต์ทั้งหมด" (หรือ "เว็บไซต์อื่น") เป็น "อนุญาต"

browser.extension.shareall = แชร์ทั้งหมด

browser.extension.sharethemtoo = แชร์รายการเหล่านี้ด้วย

browser.extension.sharingeverysiteincludes = การแชร์ทุกเว็บไซต์รวมถึงข้อความบนเว็บไซต์อีเมลและแชต รวมทั้งคำที่คุณพิมพ์แต่ยังไม่ได้ส่ง ทั้งหมดจะไปยัง journal ของคุณ

browser.extension.sitesetdenythere = เว็บไซต์ที่ตั้งเป็น "ปฏิเสธ" ที่นั่นจะยังปิดอยู่

browser.extension.solstoneextensionleavesout = ส่วนขยาย solstone เว้นไว้ แอป solstone จะเว้นเว็บไซต์ไม่ได้จนกว่าจะได้รับสิทธิ์ "การช่วยการเข้าถึง"

browser.extension.stopsharingeverysite = หยุดแชร์ทุกเว็บไซต์

browser.extension.stopsharingeverysite2 = หากต้องการหยุดแชร์ทุกเว็บไซต์ ให้ตั้ง "เว็บไซต์ทั้งหมด" (หรือ "เว็บไซต์อื่น") เป็น "ถาม" ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone

browser.extension.stopsharingeverysite3 = หากต้องการหยุดแชร์ทุกเว็บไซต์ ให้ตั้ง "สำหรับเว็บไซต์อื่น" เป็น "ถาม" ในการตั้งค่าเว็บไซต์ของ Safari

browser.failure.raw = เกิดข้อผิดพลาด: { $raw }

browser.labels.onnow = เปิดอยู่ตอนนี้

browser.labels.opensettings = เปิดการตั้งค่า

browser.labels.updatenow = อัปเดตตอนนี้

browser.manifest.description = ส่วนขยาย solstone รับข้อความ ที่อยู่ และโครงร่างคร่าว ๆ ของหน้าจากเว็บไซต์ที่คุณอนุญาต ทั้งหมดจะไปยัง journal ของคุณ

browser.manifest.safaridescription = รับข้อความ ที่อยู่ และโครงร่างคร่าว ๆ ของหน้าจากเว็บไซต์ที่คุณอนุญาต ทั้งหมดจะไปยัง journal ของคุณ

browser.options.addasite = เพิ่มเว็บไซต์

browser.options.addsitesoneat = เพิ่มเว็บไซต์ทีละแห่ง

browser.options.agreeaddsitesone = ยอมรับและเพิ่มเว็บไซต์ทีละรายการ

browser.options.agreegoon = ยอมรับและไปต่อ

browser.options.agreeshareeverysite = ยอมรับและแชร์ทุกเว็บไซต์

browser.options.choosefirst = เลือกเว็บไซต์แรก

browser.options.documenttitle = การตั้งค่า solstone

browser.options.keepmysites = เก็บรายการเว็บไซต์ของฉันไว้

browser.options.leaveout = เว้นไว้

browser.options.leaveoutasite = เว้นเว็บไซต์

browser.options.leaveoutplaceholder = bank.com

browser.options.lookingforapp = { $place ->
   *[computer] กำลังค้นหาแอป solstone บนเครื่องนี้…
    [iphone] กำลังค้นหาแอป solstone บน iphone เครื่องนี้…
    [ipad] กำลังค้นหาแอป solstone บน ipad เครื่องนี้…
}

browser.options.mobileplaceholder = eff.org

browser.options.pause = พัก

browser.options.pauseheading = พักพร้อมแอป solstone

browser.options.pausehelp = เปิด: เมื่อพักแอป solstone บนเครื่องนี้ ส่วนขยายจะพักด้วย ปิด: เมื่อพักแอป solstone ส่วนขยายยังรับข้อมูลจากเว็บไซต์ที่คุณแชร์ ทั้งหมดจะไปยัง journal ของคุณ

browser.options.pauselabel = พักส่วนขยายนี้เมื่อแอป solstone พัก

browser.options.placeholder = mail.google.com

browser.options.readagain = อ่านอีกครั้ง

browser.options.remove = นำออก

browser.options.shareeverysite = แชร์ทุกเว็บไซต์

browser.options.siterowaria = { $action ->
   *[remove] นำ { $host } ออก
    [include] รวม { $host } อีกครั้ง
}

browser.options.stopleavingout = ยกเลิกการเว้นไว้

browser.options.takesin = ข้อมูลที่ส่วนขยาย solstone รับ

browser.options.version = v{ $version }

browser.options.whatyoushare = สิ่งที่คุณแชร์

browser.options.whichsitesdowant = คุณต้องการให้เว็บไซต์ใดอยู่ใน journal ของคุณ?

browser.options.yoursites = เว็บไซต์ของคุณ

browser.page.markerstate = { $phase ->
   *[on] เปิดอยู่
    [paused] พักอยู่
}

browser.popup.about = เกี่ยวกับ

browser.popup.added = เพิ่มแล้ว

browser.popup.addedidle = เพิ่มแล้ว เปิดหรือโหลดแท็บใหม่

browser.popup.attentionheading = เว็บไซต์ที่ต้องตรวจสอบ

browser.popup.cantadd = เพิ่มหน้านี้ไม่ได้

browser.popup.copybutton = { $phase ->
   *[copy] คัดลอก
    [copied] คัดลอกแล้ว
}

browser.popup.copyfailed = คัดลอกไม่ได้ เลือกข้อความแล้วคัดลอก

browser.popup.included = รวมอยู่แล้ว

browser.popup.leaveoutthis = เว้นเว็บไซต์นี้

browser.popup.leftout = เว้นไว้แล้ว

browser.popup.manage = จัดการ ›

browser.popup.notadded = ยังไม่ได้เพิ่ม

browser.popup.nottakenin = ตอนนี้ไม่ได้รับข้อมูล

browser.popup.pauseall = { $phase ->
   *[running] พักทั้งหมด
    [paused] ทำต่อ
}

browser.popup.reloadtab = โหลดแท็บนี้ใหม่เพื่อเริ่ม

browser.popup.removehost = นำ { $arg1 } ออก

browser.popup.removethis = นำเว็บไซต์นี้ออก

browser.popup.settings = การตั้งค่า ›

browser.popup.sharing = กำลังแชร์

browser.popup.sitecountallon = { $count ->
   *[other] { $count } เว็บไซต์ เปิดทั้งหมด
}

browser.popup.sitecountallpaused = { $count ->
   *[other] { $count } เว็บไซต์ พักทั้งหมด
}

browser.popup.sitecountmixed = { $count ->
   *[other] { $count } เว็บไซต์ เปิดอยู่ { $on } เว็บไซต์
}

browser.popup.sitecountonly = { $count ->
   *[other] { $count } เว็บไซต์
}

browser.popup.stopleavinghostout = ยกเลิกการเว้น { $value1 }

browser.popup.stopleavingsiteout = ยกเลิกการเว้นเว็บไซต์นี้

browser.popup.thispage = หน้านี้

browser.popup.whattakes = ข้อมูลที่รับ

browser.status.apppausedheadline = { $surface ->
   *[desktop] แอป solstone พักอยู่
    [mobile] Safari พักอยู่ในแอป solstone
}

browser.status.apppausednote = { $place ->
   *[computer] แอป solstone บนเครื่องนี้พักอยู่
    [iphone] แอป solstone บน iphone เครื่องนี้พักอยู่
    [ipad] แอป solstone บน ipad เครื่องนี้พักอยู่
}

browser.status.apppausedreason = { $surface ->
   *[desktop] การพักไม่ระงับการส่งข้อมูลที่รับมาแล้ว ทำต่อจากแอป solstone
    [mobile] การพักไม่ระงับการส่งข้อมูลที่รับมาแล้ว เปิดให้ Safari ทำต่อในแอป solstone
}

browser.status.cantreach = เชื่อมต่อกับแอป solstone ไม่ได้

browser.status.cantreachanswering = { $place ->
   *[computer] แอป solstone บนเครื่องนี้ไม่ตอบกลับ เปิดแอปเพื่อดำเนินการต่อ
    [iphone] ตอนนี้แอป solstone บน iphone เครื่องนี้ไม่ตอบกลับ ส่วนขยายนี้จะลองอีกครั้งเอง
    [ipad] ตอนนี้แอป solstone บน ipad เครื่องนี้ไม่ตอบกลับ ส่วนขยายนี้จะลองอีกครั้งเอง
}

browser.status.cantreachgetapp = { $place ->
   *[computer] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บนเครื่องนี้ ถ้ายังไม่มีแอป solstone บนเครื่องนี้ ให้ดาวน์โหลดที่ { $site }
    [iphone] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน iphone เครื่องนี้ ถ้ายังไม่มีแอป solstone บน iphone เครื่องนี้ ให้ดาวน์โหลดที่ { $site }
    [ipad] ส่วนขยาย solstone ทำงานร่วมกับแอป solstone บน ipad เครื่องนี้ ถ้ายังไม่มีแอป solstone บน ipad เครื่องนี้ ให้ดาวน์โหลดที่ { $site }
}

browser.status.cantreachreopen = { $place ->
   *[computer] เปิดแอป solstone บนเครื่องนี้ ถ้าเปิดอยู่แล้ว ให้ดู "แหล่งข้อมูล" ในการตั้งค่าของแอป
    [iphone] ตอนนี้แอป solstone บน iphone เครื่องนี้ไม่ตอบกลับ ส่วนขยายนี้จะลองอีกครั้งเอง
    [ipad] ตอนนี้แอป solstone บน ipad เครื่องนี้ไม่ตอบกลับ ส่วนขยายนี้จะลองอีกครั้งเอง
}

browser.status.changingsites = กำลังเปลี่ยนเว็บไซต์ของคุณ

browser.status.connecting = กำลังเชื่อมต่อกับแอป solstone

browser.status.finishsetup = ตั้งค่าให้เสร็จ

browser.status.foundsolstoneapp = พบแอป solstone แล้ว

browser.status.foundsolstoneapps = พบแอป solstone แล้ว ตอนนี้แอปพักอยู่

browser.status.getapp = ดาวน์โหลดแอป solstone

browser.status.icontitle = { $headline }

browser.status.idlereason = { $mode ->
   *[selected] ตอนนี้ไม่ได้เปิดเว็บไซต์ของคุณอยู่เลย
    [all] ตอนนี้ไม่ได้เปิดเว็บไซต์ที่คุณแชร์อยู่เลย
}

browser.status.intakeheld = { $place ->
   *[computer] ตอนนี้แอป solstone บนเครื่องนี้ไม่รับหน้าใหม่
    [iphone] ตอนนี้แอป solstone บน iphone เครื่องนี้ไม่รับหน้าใหม่
    [ipad] ตอนนี้แอป solstone บน ipad เครื่องนี้ไม่รับหน้าใหม่
}

browser.status.keptfornow = { $place ->
   *[computer] ตอนนี้เก็บไว้บนเครื่องนี้
    [iphone] ตอนนี้เก็บไว้บน iphone เครื่องนี้
    [ipad] ตอนนี้เก็บไว้บน ipad เครื่องนี้
}

browser.status.keptfornowreason = { $place ->
   *[computer] สิ่งที่คุณแชร์จากเบราว์เซอร์นี้ยังเก็บอยู่บนเครื่องนี้ ดูรายละเอียดในแอป solstone
    [iphone] สิ่งที่คุณแชร์จากเบราว์เซอร์นี้ยังเก็บอยู่บน iphone เครื่องนี้ ดูรายละเอียดในแอป solstone
    [ipad] สิ่งที่คุณแชร์จากเบราว์เซอร์นี้ยังเก็บอยู่บน ipad เครื่องนี้ ดูรายละเอียดในแอป solstone
}

browser.status.keptwaiting = { $place ->
   *[computer] เก็บบนเครื่องนี้แล้ว รอส่งไปยัง journal ของคุณ
    [iphone] เก็บบน iphone เครื่องนี้แล้ว รอส่งไปยัง journal ของคุณ
    [ipad] เก็บบน ipad เครื่องนี้แล้ว รอส่งไปยัง journal ของคุณ
}

browser.status.lastpages = หน้าล่าสุดส่งถึง journal ของคุณแล้ว

browser.status.lostbrowsers = เก็บบางส่วนที่คุณแชร์จากเบราว์เซอร์ไม่ได้ จึงจะไม่มีข้อมูลส่วนนั้นใน journal ของคุณ ดูรายละเอียดในแอป solstone

browser.status.lostthis = เก็บบางส่วนที่คุณแชร์จากเบราว์เซอร์นี้ไม่ได้ จึงจะไม่มีข้อมูลส่วนนั้นใน journal ของคุณ

browser.status.noroom = ตอนนี้ไม่มีพื้นที่เพิ่ม

browser.status.nosites = ยังไม่มีเว็บไซต์

browser.status.nothingfrombrowser = ไม่รับข้อมูลใหม่จากเบราว์เซอร์นี้

browser.status.nothingnew = ไม่รับข้อมูลใหม่

browser.status.nothingrightnow = ตอนนี้ไม่รับข้อมูลใหม่

browser.status.nothingwaiting = ไม่มีข้อมูลรอส่งไปยัง journal ของคุณ

browser.status.notpaired = { $place ->
   *[computer] จับคู่แอป solstone บนเครื่องนี้กับ journal ของคุณ แล้วกลับมาที่นี่
    [iphone] จับคู่แอป solstone บน iphone เครื่องนี้กับ journal ของคุณ ยืนยันเครื่องหมายของ journal ของคุณ แล้วกลับมาที่นี่
    [ipad] จับคู่แอป solstone บน ipad เครื่องนี้กับ journal ของคุณ ยืนยันเครื่องหมายของ journal ของคุณ แล้วกลับมาที่นี่
}

browser.status.notpairedheadline = แอป solstone ยังไม่ได้จับคู่

browser.status.notreaching = ข้อมูลส่งไม่ถึง journal ของคุณ

browser.status.nowordyet = ยังไม่ทราบว่าข้อมูลส่งถึง journal ของคุณหรือไม่

browser.status.openandadd = เปิดเว็บไซต์ที่ต้องการแชร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"

browser.status.pagesoff = หน้าจากเบราว์เซอร์ปิดอยู่ในแอป solstone

browser.status.pausedhere = พักอยู่ในเบราว์เซอร์นี้

browser.status.pausedoesnthold = การพักไม่ระงับการส่งข้อมูลที่รับมาแล้ว

browser.status.pressure = ข้อมูลที่คุณแชร์จากเบราว์เซอร์นี้กำลังรอให้แอป solstone รับ จะรับหน้าใหม่อีกครั้งเมื่อมีพื้นที่ว่าง

browser.status.reaching = ข้อมูลส่งถึง journal ของคุณ

browser.status.readthenchoose = อ่านข้อมูลที่ส่วนขยาย solstone รับ แล้วเลือกเว็บไซต์แรก

browser.status.sitesneedattention = { $count ->
   *[other] ต้องตรวจสอบ { $count } เว็บไซต์
}

browser.status.somecouldnt = เก็บบางหน้าไม่ได้

browser.status.stopleavinghostout = ยกเลิกการเว้น { $value1 }

browser.status.storefull = { $place ->
   *[computer] พื้นที่บนเครื่องนี้สำหรับข้อมูลที่คุณแชร์จากเบราว์เซอร์เต็มแล้ว จะรับหน้าใหม่อีกครั้งเมื่อมีพื้นที่ว่าง ดูรายละเอียดในแอป solstone
    [iphone] พื้นที่เก็บหน้า Safari บน iphone เครื่องนี้เต็มแล้ว เปิดแอป solstone เพื่อให้มีพื้นที่ว่าง
    [ipad] พื้นที่เก็บหน้า Safari บน ipad เครื่องนี้เต็มแล้ว เปิดแอป solstone เพื่อให้มีพื้นที่ว่าง
}

browser.status.turnpageson = เปิดหน้าจากเบราว์เซอร์อีกครั้งใน "แหล่งข้อมูล" ในการตั้งค่าของแอป solstone

browser.status.unavailable = ไม่มีข้อมูลสถานะ

browser.status.unavailablereason = ตอนนี้ส่วนขยาย solstone แสดงสถานะไม่ได้

browser.status.untilanswers = ไม่รับข้อมูลจนกว่าแอปจะตอบกลับ

browser.status.untilpaired = ไม่รับข้อมูลจนกว่าจะจับคู่

browser.status.untilroom = ไม่รับข้อมูลใหม่จนกว่าจะมีพื้นที่ว่าง

browser.status.untilsaved = ไม่รับข้อมูลใหม่จนกว่าจะบันทึก

browser.status.untilupdated = ไม่รับข้อมูลใหม่จนกว่าจะอัปเดต

browser.status.untilyouadd = ไม่รับข้อมูลจนกว่าคุณจะเพิ่มเว็บไซต์

browser.status.untilyoudo = ไม่รับข้อมูลจนกว่าคุณจะทำขั้นตอนนั้น

browser.status.updateapp = { $place ->
   *[computer] ส่วนขยายนี้ต้องใช้แอป solstone เวอร์ชันใหม่กว่าบนเครื่องนี้ ดูหัวข้อ "การอัปเดต" ในการตั้งค่าของแอป solstone
    [iphone] อัปเดตแอป solstone บน iphone เครื่องนี้
    [ipad] อัปเดตแอป solstone บน ipad เครื่องนี้
}

browser.status.updateappheadline = อัปเดตแอป solstone

browser.status.updatechecking = { $place ->
   *[computer] แอป solstone บนเครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } กำลังตรวจสอบ
    [iphone] แอป solstone บน iphone เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } กำลังตรวจสอบ
    [ipad] แอป solstone บน ipad เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } กำลังตรวจสอบ
}

browser.status.updateextension = อัปเดตส่วนขยาย solstone

browser.status.updatefirefoxmanual = { $place ->
   *[computer] แอป solstone บนเครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ใน Firefox เปิด "ส่วนขยายและชุดตกแต่ง" แล้วเลือก "ตรวจสอบการอัปเดต" จากเมนูรูปเฟือง
    [iphone] แอป solstone บน iphone เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ใน Firefox เปิด "ส่วนขยายและชุดตกแต่ง" แล้วเลือก "ตรวจสอบการอัปเดต" จากเมนูรูปเฟือง
    [ipad] แอป solstone บน ipad เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ใน Firefox เปิด "ส่วนขยายและชุดตกแต่ง" แล้วเลือก "ตรวจสอบการอัปเดต" จากเมนูรูปเฟือง
}

browser.status.updatepending = { $place ->
   *[computer] แอป solstone บนเครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } ยังไม่พบเวอร์ชันใหม่และจะตรวจสอบอีกครั้งเอง
    [iphone] แอป solstone บน iphone เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } ยังไม่พบเวอร์ชันใหม่และจะตรวจสอบอีกครั้งเอง
    [ipad] แอป solstone บน ipad เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า { $browser } ยังไม่พบเวอร์ชันใหม่และจะตรวจสอบอีกครั้งเอง
}

browser.status.updateready = การอัปเดตพร้อมแล้ว

browser.status.updatesafarimanual = { $place ->
   *[computer] แอป solstone บนเครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ส่วนขยาย Safari มาพร้อมแอป solstone ให้อัปเดตแอป solstone
    [iphone] แอป solstone บน iphone เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ส่วนขยาย Safari มาพร้อมแอป solstone ให้อัปเดตแอป solstone
    [ipad] แอป solstone บน ipad เครื่องนี้ต้องใช้ส่วนขยายเวอร์ชันใหม่กว่า ส่วนขยาย Safari มาพร้อมแอป solstone ให้อัปเดตแอป solstone
}

browser.status.waitedweek = { $place ->
    *[computer] บางหน้าจากเบราว์เซอร์ของคุณรอเข้า journal มานานกว่า 1 สัปดาห์ หน้าเหล่านี้ยังเก็บอยู่บนคอมพิวเตอร์เครื่องนี้ ดูรายละเอียดได้ในแอป solstone
    [iphone] บางหน้าจาก Safari รอเข้า journal ของคุณมานานกว่า 1 สัปดาห์ หน้าเหล่านี้ยังเก็บอยู่บน iphone เครื่องนี้ เปิดแอป solstone เพื่อตรวจสอบ
    [ipad] บางหน้าจาก Safari รอเข้า journal ของคุณมานานกว่า 1 สัปดาห์ หน้าเหล่านี้ยังเก็บอยู่บน ipad เครื่องนี้ เปิดแอป solstone เพื่อตรวจสอบ
}

browser.status.waitedweekheadline = บางหน้ารอมานานกว่า 1 สัปดาห์

browser.copy.declineddesktop = { $browser ->
    [firefox] ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Firefox อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"
    [edge] ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Edge อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"
    [chrome] ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Chrome อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"
    [safari] ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Safari อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"
   *[other] ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่เบราว์เซอร์ของคุณอนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้"
    }

browser.copy.declinedipad = ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Safari อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากปุ่มส่วนขยายในแถบที่อยู่ของ Safari แล้วเลือก "เพิ่มเว็บไซต์นี้"

browser.copy.declinediphone = ไม่อนุญาตสิทธิ์ เปิดอยู่เฉพาะเว็บไซต์ที่ Safari อนุญาตไว้แล้ว หากต้องการเพิ่มเว็บไซต์ ให้เปิดเว็บไซต์นั้น เปิด solstone จากเมนูหน้าเว็บของ Safari แล้วเลือก "เพิ่มเว็บไซต์นี้"

browser.copy.everysiteexcluded = { $count ->
   *[other] ทุกเว็บไซต์ · เว้นไว้ { $count } เว็บไซต์
    }

browser.copy.step3desktop = { $browser ->
    [firefox] เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้" Firefox จะขอให้คุณอนุญาต
    [edge] เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้" Edge จะขอให้คุณอนุญาต
    [chrome] เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้" Chrome จะขอให้คุณอนุญาต
    [safari] เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้" Safari จะขอให้คุณอนุญาต
   *[other] เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากแถบเครื่องมือหรือเมนูส่วนขยายของเบราว์เซอร์ แล้วเลือก "เพิ่มเว็บไซต์นี้" เบราว์เซอร์ของคุณจะขอให้คุณอนุญาต
    }

browser.copy.step3ipad = เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากปุ่มส่วนขยายในแถบที่อยู่ของ Safari แล้วเลือก "เพิ่มเว็บไซต์นี้" Safari จะขอให้คุณอนุญาต

browser.copy.step3iphone = เปิดเว็บไซต์ที่คุณต้องการแชร์ เปิด solstone จากเมนูหน้าเว็บของ Safari แล้วเลือก "เพิ่มเว็บไซต์นี้" Safari จะขอให้คุณอนุญาต

browser.status.fencednotgranted = { $surface ->
   *[default] ยังไม่มีเว็บไซต์ในรายการของคุณที่มีสิทธิ์ของตัวเองในเบราว์เซอร์นี้ อนุญาตได้ในการตั้งค่าเบราว์เซอร์ หรือเปิดเว็บไซต์ใหม่ที่ต้องการแชร์แล้วเลือก "เพิ่มเว็บไซต์นี้"
    [safari-mobile] ยังไม่มีเว็บไซต์ในรายการของคุณที่มีสิทธิ์ของตัวเองในเบราว์เซอร์นี้ อนุญาตได้ใน "การตั้งค่า" › "แอป" › Safari › "ส่วนขยาย" › solstone หรือเปิดเว็บไซต์ใหม่ที่ต้องการแชร์แล้วเลือก "เพิ่มเว็บไซต์นี้"
}

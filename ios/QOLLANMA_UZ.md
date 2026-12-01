# iOS (iPhone / iPad) Ekranni Kompyuterga Uzatish Qo'llanmasi

Ushbu modul orqali xuddi **LetsView** yoki **AirServer** kabi hech qanday qo'shimcha ilovasiz (iPhone-ga hech narsa o'rnatmasdan), iPhone ekranini kompyuterga to'liq ovoz va 60 FPS sifatda uzatishingiz (Screen Mirroring) mumkin.

---

## 1-USUL: Wi-Fi orqali ulash (Asosiy va eng qulay usul)

> [!IMPORTANT]
> Kompyuteringiz va iPhone qurilmangiz **bitta Wi-Fi tarmog'iga** ulangan bo'lishi shart!

1. Kompyuterda `scrcpy` papkasidagi **`ios-mirror.bat`** (yoki `ios` ichidagi **`start-ios-mirror.bat`**) faylini ishga tushiring.
2. Ekranda AirPlay qabul qiluvchi oyna ochiladi.
3. **iPhone qurilmangizda:**
   - Ekranning yuqori o'ng burchagidan pastga surib **Boshqaruv markazini (Control Center)** oching.
   - **Ekran oynasi (Screen Mirroring)** tugmasini bosing (ikkita to'rtburchak belgisi).
   - Chiqqan qurilmalar ro'yxatidan **`Scrcpy-iOS (AirPlay)`** ni tanlang.
4. iPhone ekraningiz ovozi bilan birga bir lahzada kompyuterda paydo bo'ladi!

---

## 2-USUL: USB kabel orqali ulash (Kechikishsiz / Ultra-low latency)

Agar Wi-Fi signali sekin bo'lsa yoki routeringiz uzoqda bo'lsa, USB kabel orqali to'g'ridan-to'g'ri bog'lanishingiz mumkin:

1. iPhone-ni kompyuterga USB kabel orqali ulang.
2. iPhone ekranida **"Ushbu kompyuterga ishonilsinmi?" (Trust This Computer)** deb so'rasa, **"Ishonish" (Trust)** ni bosing va kodingizni kiriting.
3. iPhone-da:
   - **Sozlamalar (Settings)** -> **Shaxsiy modem (Personal Hotspot / Режим модема)** bo'limiga kiring va uni yoqing.
   - So'rov chiqqanda **"Faqat USB orqali" (USB Only)** ni tanlang.
4. Kompyuterda **`ios-mirror.bat`** ni oching.
5. iPhone Boshqaruv markazidan **Ekran oynasi (Screen Mirroring)** -> **`Scrcpy-iOS (AirPlay)`** ni tanlang.
6. Endi tasvir Wi-Fi tarmog'iga qaramasdan to'g'ridan-to'g'ri USB kabel orqali maksimal tezlikda uzatiladi!

---

## Asosiy Qulayliklar va Xususiyatlar

- **Ovoz (Audio):** iPhone-da musiqa, video yoki o'yin o'ynaganda ovoz to'g'ridan-to'g'ri kompyuter karnaylariga uzatiladi.
- **To'liq ekran (Fullscreen):** Oynani kattalashtirish yoki F11 tugmasi orqali to'liq ekranga o'tkazish mumkin.
- **Avtomatik burilish (Auto-rotate):** iPhone-ni vertikal yoki gorizontal holatga burganingizda, kompyuterdagi tasvir ham avtomatik moslashadi.
- **MP4 formatda yozib olish (Recording):** Ekranni yuqori sifatda yozib olish uchun oynadagi **REC** tugmasini yoki klaviaturadagi `R` harfini bosing.
- **Hardware Acceleration (GPU):** Tasvirni tezkor qayta ishlash uchun DirectX 11 GPU quvvatidan foydalanadi (kompyuter protsessoriga og'irlik tushirmaydi).

---

## Muammolarni hal qilish (FAQ)

- **iPhone kompyuterni ro'yxatda ko'rmayapti?**
  1. iPhone va kompyuter aynan bir xil Wi-Fi tarmog'iga ulanganini tekshiring (masalan, biri 5GHz, ikkinchisi mehmonlar tarmog'ida bo'lib qolmasin).
  2. Kompyuteringizda Wi-Fi tarmoq turi **"Private network"** (Xususiy tarmoq) qilib belgilanganiga ishonch hosil qiling.
  3. Windows Firewall (Xavfsizlik devori) orqali `airplay-windows.exe` uchun ruxsat berilgan bo'lishi kerak.
- **Oynani fonda qora oynasiz ishga tushirish:**
  - `ios-mirror-noconsole.vbs` faylini ochsangiz, ortiqcha qora konsol oynasisiz darhol dasturning o'zi ishga tushadi.

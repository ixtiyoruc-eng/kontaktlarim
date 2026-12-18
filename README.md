# Kontaktlarim

Shaxsiy kontaktlar daftari: email va parol bilan ro'yxatdan o'tiladi, har kim faqat o'z kontaktlarini ko'radi.
Har bir kontaktda rasmlar, telefon (qo'ng'iroq va SMS), Telegram, Instagram, boshqa profil havolalari, manzil, tug'ilgan kun va eslatma bor.

Backend: [Supabase](https://supabase.com) (bepul tarif). Sayt: GitHub Pages.

## Sozlash

1. supabase.com'da bepul akkaunt va yangi loyiha (project) oching.
2. **SQL Editor → New query** ga `setup.sql` faylining matnini qo'yib, **Run** bosing.
3. **Project Settings → API** dan `Project URL` va `anon public` kalitini oling va `config.js` ga yozing.
4. **Authentication → URL Configuration** da **Site URL** ga saytingiz manzilini yozing
   (masalan `https://<login>.github.io/kontaktlarim/`), shunda tasdiqlash va parol tiklash xatlari to'g'ri ochiladi.
5. Ixtiyoriy: **Authentication → Providers → Email** da "Confirm email"ni o'chirsangiz, ro'yxatdan o'tgan zahoti kirasiz.
6. GitHub'da **Settings → Pages → Branch: main, / (root) → Save**.

`vendor/supabase.js` — `@supabase/supabase-js` 2.120.0 (MIT litsenziyasi, `vendor/supabase-LICENSE`).

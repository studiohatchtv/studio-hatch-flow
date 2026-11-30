alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
insert into public.etkinlikler (baslik, tur, durum, tarih, alan)
select 'Immersive Deep Stretching – Derin Esneme Atölyesi', 'Wellness', 'Onaylandı', date '2026-12-12', 'Immersive oda'
where not exists (select 1 from public.etkinlikler where baslik ilike '%Deep Stretching%' and tarih = date '2026-12-12');
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '13:00', bitis_saat = time '14:30', kisi_sayisi = 25,
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Eğitmenler: Ezgican Üçlertoprağı & Veysel Eldek. Kapasite 25 kişi.$t$),
  site_yayinda = true, site_program = 'wellness', site_sure_dk = 90,
  site_baslik_en = 'Immersive Deep Stretching Workshop', site_tur_en = 'Wellness',
  site_ozet = 'Dijital sanat ve müzik eşliğinde derin esneme, nefes ve beden farkındalığına odaklanan 90 dakikalık bir atölye.',
  site_ozet_en = 'A 90-minute workshop on deep stretching, breath and body awareness, with digital art and music all around.',
  site_aciklama = $t$Bedenine alan aç, sınırlarını keşfet ve hareketin özgürlüğünü hisset.

Ezgican Üçlertoprağı ve Veysel Eldek eşliğinde; bedeninin sınırlarını keşfetmeye, esnekliğini geliştirmeye ve kendinle yeniden bağ kurmaya davetlisin.

Deep Stretching yalnızca kasları esnetmek değil; bedeni dinlemek, nefesle hareket etmek ve zihinsel olarak gevşemeyi öğrenmek. studio HATCH'in immersive deneyim alanında, dijital sanat ve müzik eşliğinde derin esneme, nefes ve beden farkındalığına odaklanıyoruz.

Her hareketin içinde biraz sabır, biraz keşif ve kendine ayırdığın değerli bir zaman var. Çünkü esneklik yalnızca bedende değil, hayata bakışımızda da başlar.$t$,
  site_aciklama_en = $t$Make space in your body, explore your limits and feel the freedom of movement.

With Ezgican Üçlertoprağı and Veysel Eldek, you're invited to explore your body's limits, improve your flexibility and reconnect with yourself.

Deep Stretching isn't only about stretching muscles: it's about listening to the body, moving with the breath and learning to relax the mind. Inside studio HATCH's immersive room, with digital art and music, we focus on deep stretching, breath and body awareness.

Every movement holds a little patience, a little discovery and time set aside just for you. Because flexibility starts not only in the body, but in how we look at life.$t$,
  site_bilgiler = $t$Ezgican Üçlertoprağı & Veysel Eldek eşliğinde; süre 90 dakika.
Kapasite 25 kişi; 16 yaş ve üzeri, farklı seviyelere uygun.
Başlangıçtan en az 15 dakika önce alanda olun.
Rahat spor kıyafeti önerilir; atölye mat üzerinde yapılır.
Matlar studio HATCH'ten; dileyen kendi matını getirebilir.
Fiziksel aktiviteyi etkileyebilecek bir sağlık durumunuz varsa eğitmenleri önceden bilgilendirin; kendi sınırlarınızı gözetin.
Her bilet bir kişiliktir.$t$,
  site_bilgiler_en = $t$With Ezgican Üçlertoprağı & Veysel Eldek; 90 minutes.
Limited to 25 people; ages 16+, suitable for different levels.
Please arrive at least 15 minutes early.
Comfortable sportswear recommended; the workshop takes place on mats.
Mats provided by studio HATCH; feel free to bring your own.
If you have a health condition that may affect physical activity, tell the instructors beforehand and respect your own limits.
One ticket per person.$t$,
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/immersive-deep-stretching-derin-esneme-atolyesi-studio-hatch-bursa-bilet-passo/14338322',
  site_fiyat = '1.500 ₺', site_fiyat_en = '₺1,500'
where baslik ilike '%Deep Stretching%' and tarih = date '2026-12-12';
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

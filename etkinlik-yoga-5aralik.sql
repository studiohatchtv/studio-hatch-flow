-- studio HATCH — Immersive Yoga · 5 Aralık 2026 Cumartesi 10:00 (bağımsız sürüm)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
-- 5 Aralık'ta zaten (gizli/taslak) bir Yoga kaydı varsa yayına al
update public.etkinlikler set durum='Onaylandı', site_yayinda=true
 where baslik = 'Immersive Yoga' and tarih = date '2026-12-05';
insert into public.etkinlikler (baslik, tur, durum, tarih, baslangic_saat, bitis_saat, alan, kisi_sayisi, notlar,
  site_yayinda, site_program, site_baslik_en, site_tur_en, site_ozet, site_ozet_en, site_aciklama, site_aciklama_en, site_bilgiler, site_bilgiler_en,
  site_bilet_url, site_fiyat, site_fiyat_en, site_sure_dk, site_video, site_galeri)
select 'Immersive Yoga', 'Wellness', 'Onaylandı', date '2026-12-05', time '10:00', time '11:00', 'Immersive oda', 20, $t$Passo'dan eklendi. Kapasite 20 kişi.$t$,
  true, 'wellness', 'Immersive Yoga', 'Wellness',
  'Yoga pratiğini müzik, ses ve mekânı çevreleyen dijital görsellerle buluşturan çok duyulu bir deneyim.',
  'A multi-sensory yoga practice with music, sound and digital visuals all around the room.',
  $t$Immersive Yoga, yoga pratiğini müzik, ses ve mekânı çevreleyen dijital görsellerle buluşturan çok duyulu bir deneyimdir.

Nefes çalışmalarıyla başlayan seans, her seviyeye uygun yoga akışlarıyla devam eder. Hareketin ritmine eşlik eden müzik ve değişen görsel atmosfer, alışılmışın dışında bir yoga deneyimi sunar.

Pratiğin sonunda bedenin dinlenmesine ve zihnin sakinleşmesine alan açan bir gevşeme bölümü yer alır.$t$,
  $t$Immersive Yoga brings your practice together with music, sound and digital visuals that surround the room.

The session opens with breathwork and continues with yoga flows suitable for all levels, with music and shifting visuals following the rhythm of the movement.

It closes with a relaxation section that lets the body rest and the mind settle.$t$,
  $t$Süre 60 dakika, her seviyeye uygun; yoga deneyimi gerekmez.
Seans başlangıcından en az 20 dakika önce alanda olun.
Kapasite 20 kişi; 16 yaş ve üzeri.
Mat, minder ve tüm ekipman bizden; rahat kıyafet önerilir.
Dijital görseller, değişken ışık ve ses efektleri kullanılır; ışığa duyarlılığı olanlar önceden değerlendirmeli.
Biletler başka bir seansa aktarılamaz.$t$,
  $t$60 minutes, all levels; no yoga experience needed.
Please arrive at least 20 minutes before the session.
Limited to 20 people; ages 16+.
Mats, cushions and all equipment provided; wear comfortable clothes.
Digital visuals, changing light and sound effects are used; please consider this if you are light-sensitive.
Tickets cannot be moved to another session.$t$,
  'https://www.passo.com.tr/tr/etkinlik/immersive-yoga-studio-hatch-wellness-bursa-bilet-passo/14318319',
  '1.500 ₺', '₺1,500', 60,
  'assets/video/immersive-yoga.mp4', array['https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445061623-1.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445063510-2.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445065676-3.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445067140-4.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445068238-5.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445069669-6.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445071283-7.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445072748-8.jpg','https://uolmzykwvizhmycgymfi.supabase.co/storage/v1/object/public/site-gorselleri/etkinlik/d5669b81-be23-4205-abcf-03f979bbbfd1/galeri/1795445074721-9.jpg']
where not exists (select 1 from public.etkinlikler where baslik = 'Immersive Yoga' and tarih = date '2026-12-05');
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;
select id, baslik, tarih, durum, site_yayinda from public.etkinlikler where baslik = 'Immersive Yoga' order by tarih;

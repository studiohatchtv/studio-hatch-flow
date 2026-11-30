-- studio HATCH — Immersive Yoga · 5 Aralık 2026 Cumartesi 10:00 (28 Kasım seansının kopyası; yeni tarih + Passo linki)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
insert into public.etkinlikler (baslik, tur, durum, tarih, baslangic_saat, bitis_saat, alan, kisi_sayisi, notlar,
  site_yayinda, site_one_cikan, site_program, site_baslik_en, site_tur_en, site_ozet, site_ozet_en, site_aciklama, site_aciklama_en,
  site_bilgiler, site_bilgiler_en, site_gorsel, site_bilet_url, site_fiyat, site_fiyat_en, site_seanslar, site_sure_dk, site_video, site_galeri, site_tukendi)
select e.baslik, e.tur, 'Onaylandı', date '2026-12-05', time '10:00', time '11:00', e.alan, 20, $t$Passo'dan eklendi. Kapasite 20 kişi.$t$,
  true, false, e.site_program, e.site_baslik_en, e.site_tur_en, e.site_ozet, e.site_ozet_en, e.site_aciklama, e.site_aciklama_en,
  e.site_bilgiler, e.site_bilgiler_en, e.site_gorsel,
  'https://www.passo.com.tr/tr/etkinlik/immersive-yoga-studio-hatch-wellness-bursa-bilet-passo/14318319',
  '1.500 ₺', '₺1,500', '{}', 60, e.site_video, e.site_galeri, false
from public.etkinlikler e
where e.id = 'd5669b81-be23-4205-abcf-03f979bbbfd1'
  and not exists (select 1 from public.etkinlikler where baslik = 'Immersive Yoga' and tarih = date '2026-12-05');
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;
-- Bitti.

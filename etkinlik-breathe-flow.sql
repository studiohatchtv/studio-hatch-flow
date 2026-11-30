alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
insert into public.etkinlikler (baslik, tur, durum, tarih, alan)
select 'Immersive Dans – Breathe & Flow', 'Atölye', 'Onaylandı', date '2026-12-12', 'Immersive oda'
where not exists (select 1 from public.etkinlikler where baslik ilike '%Breathe%Flow%' and tarih = date '2026-12-12');
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '10:00', bitis_saat = time '11:15',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Eğitmen: Elza Sharafutdinova. Kadınlara özel.$t$),
  site_yayinda = true, site_program = 'nocturne', site_sure_dk = 75,
  site_baslik_en = 'Immersive Dance – Breathe & Flow', site_tur_en = 'Workshop',
  site_ozet = 'Dansın, doğanın ve dijital sanatın buluştuğu, kadınlara özel bir hareket deneyimi. Dans deneyimi gerekmez.',
  site_ozet_en = 'A women-only movement experience where dance, nature and digital art meet. No dance experience needed.',
  site_aciklama = $t$Nefes al, ritmi hisset ve kendini akışa bırak.

Dansın, doğanın ve dijital sanatın buluştuğu, kadınlara özel bir hareket deneyimi. Elza Sharafutdinova rehberliğindeki deneyimin ilk bölümünde nefes çalışmaları, paylaşım ve beden farkındalığıyla kendimizle ve birbirimizle bağ kuruyoruz. Ardından dijital bir ormanın atmosferinde müziğin ritmine eşlik ederek dans ediyoruz.

Son bölümde ise bulutların arasında, her seviyeye uygun kısa bir koreografiyle hareketin keyfini çıkarıyoruz.

Kendine zaman ayırmak, anda kalmak ve birlikte hareket etmenin enerjisini hissetmek için studio HATCH'te buluşuyoruz. Dans deneyimi gerekmez.$t$,
  site_aciklama_en = $t$Breathe, feel the rhythm and let yourself flow.

A women-only movement experience where dance, nature and digital art meet. Guided by Elza Sharafutdinova, the first part brings breathwork, sharing and body awareness to connect with ourselves and each other. Then we dance to the music inside a digital forest.

In the final part, among the clouds, we enjoy a short choreography suitable for all levels.

Join us at studio HATCH to take time for yourself, stay in the moment and feel the energy of moving together. No dance experience needed.$t$,
  site_bilgiler = $t$Kadınlara özeldir; 16 yaş ve üzeri.
Elza Sharafutdinova rehberliğinde; süre 75 dakika.
Her seviyeye uygun; dans deneyimi gerekmez.
Başlangıçtan 15 dakika önce alanda olun.
Rahat hareket edebileceğiniz kıyafetler önerilir.
Fiziksel aktiviteyi etkileyebilecek bir sağlık durumunuz varsa eğitmeni önceden bilgilendirin.
Kontenjan sınırlıdır; her bilet bir kişiliktir.$t$,
  site_bilgiler_en = $t$Women only; ages 16+.
Guided by Elza Sharafutdinova; 75 minutes.
All levels; no dance experience needed.
Please arrive 15 minutes early.
Wear clothes you can move freely in.
If you have a health condition that may affect physical activity, tell the instructor beforehand.
Limited places; one ticket per person.$t$,
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/immersive-dans-breathe-flow-studio-hatch-bursa-bilet-passo/14345351',
  site_fiyat = '1.500 ₺', site_fiyat_en = '₺1,500'
where baslik ilike '%Breathe%Flow%' and tarih = date '2026-12-12';
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

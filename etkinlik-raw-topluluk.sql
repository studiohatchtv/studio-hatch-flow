-- Topluluk Liderliği – Rafine After Work (RAW) Meetings · 16 Aralık 2026 19:30 (Passo'dan)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new  · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
insert into public.etkinlikler (baslik, tur, durum, tarih, alan)
select 'Topluluk Liderliği – Rafine After Work (RAW) Meetings', 'Topluluk buluşması', 'Onaylandı', date '2026-12-16', 'Immersive oda'
where not exists (select 1 from public.etkinlikler where baslik ilike '%Topluluk Liderli%' and tarih = date '2026-12-16');
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '19:30',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Eğitmen: Dr. Arzu Erdi (TECHCREAS Yönetim Kurulu Başkanı). Rafine Kolektif. Kontenjan 20. Katılımcılar bilet sonrası Passo'daki kayıt formunu dolduruyor.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Community Leadership – Rafine After Work (RAW) Meetings', site_tur_en = 'Community meet-up',
  site_ozet = 'Öğrenen, üreten ve değer yaratan topluluklar tasarlamak ve yönetmek üzerine Dr. Arzu Erdi ile bir akşam; ardından Frida Kahlo immersive sergisi.',
  site_ozet_en = 'An evening with Dr. Arzu Erdi on designing and leading communities that learn, create and add value, followed by the Frida Kahlo immersive exhibition.',
  site_aciklama = $t$Öğrenen, Üreten ve Değer Yaratan Topluluklar Tasarlamak ve Yönetmek

Rafine After Work (RAW) Meetings serisinin bu buluşmasında öğrenme, paylaşım, sanat ve kültür studio HATCH'te bir araya geliyor. TECHCREAS Yönetim Kurulu Başkanı Dr. Arzu Erdi eşliğindeki Topluluk Liderliği eğitiminde, öğrenen, üreten ve değer yaratan toplulukları tasarlamak ve yönetmek üzerine konuşuyoruz.

Genç profesyonelleri, girişimcileri ve yaratıcı zihinleri buluşturan bu akşamda topluluk oluşturma ve topluluk liderliği üzerine yeni bakış açıları keşfediyoruz.

Eğitimin ardından “Kökler ve İzler: Frida Kahlo” immersive dijital sergisini birlikte deneyimliyoruz.$t$,
  site_aciklama_en = $t$Designing and Leading Communities That Learn, Create and Add Value

In this edition of the Rafine After Work (RAW) Meetings series, learning, sharing, art and culture come together at studio HATCH. In a Community Leadership session led by Dr. Arzu Erdi, Chair of TECHCREAS, we talk about designing and leading communities that learn, create and add value.

Bringing together young professionals, entrepreneurs and creative minds, the evening explores new perspectives on building and leading communities.

After the session, we experience the “Roots and Traces: Frida Kahlo” immersive digital exhibition together.$t$,
  site_bilgiler = $t$Eğitmen: Dr. Arzu Erdi – TECHCREAS Yönetim Kurulu Başkanı.
Kontenjan 20 kişiyle sınırlıdır; her bilet bir kişiliktir.
Bilete eğitim, ikramlar, içecek ve Frida Kahlo immersive sergi deneyimi dahildir.
Yaş sınırı yoktur.
Başlangıçtan 15 dakika önce alanda olun.
Bilet aldıktan sonra Passo sayfasındaki kayıt formunu doldurmanız rica edilir.$t$,
  site_bilgiler_en = $t$Led by Dr. Arzu Erdi – Chair of TECHCREAS.
Limited to 20 people; one ticket per person.
Ticket includes the session, refreshments, drinks and the Frida Kahlo immersive exhibition.
No age limit.
Please arrive 15 minutes early.
After buying your ticket, please fill in the registration form linked on the Passo page.$t$,
  site_gorsel = 'assets/oda-kalabalik.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/topluluk-liderligi-rafine-after-work-mettings-studio-hatch-bursa-bilet-passo/14411319',
  site_fiyat = '1.000 ₺', site_fiyat_en = '₺1,000'
where baslik ilike '%Topluluk Liderli%' and tarih = date '2026-12-16';
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

select baslik, tarih, baslangic_saat, durum, site_yayinda from public.etkinlikler where tarih = date '2026-12-16';

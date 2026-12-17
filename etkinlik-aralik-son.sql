-- Passo'dan: Puzzle Night No.4 (26 Ara) · Frida Kahlo ile Varoluş Eşiği (27 Ara)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new  · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;

insert into public.etkinlikler (baslik, tur, durum, tarih)
select v.b, v.tur, 'Onaylandı', v.t from (values
  ('Puzzle Night No.4', 'Topluluk buluşması', date '2026-12-26'),
  ('Frida Kahlo ile Varoluş Eşiği – Seher Kander', 'Performans', date '2026-12-27')
) v(b, tur, t)
where not exists (select 1 from public.etkinlikler e where e.baslik = v.b and e.tarih = v.t);

-- 1) Puzzle Night No.4 · 26 Aralık 19:30–22:30 · 1.500 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '19:30', bitis_saat = time '22:30',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Object or Not Object iş birliği. Bitiş saati Passo afişinden alındı.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Puzzle Night No.4', site_tur_en = 'Community gathering',
  site_ozet = 'Object or Not Object iş birliğiyle puzzle, DJ set ve pizza. 4-5 kişilik gruplarla bir masa etrafında, tek başına ya da arkadaşlarınla.',
  site_ozet_en = 'Puzzles, a DJ set and pizza with Object or Not Object. Join a table of 4-5, on your own or with friends.',
  site_aciklama = $t$Puzzle, DJ set ve pizza: Object or Not Object × studio HATCH.

Günlük hayatın temposuna küçük bir mola ver. Puzzle Night; tasarım, müzik ve oyun etrafında bir araya geldiğimiz keyifli bir akşam.

4-5 kişilik gruplar hâlinde puzzle parçalarını birleştirirken yeni insanlarla tanışabilir, DJ set eşliğinde pizzanın ve sohbetin tadını çıkarabilirsin.

Object or Not Object'ın puzzle'ları o geceye özel katılımcılara %30 indirimli.

İster arkadaşlarınla ister tek başına gel.$t$,
  site_aciklama_en = $t$Puzzles, a DJ set and pizza: Object or Not Object × studio HATCH.

Take a short break from the pace of everyday life. Puzzle Night is an evening built around design, music and play.

Put the pieces together in groups of 4-5, meet new people, and enjoy the pizza and conversation with a DJ set in the background.

Participants get 30% off Object or Not Object puzzles, that night only.

Come with friends or on your own.$t$,
  site_bilgiler = $t$Puzzle deneyimi, DJ set, pizza, içecek ve ikramlıklar bilet fiyatına dahildir.
Puzzle 4-5 kişilik gruplar hâlinde yapılır; tek başına da katılabilirsin.
Önceden puzzle deneyimin olması gerekmez.
Etkinlikte kullanılan puzzle'lar hediye edilmez; geceye özel %30 indirimle satın alabilirsin.
Kontenjan sınırlıdır; her bilet bir kişiliktir.
Başlangıçtan 15 dakika önce alanda olman önerilir.$t$,
  site_bilgiler_en = $t$The puzzle session, DJ set, pizza, drinks and snacks are included.
Puzzles are done in groups of 4-5; you can also join on your own.
No puzzle experience needed.
The puzzles used on the night are not given away; you can buy one at 30% off that night.
Places are limited; one ticket per person.
We recommend arriving 15 minutes early.$t$,
  site_gorsel = coalesce(site_gorsel, 'assets/oda-ziyaretci.jpg'),
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/puzzle-night-no4-studio-hatch-bursa-bilet-passo/14591321',
  site_fiyat = '1.500 ₺', site_fiyat_en = '₺1,500'
where baslik = 'Puzzle Night No.4' and tarih = date '2026-12-26';

-- 2) Frida Kahlo ile Varoluş Eşiği · 27 Aralık 18:00–19:30 · 1.250 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '18:00', bitis_saat = time '19:30',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Anlatıcı: Seher Kander. 18.00–18.40 Frida gösterimi, 18.40–19.30 Anlatı Sahnesi. 16+.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'On the Threshold of Existence with Frida Kahlo – Seher Kander', site_tur_en = 'Performance',
  site_ozet = 'Önce 40 dakikalık Frida Kahlo dijital sergisi, ardından Seher Kander''in anlatı performansı: "Viva La Vida", yaşasın hayat.',
  site_ozet_en = 'The 40-minute Frida Kahlo digital exhibition, followed by a storytelling performance by Seher Kander: "Viva La Vida".',
  site_aciklama = $t$"Viva La Vida", yaşasın hayat. Belki de asıl hikâyeyi başlatan şey kırılmadır.

Frida Kahlo'nun kırık aynasından kendi hikâyene bakmaya hazır mısın? Seher Kander; Frida'nın kırılmalarını, sessizliğini, aşkını, kazançlarını, kayıplarını ve küllerinden doğan yaşama sevincini anlatı sahnesine taşıyor.

Akşam, "Kökler ve İzler: Frida Kahlo" dijital sergisinin 40 dakikalık gösterimiyle başlıyor, ardından Seher Kander'in performansıyla devam ediyor.

18.00–18.40 · Kökler ve İzler: Frida Kahlo, dijital sergi
18.40–19.30 · Anlatı Sahnesi, Seher Kander$t$,
  site_aciklama_en = $t$"Viva La Vida", long live life. Perhaps it is the break that starts the real story.

Are you ready to look at your own story through Frida Kahlo's broken mirror? Seher Kander brings Frida's fractures, silence, love, gains, losses and her joy of life, risen from the ashes, to the storytelling stage.

The evening opens with the 40-minute "Roots and Traces: Frida Kahlo" digital exhibition and continues with Seher Kander's performance.

18:00–18:40 · Frida Kahlo digital exhibition
18:40–19:30 · Storytelling performance, Seher Kander$t$,
  site_bilgiler = $t$16 yaş ve üzeri katılımcılar içindir.
Bilet, dijital sergi gösterimini ve Anlatı Sahnesi performansını kapsar.
Başlangıçtan en az 15 dakika önce alanda ol.
Etkinlik sırasında telefonunu sessize al.$t$,
  site_bilgiler_en = $t$Ages 16+.
The ticket covers both the digital exhibition and the storytelling performance.
Please arrive at least 15 minutes early.
Please keep your phone on silent during the event.$t$,
  site_gorsel = coalesce(site_gorsel, 'assets/oda-frida-portre.jpg'),
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/frida-kahlo-ile-varolus-esigi-seher-kander-studio-hatch-bursa-bilet-passo/14543320',
  site_fiyat = '1.250 ₺', site_fiyat_en = '₺1,250'
where baslik = 'Frida Kahlo ile Varoluş Eşiği – Seher Kander' and tarih = date '2026-12-27';

alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

select baslik, tarih, baslangic_saat, bitis_saat, durum, site_yayinda, site_fiyat from public.etkinlikler
 where tarih in (date '2026-12-26', date '2026-12-27') order by tarih, baslangic_saat;

-- Yılbaşı atölyeleri (Passo'dan): Kurabiye Evi (22 Ara) · Kapı Süsü (23 Ara)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new  · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;

insert into public.etkinlikler (baslik, tur, durum, tarih)
select v.b, 'Atölye', 'Onaylandı', v.t from (values
  ('Yılbaşı Kurabiye Evi Atölyesi', date '2026-12-22'),
  ('Yılbaşı Kapı Süsü Atölyesi', date '2026-12-23')
) v(b, t)
where not exists (select 1 from public.etkinlikler e where e.baslik = v.b and e.tarih = v.t);

-- 1) Yılbaşı Kurabiye Evi · 22 Aralık 19:00 · 2.000 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '19:00',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Yürütücü: Balım Pastanesi. 16+, 12 kişi, ~60 dk.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Christmas Gingerbread House Workshop', site_tur_en = 'Workshop',
  site_ozet = 'Balım Pastanesi eşliğinde zencefilli kurabiye evini şeker kreması ve renkli şekerlemelerle süsle, yanında götür. 12 kişilik.',
  site_ozet_en = 'Decorate your own gingerbread house with icing and colourful sweets, guided by Balım Pastanesi, and take it home. 12 places.',
  site_aciklama = $t$Yeni yılın en tatlı hazırlığı studio HATCH'te!

Balım Pastanesi yürütücülüğündeki bu atölyede zencefilli kurabiye evlerini kendi tarzımızda süslüyoruz. Beyaz şeker kreması, renkli şekerlemeler ve yılbaşı detaylarıyla çatısından kapısına, pencerelerinden minik süslemelerine kadar kendi kurabiye evini tasarlıyorsun.

Atölye sonunda hazırladığın kurabiye evini yanında götürüp yılbaşı hazırlıklarına kendi tasarımınla renk katabilirsin.$t$,
  site_aciklama_en = $t$The sweetest way to get ready for the new year, at studio HATCH!

In this workshop led by Balım Pastanesi, you decorate a gingerbread house in your own style: white icing, colourful sweets and festive details, from the roof and door to the windows and tiny ornaments.

At the end, take your gingerbread house home and add your own touch to the holiday season.$t$,
  site_bilgiler = $t$16 yaş ve üzeri katılımcılar içindir.
Kontenjan 12 kişiyle sınırlıdır; her bilet bir kişiliktir.
Atölye yaklaşık 60 dakika sürer; kapı açılışı ve başlangıç 19.00'dadır.
Tüm malzemeler bilet fiyatına dahildir, yanında bir şey getirmene gerek yok.
Süslediğin kurabiye evini atölye sonunda götürürsün.
Gıda alerjin veya intoleransın varsa etkinlikten önce bize bildir.$t$,
  site_bilgiler_en = $t$Ages 16+.
Limited to 12 people; one ticket per person.
About 60 minutes; doors and start at 19:00.
All materials are included, no need to bring anything.
Take your decorated gingerbread house home.
If you have a food allergy or intolerance, let us know before the event.$t$,
  site_gorsel = 'assets/oda-kalabalik.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/yilbasi-kurabiye-evi-atolyesi-studio-hatch-bursa-bilet-passo/14476319',
  site_fiyat = '2.000 ₺', site_fiyat_en = '₺2,000'
where baslik = 'Yılbaşı Kurabiye Evi Atölyesi' and tarih = date '2026-12-22';

-- 2) Yılbaşı Kapı Süsü · 23 Aralık 20:00 · 2.000 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '20:00',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Yürütücü: Flowerlab. 16+, 12 kişi, ~60 dk. Passo metninde kapı açılışı 19.00 yazıyor (kopya hatası olabilir), saat 20:00 alındı.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Christmas Door Wreath Workshop', site_tur_en = 'Workshop',
  site_ozet = 'Flowerlab eşliğinde farklı dokuları ve yılbaşı detaylarını bir araya getirip kendi kapı süsünü hazırla, evine götür. 12 kişilik.',
  site_ozet_en = 'Bring together textures and festive details to make your own door wreath, guided by Flowerlab, and take it home. 12 places.',
  site_aciklama = $t$Yeni yılı kendi tasarladığın kapı süsüyle karşıla.

Flowerlab yürütücülüğündeki bu atölyede farklı dokuları ve yılbaşı detaylarını bir araya getirerek kendi kapı süsünü hazırlıyorsun.

Atölye sonunda tasarladığın kapı süsünü yanında götürüp evine yeni yılın atmosferini taşıyabilirsin.$t$,
  site_aciklama_en = $t$Welcome the new year with a door wreath you designed yourself.

In this workshop led by Flowerlab, you bring together different textures and festive details to make your own door decoration.

At the end, take it home and bring the new year's atmosphere to your door.$t$,
  site_bilgiler = $t$16 yaş ve üzeri katılımcılar içindir.
Kontenjan 12 kişiyle sınırlıdır; her bilet bir kişiliktir.
Atölye yaklaşık 60 dakika sürer.
Tüm malzemeler bilet fiyatına dahildir, yanında bir şey getirmene gerek yok.
Hazırladığın kapı süsünü atölye sonunda götürürsün.
Başlangıçtan 15 dakika önce alanda olun.$t$,
  site_bilgiler_en = $t$Ages 16+.
Limited to 12 people; one ticket per person.
About 60 minutes.
All materials are included, no need to bring anything.
Take your door wreath home.
Please arrive 15 minutes early.$t$,
  site_gorsel = 'assets/oda-meyve.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/yilbasi-kapi-susu-atolyesi-studio-hatch-bursa-bilet-passo/14470322',
  site_fiyat = '2.000 ₺', site_fiyat_en = '₺2,000'
where baslik = 'Yılbaşı Kapı Süsü Atölyesi' and tarih = date '2026-12-23';

alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

select baslik, tarih, baslangic_saat, durum, site_yayinda, site_fiyat from public.etkinlikler
 where tarih in (date '2026-12-22', date '2026-12-23') order by tarih, baslangic_saat;

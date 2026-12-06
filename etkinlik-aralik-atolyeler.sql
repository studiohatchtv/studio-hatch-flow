-- Aralık atölyeleri (Passo'dan): Yeni Yıl Ağacı (14 Ara) · Tuvalde Frida (15 Ara) · Matcha Ritual (24 Ara)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new  · Tekrar çalıştırılabilir.
alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;

insert into public.etkinlikler (baslik, tur, durum, tarih, alan)
select v.b, 'Atölye', 'Onaylandı', v.t, v.a from (values
  ('Yeni Yıl Ağacını Tasarla – Immersive Workshop', date '2026-12-14', 'Immersive oda'),
  ('Tuvalde Frida – Akrilik Boya ile Tuval Boyama Atölyesi', date '2026-12-15', 'Immersive oda'),
  ('Matcha Ritual – Matcha Hazırlama ve Tadım Atölyesi', date '2026-12-24', 'Hatch Store')
) v(b, t, a)
where not exists (select 1 from public.etkinlikler e where e.baslik = v.b and e.tarih = v.t);

-- 1) Yeni Yıl Ağacını Tasarla · 14 Aralık 20:00 · 2.200 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '20:00',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Hane 360 Event iş birliği. 16+.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Design Your New Year Tree – Immersive Workshop', site_tur_en = 'Workshop',
  site_ozet = 'Çam dalları, kozalaklar, kurutulmuş portakallar ve süslerle kendi yılbaşı ağacını tasarla; yılbaşı temalı görseller ve müzik eşliğinde.',
  site_ozet_en = 'Design your own New Year tree with pine branches, cones, dried oranges and ornaments, surrounded by festive visuals and music.',
  site_aciklama = $t$Yeni yılın ruhunu kendi ellerinle şekillendirmeye hazır mısın?

studio HATCH ve Hane 360 Event iş birliğiyle gerçekleşecek bu özel atölyede; doğal çam dalları, kadife kurdeleler, kozalaklar, tarçın çubukları, kurutulmuş portakallar ve yılbaşı süsleriyle kendi yılbaşı ağacını tasarlıyorsun. Immersive odada, yılbaşı temalı dijital görseller ve müzik eşliğinde, yeni yıl atmosferinde üretmenin keyfini çıkarıyorsun.

Atölye sonunda tasarladığın ağacı evine götürüp yeni yıl dekorasyonuna kişisel bir dokunuş katabilirsin.$t$,
  site_aciklama_en = $t$Ready to shape the spirit of the new year with your own hands?

In this special workshop, run with Hane 360 Event, you design your own New Year tree using natural pine branches, velvet ribbons, pine cones, cinnamon sticks, dried oranges and ornaments, all in the immersive room with festive digital visuals and music.

At the end, take your tree home and add a personal touch to your New Year decorations.$t$,
  site_bilgiler = $t$16 yaş ve üzeri katılımcılar içindir.
Tüm malzemeler bilet fiyatına dahildir.
Her katılımcı kendi ağacını tasarlar ve atölye sonunda götürür.
Immersive odada, yılbaşı temalı dijital görseller ve müzik eşliğinde.
Başlangıçtan 15 dakika önce alanda olun.
Her bilet bir kişiliktir.$t$,
  site_bilgiler_en = $t$Ages 16+.
All materials are included.
Everyone designs their own tree and takes it home.
In the immersive room, with festive digital visuals and music.
Please arrive 15 minutes early.
One ticket per person.$t$,
  site_gorsel = 'assets/oda-turuncu.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/yeni-yil-agacini-tasarla-studio-hatch-bursa-bilet-passo/14452319',
  site_fiyat = '2.200 ₺', site_fiyat_en = '₺2,200'
where baslik = 'Yeni Yıl Ağacını Tasarla – Immersive Workshop' and tarih = date '2026-12-14';

-- 2) Tuvalde Frida · 15 Aralık 20:00 · 2.000 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '20:00',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Kontenjan 7 kişi.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Frida on Canvas – Acrylic Painting Workshop', site_tur_en = 'Workshop',
  site_ozet = 'Frida Kahlo sergisinin içinde, kontürleri hazır Frida portresini akrilikle boya ve çiçeklerle kişiselleştir. Yalnızca 7 kişi.',
  site_ozet_en = 'Inside the Frida Kahlo exhibition, paint a pre-outlined Frida portrait in acrylics and personalise it with flowers. Only 7 places.',
  site_aciklama = $t$Frida'nın dünyasına adım at, renklerini seç ve kendi tablonu oluştur.

“Kökler ve İzler: Frida Kahlo” dijital sergisi eşliğinde, kontürleri önceden hazırlanmış bir Frida portresini akrilik boyalarla renklendiriyor, yapay çiçekleri tuvaline yapıştırarak üç boyutlu bir dokunuş katıyorsun.

Dijital sanat ve resim deneyimini bir araya getiren, yalnızca 7 katılımcıya özel bu atölyenin sonunda tablonu yanında götürebilirsin.$t$,
  site_aciklama_en = $t$Step into Frida's world, choose your colours and make your own painting.

Surrounded by the “Roots and Traces: Frida Kahlo” digital exhibition, you colour a pre-outlined Frida portrait in acrylics and add artificial flowers for a three-dimensional touch.

This workshop brings digital art and painting together for just 7 participants, and you take your finished painting home.$t$,
  site_bilgiler = $t$Kontenjan 7 kişiyle sınırlıdır; her bilet bir kişiliktir.
Tüm malzemeler bilet fiyatına dahildir.
Atölye, immersive dijital sergi eşliğinde yapılır.
Tamamlanan tablolar atölye sonunda götürülebilir.
Başlangıçtan 15 dakika önce alanda olun.$t$,
  site_bilgiler_en = $t$Limited to 7 people; one ticket per person.
All materials are included.
Held inside the immersive digital exhibition.
Take your finished painting home.
Please arrive 15 minutes early.$t$,
  site_gorsel = 'assets/oda-frida-portre.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/tuvalde-frida-akrilik-boya-ile-tuval-boyama-atolyesi-studio-hatch-bursa-bilet-passo/14453319',
  site_fiyat = '2.000 ₺', site_fiyat_en = '₺2,000'
where baslik = 'Tuvalde Frida – Akrilik Boya ile Tuval Boyama Atölyesi' and tarih = date '2026-12-15';

-- 3) Matcha Ritual · 24 Aralık 20:00 · 2.700 ₺
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '20:00',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Hane360 Event iş birliği. Yetişkinlere yönelik. Hatch Store'da.$t$),
  site_yayinda = true, site_program = 'nocturne',
  site_baslik_en = 'Matcha Ritual – Matcha Preparation & Tasting Workshop', site_tur_en = 'Workshop',
  site_ozet = 'Japon çay kültürünün kalbindeki matchayı tanı; geleneksel teknikleri öğren, kendi matchanı hazırla ve tadına bak.',
  site_ozet_en = 'Get to know matcha, at the heart of Japanese tea culture: learn traditional techniques, prepare your own and taste it.',
  site_aciklama = $t$Bir fincan matchanın ardındaki kültürü, gelenekleri ve hazırlama ritüelini keşfetmeye hazır mısın?

studio HATCH ve Hane360 Event iş birliğiyle Hatch Store'da gerçekleşecek atölyede, Japon çay kültürünün önemli bir parçası olan matchayı yakından tanıyor, geleneksel hazırlama tekniklerini uygulamalı olarak öğreniyorsun.

Matcha'nın kökeninden kullanılan ekipmanlara, doğru hazırlama tekniklerinden tadıma uzanan bu atölyede kendi matchanı hazırlıyor, farklı aroma ve lezzetleri keşfediyorsun.$t$,
  site_aciklama_en = $t$Ready to discover the culture, traditions and preparation ritual behind a cup of matcha?

In this workshop at Hatch Store, run with Hane360 Event, you get to know matcha, an important part of Japanese tea culture, and learn traditional preparation techniques hands-on.

From its origins and tools to the right technique and tasting, you prepare your own matcha and explore different aromas and flavours.$t$,
  site_bilgiler = $t$Yetişkinlere yönelik bir atölyedir.
Tüm malzemeler bilet fiyatına dahildir.
Geleneksel matcha ekipmanlarını tanıyıp kendi matchanı hazırlarsın; tadım dahildir.
Gıda alerjin veya hassasiyetin varsa etkinlikten önce bize bildir.
Atölye Hatch Store alanında yapılır.
Başlangıçtan 15 dakika önce alanda olun; her bilet bir kişiliktir.$t$,
  site_bilgiler_en = $t$For adults.
All materials are included.
Learn the traditional tools and prepare your own matcha; tasting included.
If you have a food allergy or sensitivity, let us know before the event.
Held at Hatch Store.
Please arrive 15 minutes early; one ticket per person.$t$,
  site_gorsel = 'assets/magaza.jpg',
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/matcha-ritual-matcha-hazirlama-tadim-atolyesi-studio-hatch-bursa-bilet-passo/14444320',
  site_fiyat = '2.700 ₺', site_fiyat_en = '₺2,700'
where baslik = 'Matcha Ritual – Matcha Hazırlama ve Tadım Atölyesi' and tarih = date '2026-12-24';

alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

select baslik, tarih, baslangic_saat, durum, site_yayinda, site_fiyat from public.etkinlikler
 where tarih in (date '2026-12-14', date '2026-12-15', date '2026-12-24') order by tarih, baslangic_saat;

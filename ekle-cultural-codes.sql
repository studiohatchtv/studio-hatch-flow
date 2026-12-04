-- ============================================================
-- studio HATCH sitesi — "Cultural Codes of Türkiye" gösterimini Flow › Website › Gösterimler'e ekler
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new
-- Tekrar çalıştırılabilir (aynı başlık ikinci kez eklenmez). Sonra Flow'dan düzenlenebilir.
-- Sitede kartı kendi sayfasına (cultural-codes.html) gider; görsel ve video sitenin assets/cultural-codes klasöründe.
-- İlk gösterim 8 Ocak 2027: o güne kadar "Yakında", sonra "Gösterimde" görünür.
-- ============================================================
insert into public.gosterimler (yayinda, one_cikan, sira, kategori, baslik, baslik_en, alt_baslik, alt_baslik_en,
  ozet, ozet_en, aciklama, aciklama_en, sanatci, sanatci_url, baslangic, bitis, seanslar, gorsel, video, galeri)
select true, false, coalesce((select max(sira) from public.gosterimler where kategori = 'immersive'), 0) + 1, 'immersive',
  'Cultural Codes of Türkiye', 'Cultural Codes of Türkiye',
  'Immersive dijital sergi', 'Immersive digital exhibition',
  'Bozkırdan imparatorluğa, 2500 yıllık görsel kültür. Çinilerin, desenlerin ve kemerlerin sakladığı kodlar ışık, ses ve hareketle yeniden canlanıyor.',
  'From the steppe to an empire: 2,500 years of visual culture. The codes hidden in tiles, patterns and arches come alive with light, sound and motion.',
  E'Cultural Codes of Türkiye, Anadolu''nun yüzyıllar boyunca biriktirdiği görsel dili bugünün teknolojisiyle yeniden okuyan immersive bir dijital sergi.\n\nÇini motiflerinden geometrik yıldız desenlerine, taç kapılardan minyatür figürlerine uzanan bir yolculuk; görüntüler duvarlardan zemine akarken odanın dört bir yanını sarıyor.\n\nSergi, Hakan Yılmaz Studio imzası taşıyor.',
  E'Cultural Codes of Türkiye is an immersive digital exhibition that rereads the visual language Anatolia has built up over centuries through today''s technology.\n\nA journey from tile motifs to geometric star patterns, from monumental portals to miniature figures, with images flowing from the walls to the floor all around you.\n\nThe exhibition is created by Hakan Yılmaz Studio.',
  'Hakan Yılmaz Studio', 'https://www.behance.net/hakanyilmaz', date '2027-01-08', null, '{}',
  'assets/cultural-codes/kemer-mavi.jpg', 'assets/cultural-codes/teaser-genis.mp4',
  array['assets/cultural-codes/kemer-mavi.jpg','assets/cultural-codes/poster.jpg','assets/cultural-codes/kemer-kizil.jpg',
        'assets/cultural-codes/kare-1.jpg','assets/cultural-codes/kemer-altin.jpg','assets/cultural-codes/kare-2.jpg','assets/cultural-codes/kare-3.jpg']
where not exists (select 1 from public.gosterimler where baslik = 'Cultural Codes of Türkiye');

select id, baslik, yayinda, sira, baslangic from public.gosterimler order by sira, baslangic;

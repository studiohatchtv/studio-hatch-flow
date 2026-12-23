-- Frida 6 Ocak 2027'de sona eriyor; Cultural Codes 8 Ocak'ta başlıyor ve vitrine geçiyor
update public.gosterimler set bitis = date '2027-01-06'
 where baslik = 'Frida Kahlo';
update public.gosterimler set one_cikan = true, baslangic = date '2027-01-08'
 where baslik = 'Cultural Codes of Türkiye';

select baslik, baslangic, bitis, one_cikan from public.gosterimler
 where kategori = 'immersive' order by sira;

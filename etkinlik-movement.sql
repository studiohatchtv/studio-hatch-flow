alter table public.etkinlikler disable trigger trg_etkinlik_site_koru;
insert into public.etkinlikler (baslik, tur, durum, tarih, alan)
select 'Immersive Movement – Hareket, Dans, Sanat', 'Atölye', 'Onaylandı', date '2026-12-11', 'Immersive oda'
where not exists (select 1 from public.etkinlikler where baslik ilike 'Immersive Movement%' and tarih = date '2026-12-11');
update public.etkinlikler set
  durum = 'Onaylandı', baslangic_saat = time '20:30', bitis_saat = time '21:45',
  notlar = coalesce(notlar, $t$Passo'dan eklendi. Eğitmen: Şuheda Kuyucak. Kadınlara özel.$t$),
  site_yayinda = true, site_program = 'nocturne', site_sure_dk = 75,
  site_baslik_en = 'Immersive Movement – Move, Dance, Art', site_tur_en = 'Workshop',
  site_ozet = 'Dansın, müziğin ve dijital sanatın buluştuğu, kadınlara özel bir hareket deneyimi. Koreografi yok, doğru ya da yanlış yok.',
  site_ozet_en = 'A women-only movement experience where dance, music and digital art meet. No choreography, no right or wrong.',
  site_aciklama = $t$Müziği hisset. Bedenini özgür bırak. Hareketinle kendini keşfet.

Dansın, müziğin ve dijital sanatın bir araya geldiği, kadınlara özel, alışılmışın dışında bir deneyim. Şuheda Kuyucak rehberliğinde bedenini farklı bir şekilde keşfedecek; müzik, dokunuş ve hareket aracılığıyla kendinle ve çevrendekilerle yeni bağlar kuracaksın.

Bazen yavaşlayacak, bazen ritme kapılacak, bazen de hiç konuşmadan anlaşmanın farklı yollarını deneyimleyeceksin. Değişen ritimler, etkileyici dijital görseller ve sürprizlerle dolu bu buluşmada yalnızca dans etmeyecek; hissedecek, paylaşacak ve birlikte hareket etmenin enerjisini yaşayacaksın.

Dans etmeyi bilmene gerek yok. Koreografi yok, doğru ya da yanlış yok. Sadece müzik, hareket ve sen.$t$,
  site_aciklama_en = $t$Feel the music. Set your body free. Discover yourself through movement.

A women-only experience where dance, music and digital art come together. Guided by Şuheda Kuyucak, you'll explore your body in a new way and build new connections with yourself and others through music, touch and movement.

Sometimes you'll slow down, sometimes you'll get swept up in the rhythm, and sometimes you'll find ways to connect without a word. With shifting rhythms, striking digital visuals and a few surprises, you won't just dance: you'll feel, share and enjoy the energy of moving together.

You don't need to know how to dance. No choreography, no right or wrong. Just music, movement and you.$t$,
  site_bilgiler = $t$Kadınlara özeldir.
Şuheda Kuyucak rehberliğinde; süre 75 dakika.
16 yaş ve üzeri; her seviyeye uygun, dans deneyimi gerekmez.
Başlangıçtan en az 15 dakika önce alanda olun.
Rahat hareket edebileceğiniz kıyafetler önerilir.
Fiziksel aktiviteyi etkileyebilecek bir sağlık durumunuz varsa eğitmeni önceden bilgilendirin.
Kontenjan sınırlıdır; her bilet bir kişiliktir.$t$,
  site_bilgiler_en = $t$Women only.
Guided by Şuheda Kuyucak; 75 minutes.
Ages 16+; all levels, no dance experience needed.
Please arrive at least 15 minutes early.
Wear clothes you can move freely in.
If you have a health condition that may affect physical activity, tell the instructor beforehand.
Limited places; one ticket per person.$t$,
  site_bilet_url = 'https://www.passo.com.tr/tr/etkinlik/immersive-movement-hareket-dans-sanat-studio-hatch-bursa-bilet-passo/14339351',
  site_fiyat = '1.500 ₺', site_fiyat_en = '₺1,500'
where baslik ilike 'Immersive Movement%' and tarih = date '2026-12-11';
alter table public.etkinlikler enable trigger trg_etkinlik_site_koru;

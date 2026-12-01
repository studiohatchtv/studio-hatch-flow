-- ============================================================
-- MizarLabs Flow — Ziyaretçi ve başvuruları studio HATCH Dashboard › Pazarlama Listesi'ne otomatik gönder
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new
-- ÖNCE dashboard projesinde studio-hatch-web/supabase/pazarlama-senkron.sql çalışmış olmalı.
-- update-ziyaretci.sql ve update-katilim.sql çalışmış olmalı. Tekrar çalıştırılabilir.
--
-- Kayıtlar Flow'da (Mağaza › Ziyaretçiler, Başvurular) aynen kalır; ayrıca dashboard'a kopyalanır.
-- Gizli anahtar bu dosyada YOK; ayrı olarak (repo dışında) şu komutla girilir:
--   insert into public.senkron_ayar (anahtar, deger) values ('pazarlama_gizli', '<GİZLİ>')
--     on conflict (anahtar) do update set deger = excluded.deger;
-- ============================================================

create extension if not exists pg_net;

create table if not exists public.senkron_ayar (
  anahtar text primary key,
  deger   text not null
);
alter table public.senkron_ayar enable row level security;   -- politika yok: dışarıdan okunamaz
revoke all on public.senkron_ayar from anon, authenticated;

-- Tek kişiyi dashboard'a gönderir (asenkron; kiosk/form beklemez, hata olsa da kayıt Flow'da kalır)
create or replace function public.pazarlama_gonder(p_kisi jsonb)
returns void language plpgsql security definer set search_path = public as $$
declare v_gizli text;
begin
  select deger into v_gizli from public.senkron_ayar where anahtar = 'pazarlama_gizli';
  if v_gizli is null then return; end if;
  perform net.http_post(
    url     := 'https://qchvgklnydqizjoosfpd.supabase.co/rest/v1/rpc/pazarlama_kisi_ekle',
    headers := jsonb_build_object('Content-Type', 'application/json',
                                  'apikey', 'sb_publishable_Et4lHFmkn_bMUylPFAagXA_UtAmFVoo'),
    body    := jsonb_build_object('p_gizli', v_gizli, 'p_kisi', p_kisi)
  );
exception when others then
  raise warning 'pazarlama_gonder: %', sqlerrm;   -- senkron hatası asıl kaydı asla engellemez
end $$;
revoke all on function public.pazarlama_gonder(jsonb) from public, anon, authenticated;

-- Ziyaretçi satırı → dashboard kişisi
create or replace function public.pazarlama_ziyaretci_json(z public.magaza_ziyaretcileri)
returns jsonb language sql stable as $$
  select jsonb_build_object(
    'ad',          nullif(z.ad, 'Web bülteni'),
    'email',       z.email,
    'telefon',     z.telefon,
    'kaynak',      case when z.kaynak = 'web' then 'Web bülteni' else 'Flow kiosk' end,
    'izin_eposta', z.izin_eposta,
    'izin_sms',    z.izin_telefon,
    'ilgi',        array_to_string(z.ilgi, ', '),
    'tarih',       (z.created_at at time zone 'Europe/Istanbul')::date
  );
$$;

-- Başvuru satırı → dashboard kişisi
create or replace function public.pazarlama_basvuru_json(b public.katilim_basvurulari)
returns jsonb language sql stable as $$
  select jsonb_build_object(
    'ad',      b.ad,
    'email',   b.email,
    'telefon', b.telefon,
    'kaynak',  'HATCH''e Katıl',
    'basvuru', b.tur || ': ' || b.ad,
    'tarih',   (b.created_at at time zone 'Europe/Istanbul')::date
  );
$$;

create or replace function public.trg_pazarlama_ziyaretci()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  perform public.pazarlama_gonder(public.pazarlama_ziyaretci_json(new));
  return new;
end $$;

create or replace function public.trg_pazarlama_basvuru()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  perform public.pazarlama_gonder(public.pazarlama_basvuru_json(new));
  return new;
end $$;

-- Yeni kayıt + web formunun aynı e-postayla güncellemesi (ekibin durum/not değişiklikleri tetiklemez)
drop trigger if exists trg_ziyaretci_pazarlama on public.magaza_ziyaretcileri;
create trigger trg_ziyaretci_pazarlama
  after insert or update of ad, telefon, email, izin_eposta, izin_telefon, ilgi on public.magaza_ziyaretcileri
  for each row execute function public.trg_pazarlama_ziyaretci();

drop trigger if exists trg_basvuru_pazarlama on public.katilim_basvurulari;
create trigger trg_basvuru_pazarlama
  after insert on public.katilim_basvurulari
  for each row execute function public.trg_pazarlama_basvuru();

-- Mevcut tüm kayıtları bir kez gönderir (dashboard tarafı mükerrerleri birleştirir; tekrar çalıştırmak güvenli).
-- Test kayıtları (ilk listede elenenler) gönderilmez.
create or replace function public.pazarlama_tumunu_gonder()
returns int language plpgsql security definer set search_path = public as $$
declare n int := 0; z public.magaza_ziyaretcileri; b public.katilim_basvurulari;
begin
  for z in select * from public.magaza_ziyaretcileri
            where coalesce(lower(email),'') not in ('4ftg@hotmail.com','fgds@gmail.com') and ad not in ('Jjj','Dsadd')
            order by created_at loop
    perform public.pazarlama_gonder(public.pazarlama_ziyaretci_json(z)); n := n + 1;
  end loop;
  for b in select * from public.katilim_basvurulari order by created_at loop
    perform public.pazarlama_gonder(public.pazarlama_basvuru_json(b)); n := n + 1;
  end loop;
  return n;
end $$;
revoke all on function public.pazarlama_tumunu_gonder() from public, anon, authenticated;

-- Bitti. Anahtarı girdikten sonra bir kez:  select public.pazarlama_tumunu_gonder();
-- Kontrol (son gönderimler):  select id, status_code, content from net._http_response order by created desc limit 10;

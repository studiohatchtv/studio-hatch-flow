-- ============================================================
-- Flow — Anketler (ilki: HATCH UP vol-01 katılımcı anketi)
-- Anonim: ad, marka, e-posta veya IP saklanmaz; gönderim saati yalnızca gün olarak tutulur.
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new
-- Tekrar çalıştırılabilir.
-- ============================================================

create table if not exists public.anket_yanitlari (
  id       uuid primary key default gen_random_uuid(),
  anket    text not null,                         -- ör. hatchup-2026-12
  yanitlar jsonb not null default '{}'::jsonb,    -- {q1:"5", q3:"Yeterli", q6:["…"], q10:"…"}
  gun      date not null default (now() at time zone 'Europe/Istanbul')::date
);
create index if not exists anket_yanitlari_anket_idx on public.anket_yanitlari(anket, gun);

-- Tabloyu yalnızca adminler görür / siler. Dışarıdan doğrudan erişim yok.
alter table public.anket_yanitlari enable row level security;
drop policy if exists anket_admin_select on public.anket_yanitlari;
create policy anket_admin_select on public.anket_yanitlari for select to authenticated using (public.is_admin());
drop policy if exists anket_admin_delete on public.anket_yanitlari;
create policy anket_admin_delete on public.anket_yanitlari for delete to authenticated using (public.is_admin());

-- Herkese açık gönderim: yalnızca açık anketlere, makul boyutta yanıt
create or replace function public.anket_yanit_gonder(p_anket text, p_yanitlar jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  if p_anket not in ('hatchup-2026-12') then
    raise exception 'Bu anket kapalı.';
  end if;
  if p_yanitlar is null or jsonb_typeof(p_yanitlar) <> 'object' or length(p_yanitlar::text) > 15000 then
    raise exception 'Geçersiz yanıt.';
  end if;
  insert into public.anket_yanitlari (anket, yanitlar) values (p_anket, p_yanitlar);
end $$;
revoke all on function public.anket_yanit_gonder(text, jsonb) from public;
grant execute on function public.anket_yanit_gonder(text, jsonb) to anon, authenticated;

-- Flow'daki canlı güncelleme için
do $$ begin
  alter publication supabase_realtime add table public.anket_yanitlari;
exception when duplicate_object then null; when undefined_object then null; end $$;

select 'anket_yanitlari hazır' as durum, count(*) as yanit from public.anket_yanitlari;

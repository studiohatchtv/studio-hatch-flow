-- ============================================================
-- MizarLabs Flow — Üreticiler: ödeme bilgileri (IBAN, hesap sahibi, fatura durumu)
-- Çalıştır: https://supabase.com/dashboard/project/uolmzykwvizhmycgymfi/sql/new
-- Tekrar çalıştırılabilir. Konsinye sözleşmesi Md. 1 (Üretici IBAN / Banka, Vergi mükellefiyeti) ve Md. 8.
-- ============================================================
alter table public.ureticiler add column if not exists iban          text;
alter table public.ureticiler add column if not exists hesap_sahibi  text;
alter table public.ureticiler add column if not exists fatura_durumu text;   -- fatura | pusula | null (bilinmiyor)

do $$ begin
  alter table public.ureticiler add constraint ureticiler_fatura_durumu_chk
    check (fatura_durumu is null or fatura_durumu in ('fatura','pusula'));
exception when duplicate_object then null; end $$;

notify pgrst, 'reload schema';
-- Bitti. Flow → 🏭 Üreticiler → üreticiyi aç → "Ödeme bilgileri (hakediş)".

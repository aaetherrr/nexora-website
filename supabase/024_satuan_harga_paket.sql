-- ============================================================
-- 024 - Satuan harga per paket (Per paket / Per item)
--
-- Menambah dua kolom di catalog_paket:
--   satuan : 'paket' (default) = customer cuma bisa memilih produk itu 1x per order
--            'item'            = customer bisa menambah jumlah sampai batas maks
--   maks   : jumlah terbanyak per order. Untuk 'paket' selalu 1,
--            untuk 'item' minimal 2 dan maksimal 50 (batas teknis).
-- Paket lama otomatis jadi 'paket'. Hosting selalu 'paket' dan tidak memakai kolom ini.
-- Tidak ada kebijakan akses baru: tabelnya sudah bisa dibaca semua user login
-- dan diubah admin saja.
-- Cara pakai: jalankan seluruh isi file ini sekali di Supabase > SQL Editor.
-- ============================================================

alter table public.catalog_paket add column if not exists satuan text not null default 'paket';
alter table public.catalog_paket add column if not exists maks integer not null default 1;

alter table public.catalog_paket drop constraint if exists paket_satuan_cek;
alter table public.catalog_paket add constraint paket_satuan_cek
  check (satuan in ('paket', 'item'));

alter table public.catalog_paket drop constraint if exists paket_maks_cek;
alter table public.catalog_paket add constraint paket_maks_cek
  check ((satuan = 'paket' and maks = 1) or (satuan = 'item' and maks between 2 and 50));

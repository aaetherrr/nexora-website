-- ============================================================
-- 023 - "Cocok untuk" per paket (Jenis server)
--
-- Menambah satu kolom jsonb di catalog_paket: daftar id pilihan Jenis server
-- (mis. ["java"], ["bedrock"]) yang cocok untuk paket itu.
-- Kosong ([]) = cocok untuk semua jenis server, jadi paket lama otomatis
-- tampil di semua pilihan sampai admin mengaturnya.
-- Pilihan Jenis server per platform sendiri disimpan di kolom catalog_jasa.opsi
-- (dari SQL 022), jadi 022 harus sudah dijalankan.
-- Tidak ada kebijakan akses baru: tabelnya sudah bisa dibaca semua user login
-- dan diubah admin saja.
-- Cara pakai: jalankan seluruh isi file ini sekali di Supabase > SQL Editor.
-- ============================================================

alter table public.catalog_paket add column if not exists cocok jsonb not null default '[]'::jsonb;

alter table public.catalog_paket drop constraint if exists paket_cocok_fmt;
alter table public.catalog_paket add constraint paket_cocok_fmt
  check (jsonb_typeof(cocok) = 'array' and jsonb_array_length(cocok) <= 12 and char_length(cocok::text) <= 600);

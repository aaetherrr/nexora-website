-- ============================================================
-- 022 - Deskripsi platform dan "Info tambahan" per platform
--
-- Menambah satu kolom jsonb di catalog_jasa untuk menyimpan:
--   desc : deskripsi singkat yang tampil di kartu Platform (Mulai Order)
--   info : pengaturan langkah "Info tambahan" (mis. Info server): aktif/tidak,
--          judul, keterangan, catatan, dan daftar kolom isiannya.
-- Diatur admin lewat Jasa > Ubah jasa. Tidak ada kebijakan akses baru:
-- tabel ini sudah bisa dibaca semua user login dan diubah admin saja.
-- Cara pakai: jalankan seluruh isi file ini sekali di Supabase > SQL Editor.
-- ============================================================

alter table public.catalog_jasa add column if not exists opsi jsonb;

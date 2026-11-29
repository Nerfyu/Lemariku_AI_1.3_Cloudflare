/*
# Parameter mood Lemari (bisa diubah di Table Editor tanpa deploy ulang)

- Tabel `app_settings` (key/value). Hanya edge function (service role) yang bisa membaca.
- Semua nilai berupa angka 0-100 (persen) kecuali KATA_KASAR (daftar dipisah koma).
*/
CREATE TABLE IF NOT EXISTS app_settings (
  key text PRIMARY KEY,
  value text NOT NULL,
  description text,
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE app_settings ENABLE ROW LEVEL SECURITY;
REVOKE ALL ON app_settings FROM anon, authenticated;

INSERT INTO app_settings (key, value, description) VALUES
  ('MARAH_STICKY',  '80', 'Peluang (%) Lemari tetap marah di balasan berikutnya, sebelum dipengaruhi pesan pengguna'),
  ('PICU_KASAR',    '65', 'Tambahan peluang marah (%) jika pesan mengandung kata kasar'),
  ('PICU_TERIAK',   '30', 'Tambahan peluang marah (%) jika pesan HURUF KAPITAL atau banyak tanda seru'),
  ('PICU_SPAM',     '30', 'Tambahan peluang marah (%) jika pesan diulang/di-spam'),
  ('PICU_DESAK',    '10', 'Tambahan peluang marah (%) jika pengguna mendesak (cepetan, lelet, dll.)'),
  ('PEREDAM_MAAF',  '40', 'Pengurang peluang marah (%) jika pengguna minta maaf'),
  ('PEREDAM_SOPAN', '10', 'Pengurang peluang marah (%) jika pengguna sopan (tolong, makasih, dll.)'),
  ('CUEK_SPONTAN',  '10', 'Peluang (%) Lemari jadi cuek tanpa pemicu. Isi 0 untuk mematikan'),
  ('CUEK_STICKY',   '40', 'Peluang (%) Lemari tetap cuek di balasan berikutnya'),
  ('KATA_KASAR',    'anjing,anjir,bangsat,bajingan,goblok,tolol,bodoh,bego,idiot,sialan,brengsek,kampret,dungu,bacot,asu,jancok,sinting', 'Daftar kata kasar, dipisah koma')
ON CONFLICT (key) DO NOTHING;
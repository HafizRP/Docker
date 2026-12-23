# New-API / One-API Docker Setup

Setup Docker Compose untuk **New-API** (atau **One-API**), API gateway dan aggregator terpadu untuk berbagai model LLM (OpenAI, Anthropic Claude, Google Gemini, DeepSeek, Groq, Ollama, Midjourney, dll) dengan Web Dashboard modern.

---

## 📌 Apa itu New-API vs One-API?

- **New-API** (`calciumion/new-api`): Fork resmi aktif dan modern dari One-API. Memiliki fitur tambahan seperti manajemen token/kuota lebih detail, grouping channel tingkat lanjut, dukungan Midjourney & Suno, serta UI yang lebih rapi dan responsif. *(Direkomendasikan)*
- **One-API** (`songquanpeng/one-api`): Proyek orisinal upstream.

> Setup ini mendukung keduanya. Anda cukup mengubah variabel `IMAGE_NAME` di `.env` jika ingin beralih.

---

## 🚀 Pilihan Deployment

Tersedia 2 cara menjalankan:

### 1. Mode Produksi (Rekomendasi: New-API + PostgreSQL + Redis)
Menggunakan PostgreSQL untuk penyimpanan data terstruktur dan Redis untuk caching token balance & rate limiting berkecepatan tinggi.

```bash
cd /Users/mac/Documents/Docker/new-api

# Jalankan container
docker compose up -d
```

### 2. Mode Ringan (SQLite Standalone - Hemat Resource)
Menggunakan embedded SQLite tanpa perlu database PostgreSQL atau Redis tambahan (cocok untuk pengujian atau server dengan RAM terbatas).

```bash
cd /Users/mac/Documents/Docker/new-api

# Jalankan container mode SQLite
docker compose -f docker-compose.sqlite.yml up -d
```

---

## 🔑 Kredensial Default & Login Pertama

1. Buka browser: **[http://localhost:3000](http://localhost:3000)**
2. Login awal:
   - **Username**: `root`
   - **Password**: `123456`
3. ⚠️ **Wajib**: Segera ubah password akun `root` di menu **Settings / Personal Settings** setelah berhasil masuk.

---

## ⚙️ Konfigurasi Environment (`.env`)

File `.env` sudah disediakan dengan konfigurasi standar yang siap pakai:

| Variabel | Keterangan | Nilai Default |
|---|---|---|
| `IMAGE_NAME` | Docker image yang dipakai | `calciumion/new-api:latest` |
| `PORT` | Port Web UI di komputer host | `3000` |
| `TZ` | Zona waktu container | `Asia/Jakarta` |
| `SESSION_SECRET` | Secret key untuk enkripsi session cookie | *(Random 32-char hex)* |
| `POSTGRES_DB` | Nama database PostgreSQL | `newapi` |
| `POSTGRES_USER` | Username database PostgreSQL | `newapi` |
| `POSTGRES_PASSWORD` | Password database PostgreSQL | `newapipassword` |
| `DB_PORT` | Port binding host PostgreSQL | `5435` |
| `REDIS_PASSWORD` | Password Redis cache | `redispassword` |
| `REDIS_PORT` | Port binding host Redis | `6380` |

---

## 🛠️ Panduan Penggunaan Singkat

### 1. Menambahkan Channel / Provider AI
1. Masuk ke dashboard New-API.
2. Klik menu **Channels** -> **Add Channel**.
3. Pilih tipe model:
   - **OpenAI**: Masukkan API key OpenAI Anda.
   - **Claude / Anthropic**: Masukkan API key Anthropic.
   - **Google Gemini**: Masukkan API key Google AI Studio.
   - **Ollama (Lokal)**: Pilih tipe `Ollama` dan isi Base URL: `http://host.docker.internal:11434`.
4. Klik **Submit**.

### 2. Membuat API Key (Token) untuk Client / Aplikasi
1. Buka menu **Tokens** -> **Add Token**.
2. Beri nama token, atur kuota (unlimited atau nominal tertentu).
3. Salin token berawalan `sk-...`.

### 3. Menggunakan di Aplikasi / Kode
Gunakan token tersebut layaknya OpenAI API standar:
- **Base URL**: `http://localhost:3000/v1`
- **API Key**: `sk-...` (token yang dibuat pada langkah 2)

Contoh request dengan `curl`:
```bash
curl http://localhost:3000/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer sk-YOUR_TOKEN_HERE" \
  -d '{
    "model": "gpt-4o",
    "messages": [{"role": "user", "content": "Halo, siapa namamu?"}]
  }'
```

---

## 📋 Perintah Docker Berguna

```bash
# Melihat log New-API secara real-time
docker compose logs -f new-api

# Melihat status semua container
docker compose ps

# Menghentikan container
docker compose down

# Mengupdate ke versi New-API terbaru
docker compose pull
docker compose up -d
```

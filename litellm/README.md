# LiteLLM Proxy Setup (Docker Compose)

Setup Docker Compose untuk menjalankan **LiteLLM Proxy** lengkap dengan PostgreSQL (Admin UI, Virtual Keys, Spend Tracking, & Model Routing).

---

## 📁 Struktur File

```text
litellm/
├── docker-compose.yml   # Konfigurasi container LiteLLM & PostgreSQL
├── config.yaml          # Konfigurasi model list & routing
├── .env                 # Environment variables (Master key, DB, & API keys)
├── .env.example         # Template environment variables
└── README.md            # Dokumentasi panduan penggunaan
```

---

## 🚀 Cara Menjalankan

1. **Konfigurasi Environment:**
   Pastikan file `.env` sudah diisi dengan API Key yang ingin Anda gunakan (misal `OPENAI_API_KEY`, `GEMINI_API_KEY`, dsb.), serta ubah `LITELLM_MASTER_KEY` jika diperlukan:
   ```bash
   cp .env.example .env
   ```

2. **Jalankan Container:**
   ```bash
   docker compose up -d
   ```

3. **Cek Status & Log:**
   ```bash
   docker compose ps
   docker compose logs -f litellm
   ```

4. **Hentikan Container:**
   ```bash
   docker compose down
   ```

---

## 🖥️ LiteLLM Web UI (Dashboard)

- **URL Dashboard:** [http://localhost:4000/ui](http://localhost:4000/ui)
- **Default Username:** `admin` (diatur di `.env` via `UI_USERNAME`)
- **Default Password:** `admin123` (diatur di `.env` via `UI_PASSWORD`)
- **API Master Key:** `sk-1234567890abcdef` (diatur di `.env` via `LITELLM_MASTER_KEY` untuk akses proxy via Bearer token)

Melalui dashboard ini Anda dapat:
- Menambah dan mengonfigurasi model LLM (OpenAI, Gemini, Claude, Ollama, dll.) langsung dari Web UI tanpa harus edit file config.
- Membuat & mengelola virtual API Key untuk user / aplikasi lain.
- Mengatur rate limit & budget tracking.
- Memantau log request dan analitik penggunaan token/biaya.

---

## 🧪 Testing Request API

Endpoint LiteLLM kompatibel penuh dengan format OpenAI API:

```bash
curl -X POST "http://localhost:4000/v1/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer sk-1234567890abcdef" \
  -d '{
    "model": "gemini-2.0-flash",
    "messages": [
      {
        "role": "user",
        "content": "Halo, tes LiteLLM!"
      }
    ]
  }'
```

---

## ⚙️ Model Lokal (Ollama)

LiteLLM sudah dikonfigurasi dengan `host.docker.internal` sehingga dapat langsung mengakses instance Ollama di mesin host:
```yaml
- model_name: ollama-llama3
  litellm_params:
    model: ollama/llama3
    api_base: http://host.docker.internal:11434
```
Pastikan Ollama pada host mendengarkan di semua interface atau `0.0.0.0:11434` (dengan env `OLLAMA_HOST=0.0.0.0`).

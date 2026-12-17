# Video Creator

Workspace untuk membuat video edukasi bisnis berbahasa Indonesia dengan [Remotion](https://www.remotion.dev) (React → video).
Format utama vertikal 1080×1920, 30 fps, untuk Instagram Reels, TikTok, dan YouTube Shorts. Setiap video dilengkapi cover per platform, thumbnail landscape, file `.srt`, dan versi mp4 untuk dibagikan (WhatsApp).

Workspace ini dirancang untuk dikerjakan bersama AI agent (Claude Code, Codex, dll.). Aturan kerjanya ada di [`AGENTS.md`](AGENTS.md); `CLAUDE.md` hanya merujuk ke file itu.

Repo ini berisi alat, aturan, dan satu contoh video (`src/Harta-Lupa-Dihitung/`). Video yang Anda buat sendiri tetap di laptop Anda dan tidak ikut ter-upload.

---

## 1. Yang perlu dipasang di komputer (di luar repo)

| Aplikasi | Wajib? | Untuk apa | Cara pasang (Windows) | Cara pasang (Linux / macOS) |
|---|---|---|---|---|
| **Node.js 22 LTS** (atau 20.19+ / 24+) | Wajib | Menjalankan Remotion | `winget install OpenJS.NodeJS.LTS` atau [nodejs.org](https://nodejs.org) | Package manager / nvm / [nodejs.org](https://nodejs.org) |
| **Git** (termasuk **Git Bash**) | Wajib | Clone repo, menjalankan script `.sh` di `tools/` | `winget install Git.Git` | Bawaan atau package manager (`apt` / `brew`) |
| **FFmpeg 8+ dengan filter `whisper`** | Wajib | Mengukur detik narasi, membuat versi share, cek thumbnail | Build **full** (bukan *essentials*), mis. `winget install Gyan.FFmpeg.Full` atau ekstrak ZIP `full` ke `C:\ffmpeg\bin` lalu masukkan ke `Path` | Build FFmpeg 8+ dengan `--enable-whisper` |
| Koneksi internet saat render pertama | Sekali | Remotion mengunduh Chrome Headless Shell otomatis | - | - |

### Catatan penting untuk pengguna Windows

* **Gunakan PowerShell / CMD asli Windows (bukan terminal MSYS2/UCRT64) untuk `winget`:** Menjalankan `winget` lewat terminal MSYS2/UCRT64 sering gagal (`Segmentation fault` atau keluar diam-diam). Jika `winget` masih bermasalah di Windows, unduh paket ZIP FFmpeg build **full** dari [gyan.dev/ffmpeg/builds](https://www.gyan.dev/ffmpeg/builds), ekstrak ke `C:\ffmpeg` (pastikan `C:\ffmpeg\bin\ffmpeg.exe` ada), lalu tambahkan `C:\ffmpeg\bin` ke **System `Path`** Windows dan buka ulang terminal.
* **Pilih build FFmpeg `full` (bukan `essentials`):** Filter `whisper` (`whisper.cpp`) hanya tersedia pada build yang menyertakannya.

### Cek FFmpeg sudah mendukung `whisper`

**Linux / macOS / Git Bash:**

```bash
ffmpeg -hide_banner -filters | grep whisper
# harus muncul:  whisper  A->A  Transcribe audio using whisper.cpp.

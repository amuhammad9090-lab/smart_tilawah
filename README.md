# Smart Tilawah

**Smart Tilawah** adalah aplikasi Flutter untuk membantu pengguna belajar membaca Al-Qur'an secara bertahap, berlatih tahsin dan tajwid, mempelajari naghom, melakukan setoran bacaan, serta memantau progres belajar dalam satu aplikasi.

> Status: **aktif dalam pengembangan** — beberapa fitur masih menggunakan data placeholder/in-memory dan dapat berubah selama proses development.

---

## ✨ Fitur Utama

### 🏠 Home
Dashboard utama untuk mengakses fitur belajar dengan cepat, termasuk:
- Greeting dan profil pengguna
- Progress belajar
- Jadwal hari ini
- Kustomisasi modul jadwal
- Lanjutkan belajar
- Akses ke fitur belajar dan setoran
- Ringkasan progres

### 📚 Learning / Alur Belajar
Alur pembelajaran utama terdiri dari:
1. **Tahsin**
2. **Tajwid**
3. **Naghom Qur'an**
4. **Setoran Bacaan Tahsin**

Setiap tahap memiliki halaman dan materi pembelajaran tersendiri.

### 🔤 Tahsin
Materi tahsin yang tersedia di project:
- Huruf Hijaiyah
- Tanda Baca
- Makharijul Huruf
- Tajwid
- Gharib

### 🎵 Naghom Qur'an
Modul pengenalan maqom naghom dengan halaman pelajaran khusus.

### 🎙️ Setoran Bacaan
Pengguna dapat:
- Merekam bacaan
- Menghentikan rekaman
- Membatalkan rekaman
- Mengulang rekaman
- Memutar hasil rekaman
- Memutar audio referensi
- Memutar audio dari URL
- Menyimpan hasil pemeriksaan ke riwayat setoran

Struktur feedback AI sudah disiapkan melalui model `AIFeedback`, termasuk skor dan detail kesalahan.

### 📖 Murajaah / Al-Qur'an
Tersedia halaman Al-Qur'an dan alur untuk melanjutkan murajaah.

### 🕌 Jadwal Sholat
Tersedia halaman jadwal sholat dan modul jadwal yang dapat dikustomisasi pengguna.

### 📊 Riwayat & Progres Setoran
`SetoranHistoryService` menyediakan:
- Total setoran
- Rata-rata skor
- Jumlah materi/label yang dianggap dikuasai
- Top 5 kesalahan yang paling sering muncul

### 🌙 Tema
Aplikasi mendukung:
- Terang
- Gelap
- Ikuti Sistem

Pilihan tema disimpan menggunakan `SharedPreferences`.

### 🔐 Autentikasi
Project sudah memiliki `AuthService` dan integrasi Firebase initialization. Flow aplikasi mencakup:
- Splash
- Onboarding
- Login
- Home

---

## 🎨 Design System

Branding utama Smart Tilawah menggunakan kombinasi **Navy + Orange/Gold**.

| Token | Warna |
|---|---|
| Primary Navy | `#132B4A` |
| Dark Navy | `#0D1B2A` |
| Accent Orange/Gold | `#F59E0B` |
| Secondary Gold | `#FCD34D` |
| Background | `#F3F4F6` |
| Card | `#FFFFFF` |

Typography menggunakan **Plus Jakarta Sans** melalui `google_fonts`.

Project juga memiliki komponen UI reusable seperti:
- `AppButton`
- `AppCard`
- `AppChip`
- `AppBadge`
- `AppProgress`
- `AppListItem`
- `AppStateBanner`
- `AppDialog`
- `AppIllustration`
- `UiKit`

---

## 🧱 Struktur Project

```text
lib/
├── main.dart
│
├── models/
│   ├── tahsin_model.dart
│   ├── naghom_model.dart
│   ├── setoran_model.dart
│   └── schedule_module.dart
│
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── learning_screen.dart
│   ├── quran_screen.dart
│   ├── prayer_times_screen.dart
│   ├── profile_screen.dart
│   ├── settings_screen.dart
│   ├── notification_screen.dart
│   ├── help_screen.dart
│   ├── privacy_policy_screen.dart
│   ├── tahsin_learning_screen.dart
│   ├── tajwid_learning_screen.dart
│   ├── naghom_learning_screen.dart
│   ├── setoran_bacaan_screen.dart
│   ├── setoran_history_screen.dart
│   │
│   ├── tahsin_lessons/
│   │   ├── hijaiyah_lesson.dart
│   │   ├── tanda_baca_lesson.dart
│   │   ├── makhraj_lesson.dart
│   │   ├── tajwid_lesson.dart
│   │   └── gharib_lesson.dart
│   │
│   └── naghom_lessons/
│       └── maqom_lesson.dart
│
├── services/
│   ├── auth_service.dart
│   ├── audio_service.dart
│   ├── schedule_service.dart
│   ├── setoran_history_service.dart
│   └── theme_service.dart
│
├── widgets/
│   ├── prayer_time_widget.dart
│   ├── islamic_decor.dart
│   ├── feature_card.dart
│   ├── audio_practice_panel.dart
│   ├── progress_card.dart
│   ├── learning_cards.dart
│   │
│   └── ui/
│       ├── ui_kit.dart
│       ├── app_button.dart
│       ├── app_card.dart
│       ├── app_chip.dart
│       ├── app_badge.dart
│       ├── app_progress.dart
│       ├── app_list_item.dart
│       ├── app_state_banner.dart
│       ├── app_dialogs.dart
│       └── app_illustration.dart
│
└── utils/
    ├── theme.dart
    ├── app_colors.dart
    ├── constants.dart
    └── schedule_modules.dart
```

---

## 🧭 Routing

Aplikasi menggunakan **GetX** untuk navigation dan dependency management.

Route utama:

```text
/                  Splash
/onboarding        Onboarding
/login             Login
/home              Home
/quran             Al-Qur'an
/sholat            Jadwal Sholat
/profil            Profil
/pengaturan        Pengaturan
/notifikasi        Notifikasi
```

Route pembelajaran:

```text
/tahsin
/tahsin/hijaiyah
/tahsin/tanda-baca
/tahsin/makhraj
/tahsin/tajwid
/tahsin/gharib

/tajwid
/naghom

/setoran
/riwayat-setoran
```

Tersedia juga route development:

```text
/ui-kit
```

untuk melihat komponen UI Kit.

---

## ⚙️ Arsitektur Service

### `AuthService`
Menangani state dan proses autentikasi pengguna.

### `AudioService`
Menangani:
- Recording
- Playback file lokal
- Playback asset
- Playback URL
- Timer recording
- Status recording/playback

### `ScheduleService`
Menyimpan modul yang aktif di bagian **Jadwal Hari Ini**.

Preferensi disimpan secara lokal menggunakan `SharedPreferences`.

### `SetoranHistoryService`
Menyimpan hasil setoran selama aplikasi berjalan dan menyediakan statistik:
- History
- Total setoran
- Average score
- Mastered count
- Top mistakes

> Saat ini history setoran masih **in-memory**, sehingga dapat hilang ketika aplikasi di-kill. Kontrak service sudah dibuat agar nantinya dapat dipindahkan ke database/local persistence/backend.

### `ThemeService`
Menyimpan dan menerapkan pilihan:
- Light
- Dark
- System

---

## 🔥 Firebase

`main.dart` melakukan initialization Firebase:

```dart
await Firebase.initializeApp();
```

Jika Firebase belum tersedia/konfigurasinya belum lengkap, aplikasi menangani kegagalan initialization agar proses development tetap dapat dilanjutkan.

Untuk build Android yang menggunakan Google/Firebase service, pastikan konfigurasi Firebase Android seperti `google-services.json` tersedia sesuai environment project.

---

## 🎙️ Audio Practice

`AudioService` menggunakan recorder dan player untuk kebutuhan latihan bacaan.

Flow dasar:

```text
User mulai latihan
       ↓
Record audio
       ↓
Stop
       ↓
Validasi durasi
       ↓
Simpan recording
       ↓
Periksa / feedback
       ↓
Masuk riwayat setoran
```

Recording yang terlalu pendek akan ditolak berdasarkan konfigurasi di `AppConstants`.

---

## 🛠️ Development

Pastikan Flutter dan Android toolchain sudah terpasang.

Cek environment:

```bash
flutter doctor
```

Ambil dependency:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

Build APK debug:

```bash
flutter build apk --debug
```

Build APK release:

```bash
flutter build apk --release
```

---

## 🧪 Development Checklist

Sebelum release, pastikan minimal bagian berikut sudah diuji:

- [ ] Splash → onboarding/login berjalan
- [ ] Login/authentication
- [ ] Home
- [ ] Bottom navigation
- [ ] Tahsin
- [ ] Tajwid
- [ ] Naghom
- [ ] Audio recording
- [ ] Audio playback
- [ ] Setoran bacaan
- [ ] Riwayat setoran
- [ ] Jadwal sholat
- [ ] Kustomisasi jadwal
- [ ] Dark mode
- [ ] Settings
- [ ] Notification
- [ ] Profile
- [ ] Navigasi kembali Android
- [ ] Layout pada HP kecil dan besar
- [ ] Release build

---

## 🚧 Status Pengembangan

Project ini masih aktif dikembangkan.

Beberapa bagian yang secara eksplisit masih bersifat sementara di source saat ini antara lain:

- Tracking waktu belajar harian masih menggunakan placeholder.
- Riwayat setoran masih disimpan di memory (`RxList`).
- Backend/database persistence belum menjadi sumber penyimpanan utama untuk riwayat setoran.
- Beberapa data progres masih dapat menggunakan nilai awal/placeholder.
- Feedback AI sudah memiliki struktur model dan flow UI, tetapi integrasi AI production masih dapat dikembangkan lebih lanjut.
- Beberapa fitur UI masih memiliki halaman atau komponen yang sedang dipoles.

Jangan menganggap placeholder sebagai data production.

---

## 📌 Prinsip Pengembangan

Saat mengembangkan Smart Tilawah:

1. **Pertahankan logic existing** ketika melakukan perubahan UI.
2. Gunakan komponen reusable dari `widgets/ui`.
3. Gunakan token warna dari `AppTheme` dan `AppColors`, bukan warna hardcoded jika token sudah tersedia.
4. Pastikan layout responsif terhadap ukuran layar Android.
5. Hindari `RenderFlex overflow`.
6. Jangan merusak routing GetX yang sudah tersedia.
7. Pisahkan UI, service, model, dan utility sesuai struktur project.
8. Fitur yang masih placeholder harus tetap diberi tanda sebelum dianggap production-ready.

---

## 📱 Target Aplikasi

Smart Tilawah diarahkan menjadi aplikasi belajar Al-Qur'an yang menggabungkan:

```text
Belajar
   ├── Tahsin
   ├── Tajwid
   └── Naghom
        ↓
Latihan
   ├── Audio Practice
   ├── Murajaah
   └── Setoran Bacaan
        ↓
Evaluasi
   ├── Feedback
   ├── Score
   ├── Riwayat
   └── Progress
        ↓
Kebiasaan
   ├── Jadwal
   ├── Target
   └── Tracking belajar
```

---

## 📄 License

Tambahkan license project sesuai kebutuhan sebelum aplikasi didistribusikan secara publik.

---

**Smart Tilawah**  
*Belajar. Berlatih. Istiqamah.*

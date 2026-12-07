# Course Data Manager (Course Explorer v2 + REST API & Supabase)

Aplikasi Flutter untuk **Worksheet Pertemuan 6 & 7** (*State Management, Mobile Application Architecture, RESTful API, Backend Services & Database Integration*).

- **Nama**: Komang Kynan Tristan Amandio
- **NIM**: 2415051040
- **Backend Aktif**: Supabase PostgreSQL (`https://mhhamgkrfnbeqfbmgkuu.supabase.co`)
- **REST API Latihan (Tahap 1–9)**: `https://jsonplaceholder.typicode.com/posts`

## Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK (`>=3.13`) sudah terpasang.
2. Jalankan instalasi dependency:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi (misal pada Chrome Web atau emulator):
   ```bash
   flutter run -d chrome
   ```

## Arsitektur & Arah Dependency

```text
Screens / Widgets  -->  CourseProvider  -->  CourseRepository  -->  CourseDataSource  -->  Supabase / REST API
```

| Folder | Tanggung Jawab |
|---|---|
| `lib/config/` | Konfigurasi URL & Publishable/Anon Key client (tanpa `service_role` key). |
| `lib/models/` | Model `Course` (`id`, `code`, `title`, `credits`, `status`, `fromJson`, `toJson`). |
| `lib/services/` | Kontrak `CourseDataSource`, `CourseApiService` (REST `http`), dan `CourseSupabaseService` (CRUD PostgreSQL). |
| `lib/repositories/` | `CourseRepository` sebagai abstraksi akses data antara Provider dan DataSource. |
| `lib/providers/` | `CourseProvider` (`ChangeNotifier`) mengelola `courses`, `favorites`, `isLoading`, `isSaving`, `error`. |
| `lib/screens/` | `ResponsiveShell`, `CourseListPage`, `CourseDetailPage`, `CourseFormPage`, `FavoritesPage`. |
| `lib/widgets/` | `CourseCard` dan `ErrorView` reusable. |

## Catatan Keamanan

- Tidak ada `service_role` / `sb_secret_` key atau password di dalam repository.
- Switching data source REST API ↔ Supabase dilakukan pada satu baris di `lib/main.dart`.

# Course Explorer v2 — State Management & Mobile App Architecture

Aplikasi Flutter untuk **Worksheet Pertemuan 6** (*State Management & Mobile Application Architecture*).

- **Nama**: Komang Kynan Tristan Amandio
- **NIM**: 2415051040

## Arah Dependency (Dependency Direction)

```text
Screen / Widget  -->  Provider  -->  Repository  -->  Service / Data Source  -->  JSON Asset
```

## Tanggung Jawab Setiap Folder (`lib/`)

| Folder | Tanggung Jawab |
|---|---|
| `lib/models/` | Representasi data terstruktur (`Course`) dan parsing JSON (`Course.fromJson`). |
| `lib/services/` | Detail teknis akses sumber data (`rootBundle.loadString`, `jsonDecode`). Tidak berisi UI/Widget. |
| `lib/repositories/` | Lapisan abstraksi data antara `Provider` dan `Service`. |
| `lib/providers/` | Mengelola shared state (`favorites`), async state (`isLoading`, `error`, `courses`), serta memanggil `notifyListeners()`. Tidak menyimpan `BuildContext`. |
| `lib/screens/` | Halaman UI (`HomePage`, `CoursesPage`, `FavoritesPage`, `CourseDetailPage`) yang membaca/mengubah state melalui Provider. |
| `lib/widgets/` | Komponen UI reusable (`CourseCard`) tanpa akses langsung ke data source. |

## Hasil Audit Arsitektur

- `screens/` dan `widgets/` tidak memanggil `rootBundle` maupun `jsonDecode`.
- `services/` tidak mengimpor `material.dart` atau widget Flutter.
- `providers/` tidak menyimpan `BuildContext` sebagai state.

## Verifikasi Akhir (Tahap 17)

- Seluruh tahapan 0–17 telah diimplementasikan dan di-commit secara bertahap.
- `flutter analyze` berjalan bersih tanpa error (`No issues found!`).
- Repository siap di-push ke `https://github.com/KynanGanteng123/flutter_application_2_kynan.git`.

## Dokumentasi REST Endpoint (Pertemuan 7 — Tahap 1)

- **Endpoint**: `https://jsonplaceholder.typicode.com/posts`
- **HTTP Method**: `GET`
- **Status Code**: `200 OK`
- **Resource**: `/posts` (daftar resource JSON array)
- **Field JSON yang ditemukan**: `userId` (int), `id` (int), `title` (string), `body` (string)



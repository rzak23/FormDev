# formdev

FormDev tools by developer, migrasi dari base electron ke flutter

# Build

### Windows

Jalankan perintah berikut
```
dart run msix:create
```

### Linux

Butuh dependensi build Flutter Linux:
```
sudo apt-get install clang cmake ninja-build pkg-config libgtk-3-dev liblzma-dev
```

Build release:
```
fvm flutter pub get
fvm flutter build linux --release
```
Hasil bundle ada di `build/linux/x64/release/bundle`.

### Linux (snap)

Build snap secara lokal (butuh `snapcraft`):
```
fvm flutter build linux --release
snapcraft pack --destructive-mode
```
File `.snap` akan dibuat di root proyek. Versi snap diambil dari `snap/snapcraft.yaml` (otomatis disesuaikan dengan `pubspec.yaml` saat rilis lewat CI).

Install hasil build:
```
sudo snap install --dangerous ./formdev_*.snap
```

## Rilis Snap Otomatis

Workflow `.github/workflows/release-snap.yml` jalan saat GitHub Release dipublish
(`release: published`) dan bisa juga dijalankan manual lewat tab Actions.

Secret yang perlu diatur di repository GitHub:

- `GH_PAT` — Personal Access Token dengan akses baca ke repo private dependency
  (`rzak23/markdown_editor_pro`). Kalau dependency sudah public, secret ini boleh dikosongkan.
- `SNAPCRAFT_STORE_CREDENTIALS` — hasil dari `snapcraft export-login --snaps=formdev --channels=stable -`
  (login dulu dengan `snapcraft login` di akun publisher Snap Store).

Workflow akan build bundle Linux, mem-paket ke snap, dan mengunggahnya ke channel `stable`.

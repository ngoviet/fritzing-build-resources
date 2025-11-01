# Danh sách Scripts Build Fritzing

## 📜 Scripts chính (quan trọng nhất)

### 1. `rebuild_fritzing_clipper.bat` ⭐
**Mục đích:** Build Fritzing từ source code

**Chức năng:**
- Setup Visual Studio environment
- Tìm Qt tự động (6.5.3-6.5.10, msvc2022 hoặc msvc2019)
- Clean build cũ
- Chạy qmake với CLIPPER1 path
- Build release với nmake

**Sử dụng:**
```cmd
.\rebuild_fritzing_clipper.bat
```

**Kết quả:** `D:\fritzing\release64\Fritzing.exe`

---

### 2. `deploy_fritzing.bat` ⭐
**Mục đích:** Deploy Fritzing với đầy đủ dependencies

**Chức năng:**
- Copy Fritzing.exe vào deploy folder
- Chạy windeployqt để copy Qt DLLs và plugins
- Copy dependencies (git2, quazip, zlib, Qt6Core5Compat)
- Copy resources (translations, sketches, help, resources)

**Sử dụng:**
```cmd
.\deploy_fritzing.bat
```

**Kết quả:** `D:\fritzing\release64\deploy\` (đầy đủ để chạy)

---

### 3. `rebuild_package_complete.bat` ⭐
**Mục đích:** Tạo package portable hoàn chỉnh

**Chức năng:**
- Xóa package và ZIP cũ
- Copy tất cả từ deploy
- Copy fritzing-parts
- Copy resources/bins
- Verify các components
- Tạo ZIP archive

**Sử dụng:**
```cmd
.\rebuild_package_complete.bat
```

**Kết quả:** `D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip`

---

### 4. `rebuild_clipper_md.bat`
**Mục đích:** Rebuild Clipper library với /MD runtime

**Khi nào dùng:**
- Gặp lỗi LNK2038/LNK2005 Runtime Library Mismatch
- Clipper đã build với /MT cần rebuild với /MD

**Sử dụng:**
```cmd
.\rebuild_clipper_md.bat
```

**Kết quả:** `D:\fritzing\Clipper1-6.4.2\lib\polyclipping.lib` (với /MD)

---

## 🔧 Scripts hỗ trợ

### 5. `test_fritzing.bat`
**Mục đích:** Test deployment và chạy thử Fritzing

**Chức năng:**
- Kiểm tra các DLL quan trọng
- Copy DLL thiếu nếu cần
- Chạy Fritzing để test

**Sử dụng:**
```cmd
.\test_fritzing.bat
```

---

### 6. `fix_deploy_dlls.bat`
**Mục đích:** Fix các DLL bị thiếu trong deploy

**Khi nào dùng:**
- Sau khi deploy mà vẫn thiếu DLL
- Copy DLL thủ công vào deploy folder

**Sử dụng:**
```cmd
.\fix_deploy_dlls.bat
```

---

### 7. `fix_package_parts.bat`
**Mục đích:** Thêm fritzing-parts vào package

**Khi nào dùng:**
- Package thiếu fritzing-parts
- Cần cập nhật fritzing-parts trong package

**Sử dụng:**
```cmd
.\fix_package_parts.bat
```

---

## 📦 Scripts setup (đã sử dụng xong)

### 8. `package_fritzing.bat`
**Mục đích:** Package script ban đầu (đã thay thế bởi rebuild_package_complete.bat)

### 9. `build_windows11.bat`
**Mục đích:** Build script tổng thể (có thể dùng cho reference)

### 10. `build_simple.bat`
**Mục đích:** Build script đơn giản (đã thay thế)

### 11. `setup_boost_fixed.bat`
**Mục đích:** Setup Boost script (đã hoàn thành)

---

## 🔄 Workflow khuyến nghị

### Build mới từ đầu:
```cmd
1. .\rebuild_clipper_md.bat          (nếu cần rebuild Clipper)
2. .\rebuild_fritzing_clipper.bat    (build Fritzing)
3. .\deploy_fritzing.bat              (deploy)
4. .\rebuild_package_complete.bat     (package)
```

### Update code và rebuild:
```cmd
git pull
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

### Fix lỗi DLL:
```cmd
.\deploy_fritzing.bat              (re-deploy)
.\fix_deploy_dlls.bat              (fix DLL thiếu)
.\test_fritzing.bat                (test)
```

### Fix package:
```cmd
.\fix_package_parts.bat            (thêm parts)
.\rebuild_package_complete.bat     (rebuild package)
```

---

## 📝 Ghi chú

- **Scripts có ⭐** là scripts quan trọng nhất, nên giữ lại
- Scripts khác có thể xóa nếu không dùng
- Tất cả scripts đều chạy từ thư mục `fritzing-app`
- Scripts tự động tìm Qt và setup environment

---

## 🛠️ Customize scripts

Các scripts có thể chỉnh sửa để:
- Thay đổi đường dẫn dependencies
- Thêm/bớt steps
- Tùy chỉnh package name
- Thêm verification steps

**Lưu ý:** Backup scripts trước khi chỉnh sửa!


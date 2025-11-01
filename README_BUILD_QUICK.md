# Quick Build Guide - Fritzing Windows

## 🚀 Build nhanh (khi đã setup đầy đủ)

```cmd
cd D:\fritzing\fritzing-app
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

**Kết quả:** `D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip`

---

## 📋 Checklist Dependencies

Trước khi build, đảm bảo có:

- [x] Visual Studio 2022 Build Tools
- [x] Qt 6.5.3 (msvc2019_64 hoặc msvc2022_64)
- [x] CMake (trong PATH)
- [x] Git
- [x] Boost 1.89.0 tại `D:\fritzing\boost_1_89_0`
- [x] libgit2 built tại `D:\fritzing\libgit2\build64\Release`
- [x] QuaZIP tại `D:\fritzing\quazip-6.5.3-1.4intuisphere`
- [x] Clipper1 built với /MD tại `D:\fritzing\Clipper1-6.4.2`
- [x] ngspice stub tại `D:\fritzing\ngspice-42`
- [x] svgpp tại `D:\fritzing\svgpp-1.3.1`
- [x] fritzing-parts tại `D:\fritzing\fritzing-parts`

---

## 🔄 Update từ GitHub

```cmd
cd D:\fritzing\fritzing-app
git pull
cd ..\fritzing-parts
git pull
cd ..\fritzing-app
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

---

## ⚠️ Lỗi thường gặp

**LNK2038/LNK2005:** Rebuild Clipper với `/MD`
```cmd
.\rebuild_clipper_md.bat
```

**Missing DLL:** Chạy lại deploy
```cmd
.\deploy_fritzing.bat
```

**Missing parts:** Copy fritzing-parts vào package

---

## 📖 Chi tiết đầy đủ

Xem file: **`HUONG_DAN_BUILD_FRITZING.md`**


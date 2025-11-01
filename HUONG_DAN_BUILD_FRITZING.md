# Hướng dẫn Build Fritzing từ Source Code - Windows 11

## Mục lục
1. [Yêu cầu hệ thống](#yêu-cầu-hệ-thống)
2. [Cài đặt Dependencies](#cài-đặt-dependencies)
3. [Tải Source Code](#tải-source-code)
4. [Build Dependencies](#build-dependencies)
5. [Build Fritzing](#build-fritzing)
6. [Deploy và Package](#deploy-và-package)
7. [Troubleshooting](#troubleshooting)

---

## Yêu cầu hệ thống

- **Windows 11** (64-bit) hoặc Windows 10 64-bit
- **RAM:** Tối thiểu 8GB (khuyến nghị 16GB)
- **Dung lượng ổ cứng:** Ít nhất 20GB trống
- **Kết nối Internet:** Để tải dependencies và source code

---

## Cài đặt Dependencies

### 1. Visual Studio 2022 Build Tools

**Link:** https://visualstudio.microsoft.com/downloads/

1. Tải **"Build Tools for Visual Studio 2022"**
2. Chạy installer và chọn:
   - ✅ **Desktop development with C++**
   - ✅ **Windows 10/11 SDK** (phiên bản mới nhất)
   - ✅ **C++ CMake tools for Windows**

### 2. Qt 6.5.3 hoặc 6.5.4-6.5.10

**Link:** https://www.qt.io/download-qt-installer

1. Tải Qt Online Installer
2. Tạo tài khoản Qt (miễn phí)
3. Chọn **Custom installation**
4. Cài đặt:
   - ✅ **Qt 6.5.3** (hoặc 6.5.4-6.5.10)
   - ✅ **MSVC 2019 64-bit** (tương thích với MSVC 2022)
   - ✅ **Qt 5 Compatibility Module**
   - ✅ **Qt Debug Information Files**
5. **Vị trí cài đặt mặc định:** `C:\Qt\6.5.3\msvc2019_64`

**Lưu ý:** Nếu không có msvc2022_64, dùng msvc2019_64 (tương thích hoàn toàn)

### 3. CMake

**Link:** https://cmake.org/download/

1. Tải **"Windows x64 Installer"**
2. **Quan trọng:** Tick ✅ **"Add CMake to system PATH"**
3. Cài đặt

### 4. Git

**Link:** https://git-scm.com/download/win

1. Tải và cài đặt với thiết lập mặc định

### 5. 7-Zip (tùy chọn, để giải nén)

**Link:** https://www.7-zip.org/download.html

---

## Tải Source Code

### 1. Tạo thư mục làm việc

```cmd
mkdir D:\fritzing
cd D:\fritzing
```

### 2. Clone Fritzing source code

```cmd
git clone https://github.com/fritzing/fritzing-app.git
cd fritzing-app
```

**Lưu ý:** Nếu có code mới từ GitHub, vào thư mục và chạy:
```cmd
cd D:\fritzing\fritzing-app
git pull
```

### 3. Clone fritzing-parts repository

```cmd
cd D:\fritzing
git clone https://github.com/fritzing/fritzing-parts.git
```

---

## Build Dependencies

### 1. Boost 1.89.0

**Tải:** https://www.boost.org/users/download/

1. Tải **boost_1_89_0.zip** (khoảng 200MB)
2. Giải nén vào: `D:\fritzing\boost_1_89_0`
3. **Sửa file:** `fritzing-app\pri\boostdetect.pri`
   - Tìm dòng: `BOOSTS = 85`
   - Sửa thành: `BOOSTS = 89 85`

### 2. libgit2

```cmd
cd D:\fritzing
git clone https://github.com/libgit2/libgit2.git
cd libgit2
git checkout v1.6.4

REM Tạo thư mục build
mkdir build64
cd build64

REM Build với CMake
cmake .. -DCMAKE_BUILD_TYPE=Release -DBUILD_SHARED_LIBS=ON -DCMAKE_INSTALL_PREFIX=../install64 -A x64

REM Build với Visual Studio
cmake --build . --config Release
```

Kết quả: `D:\fritzing\libgit2\build64\Release\git2.dll`

### 3. QuaZIP

```cmd
cd D:\fritzing
git clone https://github.com/stachenov/quazip.git quazip-src
cd quazip-src
git checkout v1.4

REM Tạo thư mục build
mkdir build
cd build

REM Build với CMake và Qt
cmake .. -DCMAKE_BUILD_TYPE=Release -DCMAKE_PREFIX_PATH=C:\Qt\6.5.3\msvc2019_64 -A x64
cmake --build . --config Release

REM Copy kết quả
mkdir D:\fritzing\quazip-6.5.3-1.4intuisphere
mkdir D:\fritzing\quazip-6.5.3-1.4intuisphere\lib
mkdir D:\fritzing\quazip-6.5.3-1.4intuisphere\bin
copy Release\quazip1-qt6.dll D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\
copy Release\quazip1-qt6.lib D:\fritzing\quazip-6.5.3-1.4intuisphere\lib\
```

### 4. Clipper1 6.4.2

**Tải:** Từ SourceForge: https://sourceforge.net/projects/polyclipping/files/

1. Tải `clipper_ver6.4.2.zip`
2. Giải nén vào `D:\Setup\clipper_ver6.4.2` (hoặc bất kỳ đâu)
3. **QUAN TRỌNG:** Rebuild với `/MD` runtime:

Chạy script `rebuild_clipper_md.bat` (đã có sẵn trong repo):
```cmd
cd D:\fritzing\fritzing-app
.\rebuild_clipper_md.bat
```

Hoặc thủ công:
```cmd
REM Mở x64 Native Tools Command Prompt
call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64

REM Tìm clipper.cpp và clipper.hpp
cd D:\Setup\clipper_ver6.4.2\cpp

REM Compile với /MD /Zl
cl /nologo /c /O2 /EHsc /MD /Zl clipper.cpp /I ..\include

REM Tạo library
lib /nologo /OUT:polyclipping.lib clipper.obj

REM Copy vào vị trí Fritzing
mkdir D:\fritzing\Clipper1-6.4.2\lib
mkdir D:\fritzing\Clipper1-6.4.2\include\polyclipping
copy polyclipping.lib D:\fritzing\Clipper1-6.4.2\lib\
copy ..\include\clipper.hpp D:\fritzing\Clipper1-6.4.2\include\polyclipping\
```

**LƯU Ý QUAN TRỌNG:** Phải build với `/MD` (dynamic runtime), không phải `/MT` (static runtime)!

### 5. ngspice (Stub)

Fritzing cần ngspice nhưng chỉ cần header stub:

```cmd
mkdir D:\fritzing\ngspice-42
mkdir D:\fritzing\ngspice-42\include
mkdir D:\fritzing\ngspice-42\include\ngspice
```

Tạo file `D:\fritzing\ngspice-42\include\ngspice\sharedspice.h`:
```cpp
#ifndef SHAREDSPICE_H
#define SHAREDSPICE_H
#ifdef __cplusplus
extern "C" {
#endif

typedef struct vector_info { int v_length; double* v_realdata; } vector_info;
typedef void* pvecvaluesall;
typedef void* pvecinfoall;

int ngSpice_Command(char* cmd);
int ngSpice_Init(void* SendChar, void* SendStat, void* ControlledExit, void* SendData, void* SendInitData, void* BGThreadRunning, void* userData);
int ngSpice_Circ(char** circarray);
vector_info* ngGet_Vec_Info(char* vecname);

#ifdef __cplusplus
}
#endif
#endif
```

### 6. svgpp

```cmd
cd D:\fritzing
git clone https://github.com/svgpp/svgpp.git svgpp-1.3.1
cd svgpp-1.3.1
git checkout boost-1.89-compat
```

### 7. zlib

```cmd
cd D:\fritzing
git clone https://github.com/madler/zlib.git
cd zlib
```

Build với Visual Studio hoặc dùng pre-built từ đâu đó. Chỉ cần `zlib1.dll`.

---

## Build Fritzing

### Bước 1: Chuẩn bị môi trường

**Mở x64 Native Tools Command Prompt:**
- Start Menu → Visual Studio 2022 → x64 Native Tools Command Prompt
- HOẶC chạy script để setup tự động

### Bước 2: Setup Qt PATH

Script tự động tìm Qt, hoặc set thủ công:

```cmd
set PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%
set QTDIR=C:\Qt\6.5.3\msvc2019_64
```

### Bước 3: Build với script

```cmd
cd D:\fritzing\fritzing-app
.\rebuild_fritzing_clipper.bat
```

**Script này sẽ:**
1. Setup Visual Studio environment
2. Tìm Qt tự động
3. Clean build cũ
4. Chạy qmake với CLIPPER1 path
5. Build release với nmake

### Bước 4: Kiểm tra kết quả

Sau khi build xong, kiểm tra:
```cmd
dir D:\fritzing\release64\Fritzing.exe
```

File `Fritzing.exe` (khoảng 8-9 MB) sẽ ở `D:\fritzing\release64\`

---

## Deploy và Package

### Bước 1: Deploy với windeployqt

```cmd
cd D:\fritzing\fritzing-app
.\deploy_fritzing.bat
```

Script này sẽ:
- Copy Fritzing.exe vào `release64\deploy`
- Chạy windeployqt để copy Qt DLLs và plugins
- Copy dependencies (git2, quazip, zlib)
- Copy resources (bins, sketches, help, translations)
- Copy fritzing-parts

### Bước 2: Tạo Package

```cmd
cd D:\fritzing\fritzing-app
.\rebuild_package_complete.bat
```

Script này sẽ:
- Xóa package cũ nếu có
- Copy tất cả từ deploy
- Verify các components quan trọng
- Tạo ZIP archive: `Fritzing-1.0.6-Windows-x64.zip`

**Hoặc thủ công:**
```cmd
cd D:\fritzing\release64
if exist package rmdir /s /q package
mkdir package
xcopy /E /I /Q deploy\* package\
xcopy /E /I /Q ..\fritzing-parts package\fritzing-parts\ /EXCLUDE:exclude.txt
if exist package\fritzing-parts\.git rmdir /s /q package\fritzing-parts\.git
Compress-Archive -Path package\* -DestinationPath Fritzing-1.0.6-Windows-x64.zip -Force
```

### Bước 3: Test Package

1. Giải nén ZIP vào thư mục test
2. Chạy `Fritzing.exe`
3. Kiểm tra xem có lỗi DLL không
4. Test các chức năng cơ bản

---

## Troubleshooting

### Lỗi: "qmake not found"
**Giải pháp:**
- Thêm Qt bin vào PATH: `set PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%`
- Hoặc set QTDIR: `set QTDIR=C:\Qt\6.5.3\msvc2019_64`

### Lỗi: "cl not found"
**Giải pháp:**
- Mở Visual Studio Developer Command Prompt
- Hoặc chạy: `call "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat" x64`

### Lỗi: "cmake not found"
**Giải pháp:**
- Thêm CMake vào PATH: `set PATH=C:\Program Files\CMake\bin;%PATH%`
- Hoặc restart Command Prompt sau khi cài CMake

### Lỗi: LNK2038 / LNK2005 Runtime Library Mismatch
**Nguyên nhân:** Clipper library được build với `/MT` (static) trong khi Fritzing dùng `/MD` (dynamic)

**Giải pháp:**
- Rebuild Clipper với `/MD /Zl` flags
- Xem mục [Build Clipper1](#4-clipper1-642) ở trên

### Lỗi: "Qt6XXX.dll not found" khi chạy
**Giải pháp:**
- Chạy lại `deploy_fritzing.bat`
- Đảm bảo windeployqt đã copy tất cả Qt DLLs
- Kiểm tra trong `release64\deploy\` có đầy đủ Qt DLLs

### Lỗi: "quazip1-qt6.dll not found"
**Giải pháp:**
- Copy từ `D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\quazip1-qt6.dll` vào `release64\deploy\`

### Lỗi: "Unable to find parts git repository"
**Giải pháp:**
- Copy `fritzing-parts` vào package: `xcopy /E /I /Q ..\fritzing-parts package\fritzing-parts\`
- Xóa `.git` folder trong fritzing-parts để giảm kích thước

### Lỗi: "Cannot read file /bins/core.fzb"
**Giải pháp:**
- Đảm bảo `resources\bins` đã được copy vào package
- File `core.fzb` có thể được Fritzing tự tạo, không nhất thiết phải có trong source

---

## Cấu trúc thư mục cuối cùng

```
D:\fritzing\
├── fritzing-app\          (Source code)
├── fritzing-parts\         (Parts repository)
├── boost_1_89_0\           (Boost library)
├── libgit2\                (libgit2 source và build)
├── quazip-6.5.3-1.4intuisphere\  (QuaZIP)
├── Clipper1-6.4.2\         (Clipper library)
├── ngspice-42\             (ngspice stub)
├── svgpp-1.3.1\            (svgpp)
├── zlib\                   (zlib)
└── release64\
    ├── Fritzing.exe        (Build output)
    ├── deploy\             (Deploy directory)
    ├── package\            (Package directory)
    └── Fritzing-1.0.6-Windows-x64.zip  (Final package)
```

---

## Quick Reference - Scripts

### Build Fritzing
```cmd
.\rebuild_fritzing_clipper.bat
```

### Rebuild Clipper (nếu cần)
```cmd
.\rebuild_clipper_md.bat
```

### Deploy
```cmd
.\deploy_fritzing.bat
```

### Package
```cmd
.\rebuild_package_complete.bat
```

### Test
```cmd
.\test_fritzing.bat
```

---

## Khi có code mới từ GitHub

### Cập nhật source code
```cmd
cd D:\fritzing\fritzing-app
git pull
```

### Cập nhật fritzing-parts (nếu cần)
```cmd
cd D:\fritzing\fritzing-parts
git pull
```

### Build lại
```cmd
cd D:\fritzing\fritzing-app
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

---

## Tips và Best Practices

1. **Luôn clean build khi có thay đổi lớn:**
   ```cmd
   nmake clean
   del .qmake.cache .qmake.stash Makefile*
   ```

2. **Kiểm tra dependencies trước khi build:**
   - Boost path đúng
   - libgit2 đã build
   - Clipper đã rebuild với /MD
   - Qt PATH đã set

3. **Test package trên máy khác:**
   - Giải nén ZIP
   - Chạy Fritzing.exe
   - Test các chức năng cơ bản

4. **Lưu script:**
   - Lưu tất cả scripts đã tạo để dùng lại
   - Có thể commit vào Git để chia sẻ

---

## Thông tin Build

- **Fritzing Version:** 1.0.6
- **Qt Version:** 6.5.3 (msvc2019_64)
- **Compiler:** MSVC 2022 (14.44)
- **Platform:** Windows x64
- **Build Date:** 2025-11-01

---

## Liên kết hữu ích

- **Fritzing Source:** https://github.com/fritzing/fritzing-app
- **Fritzing Parts:** https://github.com/fritzing/fritzing-parts
- **Qt Downloads:** https://www.qt.io/download
- **Visual Studio:** https://visualstudio.microsoft.com/
- **CMake:** https://cmake.org/

---

**Chúc bạn build thành công! 🎉**


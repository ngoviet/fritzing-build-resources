# Fritzing build resources

<!-- readme-axi type=ops -->

[English](README.md) · **Tiếng Việt**

Mã nguồn ứng dụng [Fritzing](https://fritzing.org) (1.0.6, nhánh `develop`) kèm những gì cần để build trên
Windows 11: các script batch build, deploy và đóng gói Fritzing bản portable bằng Visual Studio 2022 và Qt 6.5,
hướng dẫn build từng bước bằng tiếng Việt, và một dòng sửa để qmake tìm thấy Boost 1.89.

## Yêu cầu

- Windows 11 hoặc Windows 10 64-bit, RAM tối thiểu 8 GB (nên có 16 GB), ổ cứng trống ít nhất 20 GB.
- Visual Studio 2022 Build Tools (C++), Qt 6.5.3 đến 6.5.10 (`msvc2019_64` hoặc `msvc2022_64`), CMake và Git có trong `PATH`.
- Các thư viện sau, build sẵn đúng đường dẫn mà script dùng:

| Thư viện | Đường dẫn |
|---|---|
| Boost 1.89.0 | `D:\fritzing\boost_1_89_0` |
| libgit2 | `D:\fritzing\libgit2\build64\Release` |
| QuaZIP | `D:\fritzing\quazip-6.5.3-1.4intuisphere` |
| Clipper1 6.4.2, build với `/MD` | `D:\fritzing\Clipper1-6.4.2` |
| ngspice (header stub) | `D:\fritzing\ngspice-42` |
| svgpp 1.3.1 | `D:\fritzing\svgpp-1.3.1` |
| fritzing-parts | `D:\fritzing\fritzing-parts` |

Cách tải và build từng thứ: [HUONG_DAN_BUILD_FRITZING.md](HUONG_DAN_BUILD_FRITZING.md). Linux và macOS thì theo
[hướng dẫn cho nhà phát triển](https://github.com/fritzing/fritzing-app/wiki) của upstream.

## Cách dùng

Chạy script từ thư mục mã nguồn (`D:\fritzing\fritzing-app` trong các hướng dẫn). Script tự dựng môi trường
Visual Studio và tự tìm Qt.

```cmd
cd D:\fritzing\fritzing-app
.\rebuild_fritzing_clipper.bat
.\deploy_fritzing.bat
.\rebuild_package_complete.bat
```

Kết quả là `D:\fritzing\release64\Fritzing-1.0.6-Windows-x64.zip`, Fritzing bản portable có sẵn thư viện linh kiện.

| Script | Làm gì | Kết quả |
|---|---|---|
| `rebuild_fritzing_clipper.bat` | Dựng môi trường Visual Studio, tìm Qt (6.5.3 đến 6.5.10, msvc2022 hoặc msvc2019), xoá bản build cũ, chạy qmake với đường dẫn Clipper1 và build Release bằng nmake | `D:\fritzing\release64\Fritzing.exe` |
| `deploy_fritzing.bat` | Chép exe, chạy windeployqt lấy DLL và plugin Qt, thêm git2, quazip, zlib, Qt6Core5Compat, rồi chép translations, sketches, help, resources | `D:\fritzing\release64\deploy\` |
| `rebuild_package_complete.bat` | Dựng gói từ `deploy`, fritzing-parts và `resources\bins`, kiểm các thành phần rồi nén ZIP | `Fritzing-1.0.6-Windows-x64.zip` |
| `rebuild_clipper_md.bat` | Build lại Clipper1 với runtime `/MD` | `D:\fritzing\Clipper1-6.4.2\lib\polyclipping.lib` |
| `test_fritzing.bat` | Kiểm các DLL quan trọng, chép DLL thiếu rồi chạy thử Fritzing | — |
| `fix_deploy_dlls.bat` | Chép các DLL vẫn còn thiếu sau khi deploy | — |
| `fix_package_parts.bat` | Thêm hoặc cập nhật fritzing-parts trong gói | — |

Khi có mã mới: `git pull` ở đây và trong `fritzing-parts`, rồi chạy lại ba script chính. Chi tiết từng script:
[SCRIPTS_REFERENCE.md](SCRIPTS_REFERENCE.md); bản tóm tắt: [README_BUILD_QUICK.md](README_BUILD_QUICK.md).

## Xử lý sự cố

| Lỗi | Cách sửa |
|---|---|
| `qmake not found` | Thêm Qt vào `PATH` (`set PATH=C:\Qt\6.5.3\msvc2019_64\bin;%PATH%`) hoặc đặt `QTDIR` |
| `cl not found` | Mở Visual Studio Developer Command Prompt, hoặc gọi `vcvarsall.bat x64` của Build Tools |
| `cmake not found` | Thêm CMake vào `PATH`, hoặc mở Command Prompt mới sau khi cài |
| `LNK2038` / `LNK2005` lệch runtime library | Clipper build với `/MT` trong khi Fritzing dùng `/MD`: chạy `rebuild_clipper_md.bat` |
| `Qt6XXX.dll not found` khi chạy | Chạy lại `deploy_fritzing.bat`, rồi `fix_deploy_dlls.bat`; `release64\deploy\` phải có đủ DLL Qt |
| `quazip1-qt6.dll not found` | Chép từ `D:\fritzing\quazip-6.5.3-1.4intuisphere\bin\` vào `release64\deploy\` |
| `Unable to find parts git repository` | Chạy `fix_package_parts.bat`, hoặc chép `fritzing-parts` vào gói và xoá thư mục `.git` của nó |
| `Cannot read file /bins/core.fzb` | Kiểm `resources\bins` đã có trong gói; Fritzing cũng có thể tự tạo `core.fzb` |

## Cấu trúc dự án

Phần thêm ở repo này:

| Đường dẫn | Nội dung |
|---|---|
| `HUONG_DAN_BUILD_FRITZING.md` | Hướng dẫn build đầy đủ trên Windows 11: thư viện, build, deploy, đóng gói, lỗi |
| `README_BUILD_QUICK.md` | Build nhanh, danh sách thư viện cần có, lỗi hay gặp |
| `SCRIPTS_REFERENCE.md` | Từng script làm gì, khi nào chạy, thứ tự nên dùng |
| `*.bat` | Các script build, deploy, đóng gói, chạy thử và sửa lỗi ở trên |
| `pri/boostdetect.pri` | Tìm Boost 1.89 trước 1.85 |

Phần của Fritzing:

- **help**: tài liệu người dùng đi kèm ứng dụng.
- **parts**: không có trong repo này. Định nghĩa linh kiện (`.fzp`) và hình (`.svg`) nằm ở
  [fritzing-parts](https://github.com/fritzing/fritzing-parts).
- **pri**: định nghĩa submodule cho Qt.
- **resources**: tệp nhị phân và định nghĩa người dùng không nên đụng tới, như font, ảnh, linh kiện đặc biệt.
- **sketches**: mạch mẫu đi kèm ứng dụng.
- **src**: mã ứng dụng.
- **tools**: công cụ làm bản phát hành, chuyển đổi linh kiện và việc khác.
- **translations**: bản dịch giao diện.

## Về Fritzing

Fritzing là phần mềm thiết kế mạch điện tử (EDA) dễ bắt đầu, hợp với người tự làm và chơi điện tử. Fritzing có
khung nhìn "breadboard" giống thật và thư viện nhiều linh kiện thông dụng, giúp trao đổi về mạch dễ dàng và chuyển
mạch thành bản vẽ PCB sẵn sàng đặt sản xuất. Fritzing được người dùng Arduino và Raspberry Pi ưa chuộng và dùng rộng
rãi trong giáo dục và sáng tạo.

- Bản phát hành cho mọi nền tảng và hướng dẫn bắt đầu: [fritzing.org](https://fritzing.org).
- Lỗi của chính Fritzing báo ở [issue tracker](https://github.com/fritzing/fritzing-app/issues) hoặc
  [diễn đàn](https://forum.fritzing.org) của upstream; lỗi của các script Windows ở đây thì báo ở repo này.

Ứng dụng Fritzing từng do Friends-of-Fritzing e.V., một tổ chức phi lợi nhuận ở Berlin (Đức), duy trì. Dự án ra đời
từ một đề tài nghiên cứu do nhà nước tài trợ tại [Interaction Design Lab](http://idl.fh-potsdam.de) của
[Đại học Khoa học Ứng dụng Potsdam](http://fh-potsdam.de). Nhóm sáng lập gồm GS. Reto Wettach, André Knörig,
Jonathan Cohen và Stefan Hermann, cùng nhiều [người](http://fritzing.org/about/people/) đóng góp qua các năm. Từ
2019 dự án do Kjell Morgenstern duy trì, với sự hỗ trợ của Peter Van Epp, André Knörig và AISLER. Fritzing viết trên
nền tảng đa nền [Qt](https://www.qt.io).

<!-- support:start -->
## Ủng hộ dự án

<p align="center">
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/banner-v2.svg" width="560" alt="Built and maintained by one person in Việt Nam">
</p>

<p align="center">Một người Việt tự xây dựng và duy trì, miễn phí và mã nguồn mở. Sự ủng hộ của bạn giúp hỗ trợ thêm thiết bị, sửa lỗi nhanh hơn và ra bản mới đều đặn.</p>

<p align="center">
  <a href="https://buymeacoffee.com/ngoviet"><img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/btn-coffee.svg" height="56" alt="Buy me a coffee"></a>
  &nbsp;
  <a href="https://github.com/sponsors/ngoviet"><img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/btn-sponsors.svg" height="56" alt="GitHub Sponsors"></a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/vietqr-card.svg" width="300" alt="VietQR — MB Bank — NGO DUC VIET — 911051212">
  &nbsp;
  <img src="https://raw.githubusercontent.com/ngoviet/.github/main/assets/support/crypto-card.svg" width="300" alt="Crypto — BNB Smart Chain (BEP20) — 0xcbf0402b232cb24b4d998f09a4884f87b5f74750">
</p>

<p align="center"><b>Ví tiền mã hoá, chỉ gửi qua mạng BNB Smart Chain (BEP20):</b><br><code>0xcbf0402b232cb24b4d998f09a4884f87b5f74750</code></p>

<p align="center">🇻🇳 VietQR: quét bằng app ngân hàng bất kỳ, nội dung <code>Ung ho fritzing-build-resources</code>. Cảm ơn bạn đã giúp dự án tiếp tục phát triển!</p>
<!-- support:end -->

## Giấy phép

Các script build và hướng dẫn thêm ở đây: [MIT](LICENSE) © Ngô Đức Việt.

Fritzing giữ giấy phép riêng: mã nguồn theo GNU GPL v3 ([LICENSE.GPL3](LICENSE.GPL3)), tài liệu và thiết kế linh
kiện theo Creative Commons Attribution-ShareAlike 3.0 Unported ([LICENSE.CC-BY-SA](LICENSE.CC-BY-SA)); các tệp
`LICENSE.*` còn lại dành cho thư viện đi kèm. Bạn được phát hành bản Fritzing của riêng mình, miễn là ghi công
Fritzing và phát hành theo GPL; xem [FAQ của Fritzing](http://fritzing.org/faq/).

Không liên kết với Fritzing hay Friends-of-Fritzing e.V.

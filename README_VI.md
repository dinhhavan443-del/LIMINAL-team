# LIMINAL TEAM — v2.0 Pro

> PLAY SMART · BE STRONGER

App iOS (SwiftUI + engine ObjC++) dựng lại **từ đầu** cho LIMINAL TEAM.
Mở app là vào thẳng menu — **không có màn nhập key / không có cổng khoá**.

## Có gì trong bản này

- **Menu** đúng bố cục ảnh thiết kế: 6 mục (Trang Chủ · Chức Năng · ESP · Tùy Chỉnh · Thông Tin · Cài Đặt),
  4 bảng AIMBOT / ESP - HIỂN THỊ / COMBAT / MOVEMENT, thẻ hồ sơ LIMINAL (Lv.99, THÔNG TIN MENU).
- **Tông màu neon tím – lam**, nền lưới tối, thẻ bo góc có viền phát sáng.
- **Không khoá**: vào thẳng `RootView`.
- **Engine hai tầng**:
  - `LIMINAL/Engine/` — ObjC++ (`LiminalEngine.h`, `FLRemoteCall.mm`, `FLImage.mm`, `FLAim.mm`, `FLSandbox.mm`):
    task port, đọc/ghi/quét bộ nhớ, gọi hàm từ xa, Mach-O (slide/symbol), chiếu world→screen, sandbox.
  - `LIMINAL/App/EngineCore.swift` — cầu nối Swift ↔ engine, trạng thái + nhật ký.
- **Hồ sơ game đích** (`TargetProfile.swift`): Free Fire `com.dts.freefireth` · 1.135.1 (2019121487) ·
  Unity 2018.4 · IL2CPP · metadata `Data/Managed/Metadata/global-metadata.dat`.
- **Lưu cấu hình** cục bộ bằng `UserDefaults` (mã `liminal.team.settings.v2`).

## Cấu trúc

```
LIMINAL-TEAM/
├─ project.yml                 # XcodeGen → sinh LIMINAL.xcodeproj
├─ .github/workflows/build.yml # GitHub Actions build IPA không ký
├─ LIMINAL/
│  ├─ App/
│  │  ├─ LIMINALApp.swift      # @main
│  │  ├─ AppState.swift        # mục đang mở + LiminalSettings (Codable)
│  │  ├─ EngineCore.swift      # cầu Swift ↔ engine, log
│  │  └─ TargetProfile.swift   # hồ sơ Free Fire 1.135.1
│  ├─ Engine/                  # 4 tệp .mm + 1 header (extern "C")
│  └─ UI/
│     ├─ Theme.swift           # bảng màu, nền, viền neon
│     ├─ Components.swift      # NeonCard / NeonToggle / NeonSlider / StatusPill…
│     ├─ RootView.swift        # header + dải mục + nội dung
│     ├─ HomeView.swift        # 4 bảng + thẻ hồ sơ
│     ├─ ESPView.swift         # xem trước ESP + công tắc
│     ├─ FunctionsView.swift   # probe/attach/image/symbol/đọc bộ nhớ/log
│     ├─ CustomizeView.swift   # màu nhấn, hiển thị, đặt lại
│     ├─ InfoView.swift        # thông tin app + game đích
│     └─ SettingsView.swift    # game đích, sandbox, trạng thái engine
└─ Support/Info.plist          # do XcodeGen sinh
```

## Build bằng GitHub Actions (không cần máy Mac)

1. Tạo repo mới trên GitHub rồi đẩy toàn bộ thư mục này lên nhánh `main`:

   ```bash
   git init
   git add .
   git commit -m "LIMINAL TEAM v2.0 Pro"
   git branch -M main
   git remote add origin https://github.com/<tài-khoản>/<repo>.git
   git push -u origin main
   ```

2. Vào tab **Actions** → workflow **“Build LIMINAL TEAM IPA”** tự chạy
   (hoặc bấm **Run workflow** để chạy tay).

3. Workflow làm gì:
   - cài **XcodeGen** → `xcodegen generate` sinh `LIMINAL.xcodeproj`;
   - `xcodebuild` build **Release · iphoneos** với `CODE_SIGNING_ALLOWED=NO`;
   - đóng gói `Payload/LIMINAL.app` → `LIMINAL_TEAM_unsigned.ipa`;
   - upload artifact **`LIMINAL_TEAM_unsigned_ipa`** (và `build-log`).

4. Tải IPA ở mục **Artifacts** của lần chạy → cài bằng Sideloadly / AltStore / TrollStore
   (IPA này **chưa ký**, máy phải ký lại khi cài).

## Build trên máy Mac (nếu có Xcode)

```bash
brew install xcodegen
xcodegen generate
xcodebuild -project LIMINAL.xcodeproj -scheme LIMINAL -configuration Release \
  -sdk iphoneos -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO build
```

## Ghi chú kỹ thuật

- Deployment target: iOS 15.0 · Swift 5 · iPhone + iPad.
- Bridging header: `LIMINAL/Engine/LiminalEngine.h`; liên kết `-lc++`, C++ `gnu++17`.
- Không có màn khoá nào: `LIMINALApp` → `RootView` → menu.
- Các công tắc trong menu hiện lưu cục bộ; tầng engine chỉ trả về đúng những gì hệ thống trả lời
  (chưa có quyền thì báo lỗi thật, không bịa số).

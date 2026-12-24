# STATUS — LIMINAL TEAM

## Phiên bản hiện tại
- **v2.0.0 (Pro)** — dựng mới hoàn toàn ngày 2026-12-24.
- Bỏ toàn bộ project cũ (PEDINHIOS / Fl0rk UI cũ). Chỉ giữ tầng engine ObjC++ đã kiểm tĩnh trước đó.

## Đã làm kỳ này
- Đổi tên thương hiệu → **LIMINAL TEAM / LIMINAL**, khẩu hiệu "PLAY SMART · BE STRONGER".
- Làm lại UI theo ảnh: 6 mục, 4 bảng AIMBOT / ESP - HIỂN THỊ / COMBAT / MOVEMENT, thẻ hồ sơ Lv.99, THÔNG TIN MENU.
- **Bỏ cổng key**: app mở là vào thẳng menu (`LIMINALApp` → `RootView`).
- Thêm `TargetProfile` từ gói Free Fire 1.135.1: `com.dts.freefireth`, build 2019121487, Unity 2018.4, IL2CPP.
- Thêm `project.yml` (XcodeGen) + `.github/workflows/build.yml` (build IPA không ký).

## Đã kiểm
- Cân bằng ngoặc toàn bộ tệp Swift; đối chiếu API engine ↔ Swift (FLProbe, FLAttach, FLImages, FLResolveSymbol,
  FLReadMemory, FLWriteMemory, FLSandboxConsume…).
- **Chưa build thật** — máy làm việc không có Xcode/iOS SDK. Build thật chạy trên GitHub Actions.

## Việc kế tiếp (nếu user yêu cầu)
- Nối toạ độ/offset Free Fire 1.135.1 vào engine (cần đọc `global-metadata.dat` + dump offset).
- Thêm overlay ESP thật (cửa sổ trong suốt nổi trên game).

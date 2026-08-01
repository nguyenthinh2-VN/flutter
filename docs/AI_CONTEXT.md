# AI Agent Quick Context — CineTicket

> **Dành cho AI Agents:** File này tóm tắt thông tin quan trọng nhất để hiểu ngay dự án và tiếp tục lập trình mà không cần quét toàn bộ repository.

---

## ⚡ Tóm Tắt Nhanh (TL;DR)

- **Tên dự án:** CineTicket — Ứng dụng Bán Vé Xem Phim Mobile
- **Nền tảng & Stack:** Flutter 3.44.4 / Dart 3.12.2 / Material 3 / SQLite / Flutter Riverpod
- **Phạm vi (Scope):** Chỉ làm Frontend (FE-only), không làm Backend. Mọi dữ liệu (phim, suất chiếu, ghế, vé) được mock và lưu local bằng SQLite (`sqflite`).
- **Phong cách UI:** Dark Cinema Aesthetic (Nền đen sâu `#0D0D0D`, Card `#161622` / `#1E1E2D`, Đỏ Cinema `#E50914`, Vàng IMDb `#F5C518`). Phông chữ: Google Fonts `Outfit`.
- **Mục đích:** Đồ án môn học chấm điểm UI → Yêu cầu giao diện cực kỳ hiện đại, tối giản, chuyển động mượt mà.

---

## 🔄 Luồng Nghiệp Vụ Chỉnh (User Flow)

```
Đăng Nhập / Đăng Ký
    ↓
Danh Sách Phim (Home) → Chi Tiết Phim
    ↓
Chọn Suất Chiếu (Ngày/Giờ/Rạp)
    ↓
Chọn Ghế (Giữ ghế có TTL - countdown timer)
    ↓
Chọn Combo Bắp Nước
    ↓
Thanh Toán Ví (Mock Balance)
    ↓
Phát Hành Vé + Mã QR Code
    ↓
Danh Sách Vé Của Tôi
```

---

## 📁 Cấu Trúc Đã Triển Khai (Phase Auth)

- `lib/core/theme/app_theme.dart`: Design System tokens, bảng màu dark cinema, Google Fonts `Outfit` typography scale.
- `lib/core/widgets/gradient_background.dart`: Nền tối ambient glow mờ cho các màn hình auth.
- `lib/core/widgets/cinema_text_field.dart`: Custom text input field hỗ trợ icon, label, password toggle, focus border.
- `lib/core/widgets/cinema_button.dart`: CTA button gradient đỏ với hiệu ứng ấn scale vật lý & loading indicator.
- `lib/features/auth/presentation/login_screen.dart`: Màn hình Đăng nhập (Logo, Form Email/Password, validation, animation).
- `lib/features/auth/presentation/register_screen.dart`: Màn hình Đăng ký (Họ tên, Email, Mật khẩu, Xác nhận mật khẩu, Back button).
- `lib/main.dart`: Root widget `CineTicketApp` với `ProviderScope` (Riverpod) và `LoginScreen`.

---

## 🚨 Các Quy Tắc Tuyệt Đối (Strict Rules)

1. **FE-only:** Không gọi HTTP API bên ngoài hay tự dựng backend web server. Dữ liệu mock sẽ đi qua SQLite local storage.
2. **Design Consistency:** Mọi màn hình phải sử dụng màu sắc, radius (`AppTheme.radiusMedium`), padding từ `AppTheme`.
3. **Typography:** Dùng `GoogleFonts.outfit` thống nhất.
4. **State Management:** Dùng `flutter_riverpod` cho state management khi cần share state giữa các màn hình.
5. **No Package Tunnel Vision:** Đã bao gồm `google_fonts`, `sqflite`, `path`, `flutter_riverpod`, `cupertino_icons` trong `pubspec.yaml`.

---

## 📚 Đọc Thêm Trong Folder Docs

- [ARCHITECTURE.md](./ARCHITECTURE.md): Kiến trúc chi tiết, quy ước code và DB schema.
- [DESIGN_SYSTEM.md](./DESIGN_SYST  
EM.md): Chi tiết các design tokens, màu sắc, phông chữ, khoảng cách.
- [FOLDER_MAP.md](./FOLDER_MAP.md): Sơ đồ giải thích từng thư mục và vị trí tạo file mới.

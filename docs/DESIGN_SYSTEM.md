# CineTicket — Design System Specification

> **Dành cho Developers & UI Designers:** Tài liệu này quy định toàn bộ các quy chuẩn giao diện (Design Tokens, Palette, Typography, Components) của dự án **CineTicket**.

---

## 1. Palette Màu (Color Palette)

Giao diện được lấy cảm hứng từ không gian rạp chiếu phim hiện đại (Dark Cinema Aesthetics):

| Tên Token | Mã Hex | Ý nghĩa & Vị trí áp dụng |
|---|---|---|
| `background` | `#0D0D0D` | Màu nền chính toàn app (Đen rạp phim sâu) |
| `surface` | `#161622` | Màu nền container, appbar, bottom navigation |
| `surfaceCard` | `#1E1E2D` | Màu nền của Thẻ Card, ô nhập liệu Text Field |
| `primary` | `#E50914` | Màu thương hiệu chủ đạo (Đỏ Cinema / Netflix Red) |
| `primaryDark` | `#B20710` | Nấc đỏ sẫm dùng trong Gradient |
| `accent` | `#F5C518` | Màu nhấn Highlight (Vàng sao IMDb / Rating / VIP) |
| `textPrimary` | `#FFFFFF` | Màu chữ tiêu đề & nội dung chính |
| `textSecondary` | `#9E9EA9` | Màu chữ phụ, nhãn gợi ý, mô tả ngắn |
| `textMuted` | `#686875` | Màu chữ hint, viền divider mờ |
| `error` | `#FF4D4D` | Màu cảnh báo lỗi validation |
| `success` | `#2ECC71` | Màu thông báo thành công |

---

## 2. Typography Scale (Google Fonts Outfit)

| Style Name | Size (sp) | Weight | Letter Spacing | Sử dụng trong UI |
|---|---|---|---|---|
| `displayLarge` | 32 | Bold (700) | -0.5 | Tiêu đề lớn màn hình Splash / Hero |
| `headlineLarge` | 26 | Bold (700) | 0 | Tiêu đề các màn hình Đăng nhập, Trang chủ |
| `headlineMedium` | 22 | SemiBold (600) | 0 | Tiêu đề Section (Phim Đang Chiếu...) |
| `titleLarge` | 18 | SemiBold (600) | 0 | Tên phim trong card, tiêu đề dialog |
| `titleMedium` | 15 | Medium (500) | 0 | Tên nhãn input field, nút bấm |
| `bodyLarge` | 15 | Regular (400) | 0 | Văn bản mô tả nội dung phim |
| `bodyMedium` | 13 | Regular (400) | 0 | Thể loại phim, ngày giờ, thông tin phụ |
| `bodySmall` | 11 | Regular (400) | 0 | Caption đếm ngược TTL, ghi chú nhỏ |

---

## 3. Border Radius Tokens

- `radiusSmall` = `8.0`: Dùng cho badge thể loại, chip đánh giá.
- `radiusMedium` = `12.0`: Dùng cho Nút bấm (`CinemaButton`), Ô nhập liệu (`CinemaTextField`).
- `radiusLarge` = `16.0`: Dùng cho Poster phim, Thẻ thông tin Card.
- `radiusXLarge` = `24.0`: Dùng cho BottomSheet modal, Container Logo.

---

## 4. Chi Tiết Các Component Đã Triển Khai

### 4.1 `CinemaButton` (`lib/core/widgets/cinema_button.dart`)
- **Gradient:** Chuyển màu mượt từ `primary` `#E50914` sang `primaryDark` `#B20710`.
- **Chiều cao cố định:** `52.0px`.
- **Hiệu ứng chạm vật lý:** Sử dụng `AnimationController` scale button xuống `0.97` khi nhấn down và trở lại `1.0` khi thả tay.
- **Trạng thái Loading:** Hiển thị `CircularProgressIndicator` màu trắng nhẹ nhàng khi `isLoading = true`.

### 4.2 `CinemaTextField` (`lib/core/widgets/cinema_text_field.dart`)
- **Nền:** `#1E1E2D` (`surfaceCard`).
- **Viền:** Trắng mờ 8% ở trạng thái bình thường; chuyển sang viền đỏ `#E50914` dày 1.5px khi focus.
- **Nhãn phía trên:** Tách rời nhãn phía trên text input giúp UI sạch sẽ.
- **Icon:** Hỗ trợ Prefix Icon và Suffix Icon (nút bật/tắt mắt xem mật khẩu).

### 4.3 `GradientBackground` (`lib/core/widgets/gradient_background.dart`)
- Bọc ngoài màn hình auth với hiệu ứng ánh sáng đỏ mờ màng lọc Radial Gradient ở góc trên phải và góc dưới trái, tạo độ sâu không gian chuẩn Cinema.

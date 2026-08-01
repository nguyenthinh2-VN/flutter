# CineTicket — Folder Map & File Guide

> **Dành cho AI Agents & Developers:** File này giải thích cấu trúc chi tiết từng thư mục trong dự án và hướng dẫn chính xác nơi đặt code mới khi phát triển các tính năng tiếp theo.

---

## 📁 Thư Mục Gốc Dự Án (Project Root)

```
d:\flutter\flutter_lt_android\
├── docs/                        # Tài liệu hướng dẫn kiến trúc & thiết kế
│   ├── AI_CONTEXT.md            # Tóm tắt nhanh cho AI agents
│   ├── ARCHITECTURE.md          # Kiến trúc tổng quan & SQLite DB schema
│   ├── DESIGN_SYSTEM.md         # Bảng quy chuẩn màu sắc, font, components
│   └── FOLDER_MAP.md            # (File này) Sơ đồ các thư mục
├── lib/                         # Mã nguồn ứng dụng Flutter chính
├── pubspec.yaml                 # Khai báo thư viện & cấu hình ứng dụng
└── README.md                    # Giới thiệu dự án
```

---

## 📂 Chi Tiết Thư Mục `lib/`

```
lib/
├── main.dart                    # Entry point chính của ứng dụng
├── core/                        # Tầng dùng chung toàn ứng dụng (Core)
│   ├── theme/
│   │   └── app_theme.dart       # Định nghĩa ThemeData dark cinema & color tokens
│   └── widgets/
│       ├── cinema_button.dart   # Nút bấm chính hiệu ứng gradient & animation
│       ├── cinema_text_field.dart # Ô nhập liệu tùy chỉnh chuẩn cinema
│       └── gradient_background.dart # Container nền tối hiệu ứng ambient glow
│
└── features/                    # Các tính năng nghiệp vụ (Feature-based)
    └── auth/                    # Tính năng Xắc thực / Đăng nhập / Đăng ký
        └── presentation/
            ├── login_screen.dart    # Giao diện màn hình Đăng nhập
            └── register_screen.dart # Giao diện màn hình Đăng ký
```

---

## 🎯 Vị Trí Đặt Code Cho Các Phase Tiếp Theo

Khi thực hiện các Phase tiếp theo của ứng dụng, hãy làm theo đúng quy tắc sau:

### Phase 2: Danh Sách Phim (Home) & Chi Tiết Phim (Movie Detail)
- **Model Phim:** Đặt tại `lib/features/movies/models/movie.dart`
- **Widgets Thẻ Phim:** Đặt tại `lib/features/movies/presentation/widgets/movie_card.dart`
- **Màn hình Home:** Đặt tại `lib/features/movies/presentation/home_screen.dart`
- **Màn hình Chi Tiết:** Đặt tại `lib/features/movies/presentation/movie_detail_screen.dart`

### Phase 3: Chọn Suất Chiếu & Sơ Đồ Ghế (Seat Booking with TTL)
- **Model Suất chiếu & Ghế:** Đặt tại `lib/features/booking/models/showtime.dart` và `seat.dart`
- **Màn hình Chọn Suất chiếu:** Đặt tại `lib/features/booking/presentation/showtime_screen.dart`
- **Màn hình Sơ đồ Chọn ghế:** Đặt tại `lib/features/booking/presentation/seat_selection_screen.dart`

### Phase 4: Chọn Combo & Thanh Toán Ví Mock (Payment)
- **Model Combo & Bill:** Đặt tại `lib/features/payment/models/combo.dart`
- **Màn hình Combo:** Đặt tại `lib/features/payment/presentation/combo_screen.dart`
- **Màn hình Thanh toán:** Đặt tại `lib/features/payment/presentation/payment_screen.dart`

### Phase 5: Vé QR Code & Quản Lý Vé
- **Model Vé:** Đặt tại `lib/features/tickets/models/ticket.dart`
- **Màn hình Vé QR:** Đặt tại `lib/features/tickets/presentation/ticket_result_screen.dart`
- **Màn hình Vé của tôi:** Đặt tại `lib/features/tickets/presentation/my_tickets_screen.dart`

---

## 📜 Quy Tắc Đặt Tên (Naming Guidelines)

1. **Feature Directory:** Tên thư mục tính năng ghi chữ thường `auth`, `movies`, `booking`, `payment`, `tickets`.
2. **Screens:** Tên file kết thúc bằng `_screen.dart` (VD: `login_screen.dart`).
3. **Widgets:** Tên file mô tả đúng chức năng (VD: `movie_card.dart`, `seat_widget.dart`).
4. **Providers:** Đặt trong thư mục `providers/` của từng feature (VD: `auth_provider.dart`).

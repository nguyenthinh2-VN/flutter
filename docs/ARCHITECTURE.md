# CineTicket — Kiến Trúc Hệ Thống (Architecture Guide)

> **Dành cho Developers & AI Agents:** Tài liệu này mô tả chi tiết kiến trúc phần mềm, cấu trúc tầng, cơ sở dữ liệu SQLite và quy ước thiết kế code của ứng dụng **CineTicket**.

---

## 1. Tổng Quan Kiến Trúc

Ứng dụng được thiết kế theo mô hình **Clean Architecture 3 Tầng Thuần Frontend**, tập trung vào tính mô-đun hóa cao, dễ mở rộng và bảo trì:

```
┌─────────────────────────────────────────────────────────┐
│               PRESENTATION LAYER                        │
│   - Screens: LoginScreen, RegisterScreen, HomeScreen...  │
│   - Widgets: CinemaButton, CinemaTextField, Cards...    │
│   - State: Riverpod StateNotifier / Providers           │
└───────────────────────────┬─────────────────────────────┘
                            │
┌───────────────────────────▼─────────────────────────────┐
│                 DOMAIN / MODEL LAYER                    │
│   - Entities: User, Movie, Showtime, Seat, Ticket...    │
│   - Value Objects & Constants                           │
└───────────────────────────┬─────────────────────────────┘
                            │
┌───────────────────────────▼─────────────────────────────┐
│                   DATA / LOCAL STORAGE                  │
│   - SQLite Database (`sqflite` + `path`)                │
│   - Local Repositories & Mock Data Seeders             │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Công Nghệ Sử Dụng (Tech Stack)

| Thành phần | Công nghệ / Library | Phiên bản | Ghi chú |
|---|---|---|---|
| **Framework** | Flutter | 3.44.4 (stable) | Cross-platform Mobile UI |
| **Language** | Dart | 3.12.2 | Strong typing & Sound Null Safety |
| **UI Design System** | Material 3 (Dark Theme) | Built-in | Kết hợp Custom Design Tokens |
| **Typography** | Google Fonts (`google_fonts`) | 8.2.0 | Font chữ `Outfit` |
| **State Management** | Flutter Riverpod (`flutter_riverpod`) | 3.4.2 | Management state & DI |
| **Database** | SQLite (`sqflite`, `path`) | 2.4.1 | Lưu trữ dữ liệu local |

---

## 3. Dự Kiến Cấu Trúc Cơ Sở Dữ Liệu Local (SQLite Schema)

Mặc dù ứng dụng chỉ làm FE, dữ liệu nghiệp vụ sẽ được quản lý bền vững thông qua bảng SQLite local:

```sql
-- 1. Bảng Người dùng (User)
CREATE TABLE users (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  balance REAL DEFAULT 500000.0,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

-- 2. Bảng Phim (Movies)
CREATE TABLE movies (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  title TEXT NOT NULL,
  genre TEXT NOT NULL,
  duration INTEGER NOT NULL, -- Phút
  rating REAL NOT NULL,
  poster_url TEXT NOT NULL,
  synopsis TEXT NOT NULL,
  release_date TEXT NOT NULL
);

-- 3. Bảng Suất chiếu (Showtimes)
CREATE TABLE showtimes (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  movie_id INTEGER REFERENCES movies(id),
  cinema_name TEXT NOT NULL,
  hall_name TEXT NOT NULL,
  start_time TEXT NOT NULL,
  price REAL NOT NULL
);

-- 4. Bảng Ghế (Seats)
CREATE TABLE seats (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  showtime_id INTEGER REFERENCES showtimes(id),
  seat_number TEXT NOT NULL, -- Ví dụ: "A1", "B5"
  type TEXT DEFAULT 'standard', -- standard, vip, couple
  status TEXT DEFAULT 'available', -- available, held, booked
  held_until TEXT, -- Timestamp hết hạn giữ ghế (TTL)
  held_by_user_id INTEGER REFERENCES users(id)
);

-- 5. Bảng Combo Bắp Nước (Combos)
CREATE TABLE combos (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  description TEXT NOT NULL,
  price REAL NOT NULL,
  image_url TEXT NOT NULL
);

-- 6. Bảng Vé Đã Mua (Tickets)
CREATE TABLE tickets (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id INTEGER REFERENCES users(id),
  showtime_id INTEGER REFERENCES showtimes(id),
  seats_json TEXT NOT NULL, -- mảng JSON danh sách ghế
  combos_json TEXT, -- mảng JSON danh sách combo
  total_amount REAL NOT NULL,
  qr_code_data TEXT NOT NULL,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);
```

---

## 4. Điều Hướng & Điều Kiện Màn Hình (Navigation Flow)

```
LoginScreen  <───>  RegisterScreen
     │
     ▼ (Sau khi đăng nhập)
HomeScreen (Danh sách Phim Đang Chiếu / Sắp Chiếu)
     │
     ▼ (Chọn Phim)
MovieDetailScreen (Chi tiết phim, Trailer, Đánh giá)
     │
     ▼ (Bấm "Đặt Vé")
ShowtimeScreen (Chọn Rạp, Ngày & Giờ chiếu)
     │
     ▼ (Chọn Suất chiếu)
SeatSelectionScreen (Sơ đồ chọn ghế realtime, có đếm ngược TTL giữ ghế)
     │
     ▼ (Xác nhận ghế)
ComboScreen (Chọn bắp nước & ưu đãi)
     │
     ▼ (Bấm "Thanh Toán")
PaymentScreen (Tóm tắt hóa đơn, Thanh toán Ví Mock Balance)
     │
     ▼ (Thành công)
TicketResultScreen (Xem vé vừa tạo + QR Code)
     │
     └───────────► MyTicketsScreen (Quản lý toàn bộ vé cá nhân)
```

---

## 5. Quy Ước Lập Trình (Coding Conventions)

1. **File Naming:** Đặt tên file theo định dạng `snake_case.dart` (Ví dụ: `login_screen.dart`, `app_theme.dart`).
2. **Class Naming:** Đặt tên class theo định dạng `PascalCase` (Ví dụ: `LoginScreen`, `CinemaButton`).
3. **Widget Decomposition:** Không viết 1 widget file quá 250 dòng. Tách nhỏ các UI helper components dạng private widget hoặc private method `_buildSection()`.
4. **Theme Usage:** Luôn sử dụng `Theme.of(context)` hoặc `AppTheme` thay vì hardcode giá trị hex màu sắc hay pixel padding trong UI code.

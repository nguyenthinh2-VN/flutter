# Spec: LinguaLeap — App Ôn Luyện Tiếng Anh

> **Phiên bản:** MVP 1.0  
> **Ngày:** 2026-07-09  
> **Tác giả:** BA Interview Session  
> **Loại dự án:** Đồ án môn học — Flutter (Full-stack)

---

## 1. Objective

### Mô tả sản phẩm
Ứng dụng mobile học tiếng Anh theo chủ đề, lấy cảm hứng từ Duolingo, nhắm đến đối tượng **học sinh cấp 2 (lớp 6–9)**. Trọng tâm MVP là học từ vựng thông qua hệ thống quiz trắc nghiệm vui nhộn, có streak hàng ngày và bảng xếp hạng để tạo động lực.

### Người dùng mục tiêu
| Đối tượng | Mô tả |
|---|---|
| Học sinh cấp 2 | 11–15 tuổi, học tiếng Anh theo chương trình phổ thông |
| Giáo viên/Phụ huynh | Theo dõi tiến trình (giai đoạn sau) |

### Vấn đề giải quyết
- Học từ vựng tiếng Anh nhàm chán, thiếu động lực
- Không có công cụ ôn luyện theo chủ đề phù hợp cấp 2

### Mục tiêu thành công (MVP)
- Người dùng hoàn thành ít nhất 1 bài học/ngày trong 7 ngày liên tiếp
- Quiz phải cảm thấy vui và nhanh (< 30s/câu)
- App khởi động < 3 giây, điều hướng mượt mà

---

## 2. Tech Stack

| Layer | Công nghệ | Ghi chú |
|---|---|---|
| **Frontend** | Flutter (Dart) | Cross-platform iOS/Android |
| **Backend** | Supabase | BaaS: Auth + PostgreSQL + Realtime + Storage |
| **Database** | PostgreSQL (via Supabase) | Managed, không cần tự host |
| **Auth** | Supabase Auth | Email/Password + Google OAuth |
| **State Management** | Riverpod hoặc Bloc | Ưu tiên Riverpod cho DI |
| **DI Container** | `get_it` + `injectable` | Dependency Injection |
| **AI Content** (v2) | Google Gemini API / OpenAI | Ghép sau qua Repository abstraction |
| **Routing** | `go_router` | Declarative navigation |

### Key Dependencies (pubspec.yaml)
```yaml
dependencies:
  flutter:
    sdk: flutter
  supabase_flutter: ^2.x.x        # Supabase client
  get_it: ^7.x.x                  # DI container
  injectable: ^2.x.x              # DI code generation
  riverpod: ^2.x.x                # State management (hoặc flutter_bloc)
  go_router: ^14.x.x              # Navigation
  freezed: ^2.x.x                 # Immutable models
  json_annotation: ^4.x.x        # JSON serialization

dev_dependencies:
  build_runner: ^2.x.x
  injectable_generator: ^2.x.x
  freezed_generator: ^2.x.x
  json_serializable: ^6.x.x
```

---

## 3. Commands

```bash
# Chạy dev
flutter run

# Build APK release
flutter build apk --release

# Build iOS
flutter build ios --release

# Generate DI & models
dart run build_runner build --delete-conflicting-outputs

# Chạy tests
flutter test

# Lint & format
flutter analyze
dart format .

# Supabase local dev (nếu cần)
supabase start
supabase db reset
```

---

## 4. Tính năng MVP

### 4.1 Authentication
| Tính năng | Mô tả |
|---|---|
| Đăng ký | Email + Password |
| Đăng nhập | Email + Password hoặc Google OAuth |
| Quên mật khẩu | Reset qua email (Supabase built-in) |
| Profile cơ bản | Avatar, tên hiển thị, ngày tham gia |

### 4.2 Cấu trúc nội dung học
```
Topics (Chủ đề)
  └── Chapters (Chương — tăng độ khó)
        └── Lessons (Bài học)
              └── Vocabulary Items (Từ vựng)
              └── Quiz Questions (Câu hỏi trắc nghiệm)
```

**10 Chủ đề MVP:**
| # | Chủ đề | Tiếng Anh |
|---|---|---|
| 1 | Động vật | Animals |
| 2 | Thức ăn & Đồ uống | Food & Drinks |
| 3 | Trường học | School & Education |
| 4 | Gia đình | Family |
| 5 | Thể thao | Sports |
| 6 | Màu sắc & Hình dạng | Colors & Shapes |
| 7 | Cơ thể người | Human Body |
| 8 | Thiên nhiên | Nature |
| 9 | Du lịch & Phương tiện | Travel & Transport |
| 10 | Nghề nghiệp | Jobs & Professions |

Mỗi chủ đề: **3 chương** (Beginner / Intermediate / Advanced)  
Mỗi chương: **3–5 bài học**  
Mỗi bài học: **10 từ vựng + 10 câu quiz**

### 4.3 Luồng học (Learning Flow)

```
[Home Screen]
     ↓ chọn chủ đề
[Topic Detail] — danh sách chương (locked nếu chưa unlock)
     ↓ chọn chương đã unlock
[Chapter Detail] — danh sách bài học
     ↓ chọn bài học
[Lesson Screen] — làm quiz từng câu
     ↓ đúng → tiếp câu kế
     ↓ sai → hiển thị đáp án đúng + giải thích → tiếp tục
     ↓ hoàn thành
[Result Screen] — điểm, số câu đúng, XP nhận được
```

**Chi tiết Quiz Screen:**
- Hiển thị từ tiếng Anh + hình ảnh minh họa
- 4 đáp án (tiếng Việt)
- Nếu **đúng**: animation xanh lá + âm thanh ding, cộng XP
- Nếu **sai**: animation đỏ + hiển thị đáp án đúng + giải thích ngắn
- Progress bar hiển thị tiến trình bài học

### 4.4 Streak System
| Tính năng | Mô tả |
|---|---|
| Streak hàng ngày | Cộng +1 nếu user làm ít nhất 1 bài/ngày |
| Mất streak | Reset về 0 nếu bỏ 1 ngày |
| Hiển thị | Ngọn lửa 🔥 + số ngày trên Home & Profile |
| Thông báo | Push notification nhắc học (giai đoạn sau) |

### 4.5 Leaderboard (Bảng xếp hạng)
| Loại | Mô tả |
|---|---|
| Weekly | Reset mỗi thứ 2, top 50 người |
| Monthly | Reset đầu tháng, top 100 người |
| All-time | Tổng XP từ trước đến nay |
| Hiển thị | Avatar + tên + XP + rank badge |

### 4.6 XP System
| Hành động | XP |
|---|---|
| Hoàn thành 1 bài học | +50 XP |
| Không sai câu nào (perfect) | +20 XP bonus |
| Duy trì streak | +10 XP/ngày |
| Hoàn thành chương | +100 XP |
| Hoàn thành chủ đề | +500 XP |

---

## 5. Data Model (Supabase / PostgreSQL)

```sql
-- Users (extended from Supabase auth.users)
CREATE TABLE profiles (
  id          UUID PRIMARY KEY REFERENCES auth.users(id),
  username    TEXT UNIQUE NOT NULL,
  avatar_url  TEXT,
  xp_total    INTEGER DEFAULT 0,
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- Topics (chu de)
CREATE TABLE topics (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        TEXT NOT NULL,           -- "Dong vat"
  name_en     TEXT NOT NULL,           -- "Animals"
  icon        TEXT,                    -- emoji hoac icon name
  color       TEXT,                    -- hex color cho UI
  order_index INTEGER NOT NULL,
  is_active   BOOLEAN DEFAULT TRUE
);

-- Chapters (chuong)
CREATE TABLE chapters (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  topic_id    UUID REFERENCES topics(id) ON DELETE CASCADE,
  title       TEXT NOT NULL,
  difficulty  TEXT CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  order_index INTEGER NOT NULL,
  is_locked   BOOLEAN DEFAULT TRUE
);

-- Lessons (bai hoc)
CREATE TABLE lessons (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  chapter_id  UUID REFERENCES chapters(id) ON DELETE CASCADE,
  title       TEXT NOT NULL,
  order_index INTEGER NOT NULL,
  xp_reward   INTEGER DEFAULT 50
);

-- Vocabulary (tu vung)
CREATE TABLE vocabulary (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lesson_id    UUID REFERENCES lessons(id) ON DELETE CASCADE,
  word         TEXT NOT NULL,          -- "cat"
  meaning_vi   TEXT NOT NULL,          -- "con meo"
  example_en   TEXT,                   -- "I have a cat."
  example_vi   TEXT,                   -- "Toi co mot con meo."
  image_url    TEXT,
  audio_url    TEXT
);

-- Quiz Questions
CREATE TABLE quiz_questions (
  id             UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  lesson_id      UUID REFERENCES lessons(id) ON DELETE CASCADE,
  vocab_id       UUID REFERENCES vocabulary(id),
  question_text  TEXT NOT NULL,
  option_a       TEXT NOT NULL,
  option_b       TEXT NOT NULL,
  option_c       TEXT NOT NULL,
  option_d       TEXT NOT NULL,
  correct_option TEXT CHECK (correct_option IN ('A','B','C','D')),
  explanation    TEXT
);

-- User Progress
CREATE TABLE user_progress (
  id           UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id      UUID REFERENCES profiles(id),
  lesson_id    UUID REFERENCES lessons(id),
  score        INTEGER,
  total        INTEGER,
  xp_earned    INTEGER,
  completed_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, lesson_id)
);

-- Streak
CREATE TABLE user_streaks (
  user_id           UUID PRIMARY KEY REFERENCES profiles(id),
  current_streak    INTEGER DEFAULT 0,
  longest_streak    INTEGER DEFAULT 0,
  last_active_date  DATE
);

-- Leaderboard weekly
CREATE TABLE leaderboard_weekly (
  user_id    UUID REFERENCES profiles(id),
  week_key   TEXT NOT NULL,           -- "2026-W28"
  xp_weekly  INTEGER DEFAULT 0,
  PRIMARY KEY (user_id, week_key)
);

-- Leaderboard monthly
CREATE TABLE leaderboard_monthly (
  user_id     UUID REFERENCES profiles(id),
  month_key   TEXT NOT NULL,          -- "2026-07"
  xp_monthly  INTEGER DEFAULT 0,
  PRIMARY KEY (user_id, month_key)
);
```

---

## 6. Architecture — Clean Architecture + DIP/DI

### Nguyen tac thiet ke
- **DIP (Dependency Inversion):** Tang domain khong phu thuoc tang data — dung abstract repository
- **DI (Dependency Injection):** `get_it` + `injectable` inject dependencies
- **Muc tieu:** Sau nay ghep AI content chi can tao `AiContentRepository implements IContentRepository` — khong sua business logic

### Project Structure
```
lib/
├── core/
│   ├── di/                       # DI setup (injection.dart, injection.config.dart)
│   ├── constants/                # app_colors.dart, app_strings.dart
│   ├── theme/                    # app_theme.dart
│   ├── router/                   # app_router.dart (go_router)
│   ├── errors/                   # failure.dart, exceptions.dart
│   └── utils/                    # date_utils.dart, xp_utils.dart
│
├── features/
│   ├── auth/
│   │   ├── data/
│   │   │   ├── datasources/      # supabase_auth_datasource.dart
│   │   │   └── repositories/    # auth_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/         # user_entity.dart
│   │   │   ├── repositories/    # i_auth_repository.dart  <- abstract
│   │   │   └── usecases/        # sign_in_usecase.dart, sign_up_usecase.dart
│   │   └── presentation/
│   │       ├── screens/          # login_screen.dart, register_screen.dart
│   │       └── providers/       # auth_provider.dart
│   │
│   ├── home/
│   │   └── presentation/screens/ # home_screen.dart
│   │
│   ├── learn/
│   │   ├── data/
│   │   │   ├── datasources/      # supabase_content_datasource.dart
│   │   │   └── repositories/    # content_repository_impl.dart
│   │   ├── domain/
│   │   │   ├── entities/         # topic.dart, chapter.dart, lesson.dart, vocabulary.dart
│   │   │   ├── repositories/    # i_content_repository.dart  <- abstract
│   │   │   └── usecases/        # get_topics_usecase.dart, get_lessons_usecase.dart
│   │   └── presentation/
│   │       ├── screens/          # topics_screen.dart, chapter_screen.dart, lesson_screen.dart
│   │       └── providers/       # learn_provider.dart
│   │
│   ├── quiz/
│   │   ├── domain/
│   │   │   ├── entities/         # quiz_question.dart, quiz_result.dart
│   │   │   ├── repositories/    # i_quiz_repository.dart
│   │   │   └── usecases/        # submit_quiz_usecase.dart
│   │   └── presentation/
│   │       ├── screens/          # quiz_screen.dart, result_screen.dart
│   │       └── providers/       # quiz_provider.dart
│   │
│   ├── streak/
│   │   ├── domain/
│   │   │   ├── entities/         # streak_entity.dart
│   │   │   ├── repositories/    # i_streak_repository.dart
│   │   │   └── usecases/        # update_streak_usecase.dart
│   │   └── presentation/
│   │       └── widgets/          # streak_widget.dart, flame_animation.dart
│   │
│   ├── leaderboard/
│   │   ├── domain/
│   │   │   ├── entities/         # leaderboard_entry.dart
│   │   │   ├── repositories/    # i_leaderboard_repository.dart
│   │   │   └── usecases/        # get_leaderboard_usecase.dart
│   │   └── presentation/
│   │       └── screens/          # leaderboard_screen.dart
│   │
│   └── profile/
│       └── presentation/
│           └── screens/          # profile_screen.dart
│
└── shared/
    ├── widgets/                  # app_button.dart, loading_widget.dart, xp_badge.dart
    └── extensions/              # context_ext.dart, string_ext.dart
```

### DIP Pattern cho Content (de ghep AI sau)
```dart
// domain/repositories/i_content_repository.dart
abstract class IContentRepository {
  Future<List<Topic>> getTopics();
  Future<List<Chapter>> getChaptersByTopic(String topicId);
  Future<List<Lesson>> getLessonsByChapter(String chapterId);
  Future<List<QuizQuestion>> getQuizByLesson(String lessonId);
}

// data/repositories/supabase_content_repository.dart  <- MVP
@Injectable(as: IContentRepository)
class SupabaseContentRepository implements IContentRepository { ... }

// Sau nay chi them class nay, khong doi gi khac:
// data/repositories/ai_content_repository.dart  <- v2
@Injectable(as: IContentRepository, env: ['ai'])
class AiContentRepository implements IContentRepository { ... }
```

---

## 7. Screens & Navigation

| Screen | Route | Mo ta |
|---|---|---|
| Splash | `/` | Logo + check auth |
| Login | `/login` | Email/Google login |
| Register | `/register` | Dang ky |
| Home | `/home` | Danh sach topic + streak + XP |
| Topic Detail | `/topic/:id` | Danh sach chuong |
| Chapter Detail | `/chapter/:id` | Danh sach bai hoc |
| Lesson | `/lesson/:id` | Quiz screen |
| Result | `/result` | Ket qua sau bai |
| Leaderboard | `/leaderboard` | BXH tuan/thang/all |
| Profile | `/profile` | Thong tin + XP + streak ca nhan |

---

## 8. Testing Strategy

| Loai test | Cong cu | Target |
|---|---|---|
| Unit Test | `flutter_test` | UseCases, Repositories, Utils |
| Widget Test | `flutter_test` | Quiz screen, Result screen |
| Integration Test | `integration_test` | Luong login -> hoc -> streak |
| Mock | `mocktail` | Mock Supabase, Mock Repository |

```bash
# Chay tat ca test
flutter test

# Test voi coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

---

## 9. Boundaries

### Always Do
- Viet abstract repository truoc khi implement
- Dung `Failure` class thay vi throw raw Exception
- Format code truoc khi commit: `dart format .`
- Ten file: `snake_case.dart`, ten class: `PascalCase`
- Moi feature la 1 folder doc lap trong `features/`

### Ask First
- Them dependency moi vao `pubspec.yaml`
- Thay doi schema database (migration)
- Doi state management library
- Tich hop AI content (ghep sau khi MVP on dinh)

### Never Do
- Goi Supabase truc tiep tu UI/Presentation layer
- Hard-code API key trong source code (dung `.env`)
- Xoa bat ky abstract repository nao
- Commit file `.env` hoac `google-services.json`

---

## 10. Environment Setup

```
# .env (khong commit)
SUPABASE_URL=https://xxxx.supabase.co
SUPABASE_ANON_KEY=your-anon-key

# Supabase Auth — bat trong dashboard:
# [x] Email/Password
# [x] Google OAuth
# [x] Row Level Security (RLS) cho tat ca bang
```

---

## 11. Success Criteria (MVP Done khi...)

| # | Dieu kien | Cach kiem tra |
|---|---|---|
| 1 | User dang ky & dang nhap duoc | Supabase dashboard > Auth > Users |
| 2 | Hien thi du 10 chu de tren Home | Chay app + xem UI |
| 3 | Hoan thanh 1 bai quiz end-to-end | Lam bai -> thay Result screen + XP |
| 4 | Streak tang khi hoc du ngay | Hoc 2 ngay lien tiep, streak = 2 |
| 5 | BXH hien thi dung tuan/thang/all | Vao tab Leaderboard |
| 6 | Dap an sai -> hien dung dap an | Quiz sai -> UI feedback dung |
| 7 | Flutter analyze 0 error | `flutter analyze` |
| 8 | Unit test coverage >= 60% UseCases | `flutter test --coverage` |

---

## 12. Roadmap (Sau MVP)

| Phase | Tinh nang |
|---|---|
| v1.1 | Am thanh phat am tu vung |
| v1.2 | Push notification nhac hoc |
| v1.3 | Ghep AI (Google Gemini) gen quiz dong |
| v2.0 | Che do doi khang (1v1 quiz) |
| v2.1 | Admin panel quan ly content |

---

## 13. Open Questions

Cac cau hoi can lam ro truoc khi code:

- [ ] Unlock chapter theo logic nao? (Phai hoan thanh 100% chuong truoc, hay chi can lam 1 bai?)
- [ ] Chapter 1 cua moi topic co unlock san khong, hay phai lam onboarding?
- [ ] Hinh anh tu vung dung nguon nao? (Unsplash API, tu upload len Supabase Storage?)
- [ ] Google OAuth co can that su hoat dong khi nop bao cao, hay mock la du?

---

*File nay la living document — cap nhat khi scope thay doi.*

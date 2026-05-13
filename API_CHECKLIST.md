# Fellow4U API Checklist

## Tổng quan
- **Backend:** Node.js + Express + Mongoose
- **Port:** 5000
- **Base URL:** `http://localhost:5000` (web) / `http://10.0.2.2:5000` (Android emulator)

---

## Danh sách Endpoints

| # | Endpoint | Method | Mô tả | Trạng thái |
|---|----------|--------|-------|------------|
| 1 | `/api/auth/register` | POST | Đăng ký tài khoản (hash password) | ✅ |
| 2 | `/api/auth/login` | POST | Đăng nhập (so sánh bcrypt, ẩn password) | ✅ |
| 3 | `/api/journeys` | GET | Lấy danh sách journeys | ✅ |
| 4 | `/api/experiences` | GET | Lấy danh sách experiences (populate guide) | ✅ |
| 5 | `/api/tours` | GET | Lấy danh sách tours | ✅ |
| 6 | `/api/tours/featured` | GET | Lấy tours nổi bật | ✅ |
| 7 | `/api/blogs` | GET | Lấy danh sách blogs/news | ✅ |
| 8 | `/api/attractions?q=...` | GET | Tìm kiếm attractions | ✅ |
| 9 | `/api/bookings` | POST | Tạo booking mới | ✅ |
| 10 | `/api/bookings?travelerId=...` | GET | Lấy bookings (filter theo traveler) | ✅ |
| 11 | `/api/bookings/:id` | PUT | Cập nhật booking status | ✅ |
| 12 | `/api/notifications` | GET | Lấy notifications | ✅ |
| 13 | `/api/notifications/:id/read` | PUT | Đánh dấu notification đã đọc | ✅ |
| 14 | `/api/photos?userId=...` | GET | Lấy photos của user | ✅ |
| 15 | `/api/photos` | POST | Upload photo mới | ✅ |
| 16 | `/api/users` | GET | Lấy tất cả users (ẩn password) | ✅ |
| 17 | `/api/users/role/:role` | GET | Lấy users theo role (e.g. guide) | ✅ |
| 18 | `/api/users/:id` | GET | Lấy user theo ID (ẩn password) | ✅ |
| 19 | `/api/users/profile` | PUT | Cập nhật profile | ✅ |
| 20 | `/api/users/password` | PUT | Đổi mật khẩu (tự động hash) | ✅ |
| 21 | `/api/chats` | GET | Lấy danh sách chat | ✅ |
| 22 | `/api/chats/:id/messages` | GET | Lấy messages của chat | ✅ |
| 23 | `/api/chats/:id/messages` | POST | Gửi message | ✅ |
| 24 | `/api/search?q=...` | GET | Search guides, tours, experiences | ✅ |

---

## Cải tiến Backend đã thực hiện

| # | Vấn đề | Giải pháp |
|---|--------|-----------|
| 1 | Mật khẩu lưu plaintext | Thêm `bcrypt` hash trong `User.pre('save')` |
| 2 | API register/login trả về password | Dùng `.select('-password')` / `delete userResponse.password` |
| 3 | Không validate email/password | Thêm `validator` để kiểm tra email, độ dài password |
| 4 | `journeyRoutes.js` thiếu try-catch | Bọc toàn bộ trong `try-catch` |
| 5 | Response lỗi không đồng nhất | Chuẩn hóa về `{ message: "..." }` |
| 6 | Không validate ObjectId | Dùng `mongoose.Types.ObjectId.isValid()` |
| 7 | `userId` trong body dễ bị spoof | Validate + fallback hợp lệ |

---

## Cải tiến Frontend Flutter đã thực hiện

| # | Vấn đề | Giải pháp |
|---|--------|-----------|
| 1 | `baseUrl` hardcoded lặp lại | Tạo `ApiConstants.baseUrl` tập trung |
| 2 | Gọi `http` trực tiếp trong mỗi màn hình | Tạo `ApiService` singleton (GET/POST/PUT/DELETE) |
| 3 | `userId` hardcoded trong nhiều chỗ | Tạo `UserService` quản lý SharedPreferences |
| 4 | Xử lý lỗi không đồng nhất | `ApiException` với `statusCode` + `message` |
| 5 | Không timeout | `ApiConstants.timeout = 15s` |
| 6 | Không có kiểm tra kết nối | Bắt `SocketException` trong `ApiService` |

---

## File đã tạo / cập nhật

### Backend
- `package.json` — thêm `bcrypt`, `validator`
- `models/User.js` — thêm `pre('save')` hash + `comparePassword()`
- `routes/authRoutes.js` — hash password, validate, ẩn password
- `routes/userRoutes.js` — validate ObjectId, `.select('-password')`
- `routes/journeyRoutes.js` — thêm try-catch
- `routes/experienceRoutes.js` — chuẩn hóa lỗi
- `routes/tourRoutes.js` — chuẩn hóa lỗi
- `routes/bookingRoutes.js` — validate ObjectId, chuẩn hóa lỗi
- `routes/blogRoutes.js` — chuẩn hóa lỗi
- `routes/attractionRoutes.js` — chuẩn hóa lỗi

### Frontend
- `lib/constants/api_constants.dart` — endpoint constants + baseUrl
- `lib/services/api_service.dart` — tầng HTTP tập trung
- `lib/services/user_service.dart` — quản lý userId qua SharedPreferences
- Refactor **18 màn hình** để dùng `ApiService` + `ApiConstants` + `UserService`

---

## Cách chạy lại sau khi cập nhật

```bash
cd Du_An/fellow4u_backend
npm install        # cài bcrypt, validator
npm run dev        # hoặc node server.js

cd Du_An/fellow4u
flutter pub get
flutter run

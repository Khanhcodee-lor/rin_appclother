# 🛍️ FashionFlow - E-commerce Ecosystem (Mobile & Web)

![Flutter Version](https://img.shields.io/badge/Flutter-3.19-02569B?logo=flutter)
![State Management](https://img.shields.io/badge/State_Management-Riverpod_2.0-blue)
![Architecture](https://img.shields.io/badge/Architecture-Clean_Arch_+_Feature_First-green)
![Backend](https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase)

> **Một dự án Full-stack Flutter thực tế: Ứng dụng mua sắm cho khách hàng (Mobile) và Trang quản trị cho người bán (Web) trên cùng một Codebase.**

## 📸 Screenshots & Demo

| Customer App (Mobile) | Admin Dashboard (Web) |
|:---:|:---:|
| <img src="assets/screenshots/mobile_home.png" width="250" alt="Mobile Home"> | <img src="assets/screenshots/web_dashboard.png" width="400" alt="Web Dashboard"> |
| *Giao diện lướt sản phẩm, chọn size/màu và đặt hàng.* | *Quản lý doanh thu, kho hàng và xử lý đơn hàng.* |

*(Lưu ý: Thay thế đường dẫn ảnh demo của bạn vào đây)*

---

## 🌟 Điểm nổi bật (Key Highlights)

Dự án này không chỉ là một UI Demo, nó tập trung giải quyết các vấn đề kỹ thuật thực tế:

* **Cross-platform Logic:** Chia sẻ 100% logic (Business Layer & Data Layer) giữa Mobile App và Web Admin.
* **Complex UI Handling:** Xử lý logic chọn biến thể sản phẩm (Product Variants - Màu/Size) phức tạp: *Tự động disable size nếu màu đó hết hàng.*
* **Performance Optimization:** Sử dụng `Riverpod` + `Hooks` để tối ưu render, `CachedNetworkImage` để xử lý danh sách ảnh lớn.
* **Secure & Scalable:** Phân quyền User/Admin chặt chẽ bằng Firebase Security Rules.

---

## 🛠 Tech Stack & Libraries

Dự án sử dụng các công nghệ hiện đại nhất của hệ sinh thái Flutter (2024):

### Core
* **Framework:** Flutter (Dart 3.x)
* **State Management:** [Riverpod](https://riverpod.dev/) (với Code Generation `@riverpod`)
* **Navigation:** [GoRouter](https://pub.dev/packages/go_router) (Hỗ trợ Deep linking & Web URLs)
* **Responsive:** `flutter_screenutil` (Mobile) & `LayoutBuilder` (Web)

### Backend (Firebase)
* **Authentication:** Google Sign-In, Email/Password.
* **Firestore:** NoSQL Database (Realtime updates).
* **Storage:** Quản lý hình ảnh sản phẩm.

### Utilities & Code Quality
* **Code Gen:** `Freezed`, `JsonSerializable`, `Riverpod Generator` (Type-safe models & providers).
* **Linting:** `flutter_lints` (Tuân thủ Clean Code).
* **Format:** `intl` (Tiền tệ VND, Date format).

---

## 🏗 Architecture (Kiến trúc dự án)

Dự án áp dụng **Clean Architecture** kết hợp **Feature-first** (Chia thư mục theo tính năng) để đảm bảo tính mở rộng (Scalability).

```text
lib/
├── core/                  # Các cấu hình dùng chung (Constants, Theme, Router)
├── features/              # CHIA THEO TÍNH NĂNG
│   ├── auth/              # Đăng nhập/Đăng ký
│   ├── products/          # Quản lý sản phẩm (List, Detail)
│   │   ├── data/          # Repository, API implementation
│   │   ├── domain/        # Models (Freezed), Entities
│   │   └── presentation/  # Widgets, Screens, Providers
│   ├── cart/              # Giỏ hàng & Checkout
│   └── admin/             # Web Dashboard (Thống kê, CRUD)
├── shared/                # Các Widget tái sử dụng (Button, Input, Badge)
└── main.dart              # Entry point & Config
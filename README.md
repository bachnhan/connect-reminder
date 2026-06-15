# Connect Reminder (Nhắc Nhở Kết Nối) 🔔

Connect Reminder là ứng dụng di động iOS native giúp người dùng duy trì kết nối với những người thân yêu, bạn bè, hoặc đối tác quan trọng thông qua hệ thống nhắc nhở và quản lý liên lạc cá nhân.

Ứng dụng được thiết kế tối giản, tập trung vào trải nghiệm mượt mà, sử dụng thiết kế **Glassmorphism**, quản lý dữ liệu offline hoàn toàn qua `UserDefaults` và hỗ trợ cấu hình dự án tự động bằng `XcodeGen`.

---

## 🛠️ Yêu cầu Hệ thống & Thiết lập

### 1. Công cụ Yêu cầu
*   **macOS** (phiên bản mới nhất)
*   **Xcode 15+** (Hỗ trợ SDK iOS 17+)
*   **XcodeGen** (Trình sinh dự án Xcode từ file cấu hình YAML)
    *   Cài đặt qua Homebrew:
        ```bash
        brew install xcodegen
        ```

### 2. Thiết lập & Khởi động
Dự án không commit file `ConnectReminder.xcodeproj` nhị phân lên Git. Thay vào đó, bạn sử dụng script tự động để sinh dự án và chạy:

```bash
# Sinh file xcodeproj và khởi chạy trên Simulator
./start_simulator.sh
```

Hoặc thực hiện thủ công:
```bash
# Sinh dự án Xcode
xcodegen generate

# Biên dịch dự án cho Simulator
xcodebuild -project ConnectReminder.xcodeproj -scheme ConnectReminder -sdk iphonesimulator build
```

---

## 📂 Cấu trúc Thư mục

*   `ConnectReminder/`: Mã nguồn chính của ứng dụng Swift/SwiftUI.
    *   `ConnectReminderApp.swift`: Điểm khởi chạy chính (App Entry Point).
    *   `AppState.swift`: Lớp quản lý trạng thái tập trung (`@Observable` AppState) hỗ trợ tự động lưu/khôi phục từ `UserDefaults`.
    *   `Models.swift`: Định nghĩa các kiểu dữ liệu, Enums, và logic decay trạng thái.
    *   `NotificationManager.swift`: Lớp quản lý thông báo đẩy cục bộ (Local Push Notifications).
    *   `SoundManager.swift`: Bộ tổng hợp âm thanh PCM wav trực tiếp trong bộ nhớ.
    *   `Views/`: Thư mục chứa các View SwiftUI cấu thành giao diện:
        *   `OnboardingView.swift`: Màn hình thiết lập ban đầu.
        *   `MainDashboardView.swift`: Giao diện dashboard hợp nhất một màn hình.
        *   `AddConnectionView.swift`: Form thêm mới liên lạc.
        *   `ContactDetailView.swift`: Màn hình chi tiết, lịch sử tương tác và chỉnh sửa liên lạc.
        *   `ProfileView.swift`: Thẻ thông tin cá nhân.
        *   `SettingsView.swift`: Cấu hình âm thanh và xóa dữ liệu.
*   `ConnectReminderTests/`: Bộ kiểm thử đơn vị (Unit Tests) sử dụng framework Swift Testing.
*   `ConnectReminderUITests/`: Bộ kiểm thử giao diện tự động.
*   `.agents/`: Các skills, commands và workflow dành cho AI Coding Assistants.
*   `docs/`: Tài liệu đặc tả kỹ thuật, schema dữ liệu và quy chuẩn code.

---

## 🔒 Quy chuẩn Bảo mật & Gia cố (Hardening)

Dự án áp dụng quy tắc an toàn dữ liệu nghiêm ngặt:
*   **Giới hạn ký tự đầu vào:** Tránh vỡ giao diện bằng cách áp dụng bộ lọc độ dài chuỗi thông qua `.onChange`.
*   **Không ép kiểu không an toàn:** Tránh sập ứng dụng (runtime crash) do tràn số (integer overflow) bằng cách kiểm tra phạm vi trước khi ép kiểu `Double` sang `Int`.
*   **Lưu trữ an toàn:** Không lưu trữ API keys hoặc mật khẩu của người dùng trong code hoặc `UserDefaults`.

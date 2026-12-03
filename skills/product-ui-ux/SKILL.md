---
name: product-ui-ux
description: Thiết kế, dựng mới hoặc làm lại giao diện web và mobile theo người dùng, hệ thiết kế và stack của dự án đang mở. Dùng khi làm UI/UX, biểu mẫu, dashboard, website, luồng nghiệp vụ hoặc kiểm thử giao diện.
---

# Thiết kế và kiểm thử giao diện theo dự án

## Hiểu dự án

- Đọc chỉ dẫn workspace và `DESIGN.md` hoặc tài liệu sản phẩm nếu có. Xác định người dùng, tác vụ chính, thiết bị và các màn bị ảnh hưởng. Kiểm tra hệ component, token, tài sản, mẫu tương tự và cách chạy hiện có.
- Nếu có Figma, mockup hoặc ảnh đã duyệt, dùng thiết kế đó làm chuẩn cho phần nhìn thấy. Với màn hiện có, xem bản đang chạy hoặc ảnh đủ mới để ghi lại trạng thái và hành vi cần giữ. Khi hướng thiết kế còn mở, dùng `frontend-design` để chọn bố cục, typography, màu và mật độ phù hợp với sản phẩm.

## Xây một hệ thiết kế nhất quán

- Tổ chức màn theo ngữ cảnh, tác vụ chính và phản hồi. Dùng chữ, khoảng cách, màu và hình ảnh phục vụ mục đích của màn. Ưu tiên ngôn ngữ của người dùng và các điều khiển quen thuộc với nền tảng.
- Tái dùng component và token của dự án. Với đợt làm lại nhiều màn, áp dụng hướng mới vào một màn hoặc luồng đại diện trước và dùng kết quả để chuẩn hóa các mẫu lặp lại. Ghi các quyết định cần duy trì vào tài liệu thiết kế của dự án khi được giao.
- Tích hợp qua kiến trúc và dữ liệu hiện có. Giữ đúng hành vi, quyền, điều hướng và hợp đồng dữ liệu ngoài phần được yêu cầu thay đổi. Thiết kế luồng chính cùng các trạng thái tải, rỗng, lỗi, thử lại và xác nhận có liên quan. Giữ focus, khả năng đọc, tương phản và thao tác bằng bàn phím hoặc cảm ứng.

## Xác minh bản chạy

- Dùng các bước xác minh theo stack của `dev-flow`. Nếu đang làm theo `dev-flow`, tiếp tục từ bước xác minh của tác vụ hiện tại. Với web, mở bản chạy bằng trình duyệt tích hợp của Antigravity hoặc Chrome DevTools nếu có. Xem ở kích thước đích và một kích thước hẹp hơn phù hợp. Thử tác vụ chính, các trạng thái quan trọng, bàn phím và lỗi console hoặc mạng khi liên quan. Với mobile, dùng simulator hoặc thiết bị sẵn có để kiểm thao tác, bàn phím và vùng an toàn.
- Chụp trước và sau khi làm lại giao diện nếu có bản chạy. Chạy lệnh dự án phù hợp với thay đổi. Khi giao kết quả, ghi màn, kích thước, luồng đã thử, ảnh và những phần còn chờ xác minh.

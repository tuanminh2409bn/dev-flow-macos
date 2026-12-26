# Bộ công cụ UI trên Mac mini M4

<a id="shared-skills"></a>
## Dùng chung skill giữa Codex và Antigravity

Trên máy dùng chung, giữ `dev-flow` và `product-ui-ux` tại `~/.agents/skills`. Trong `~/.gemini/config/skills.json`, thêm hai tên này vào `include_only` của mục trỏ đến thư mục đó. Giữ các tên khác và mọi cấu hình riêng. Ví dụ tối thiểu cho [cấu hình chia sẻ của Antigravity](https://antigravity.google/docs/customization-discovery/)

```json
{
  "entries": [
    {
      "path": "~/.agents/skills",
      "include_only": ["dev-flow", "product-ui-ux"]
    }
  ]
}
```

Kiểm tra và sao lưu hai bản riêng nếu có trong `~/.gemini/config/skills` trước khi chuyển chúng ra ngoài thư mục này. Bản riêng có thể che bản dùng chung. Giữ nguyên `frontend-design` và các skill khác.

Sau khi cập nhật repo, chạy `./install.sh` một lần cho nguồn chung. Đối chiếu `config/AGENTS.md` với `~/.codex/AGENTS.md` và `~/.gemini/config/GEMINI.md` riêng, giữ quy tắc cá nhân. Không chạy lại lệnh cài Antigravity mặc định trong cấu hình dùng chung vì lệnh đó tạo bản riêng.

Dùng `python3 scripts/doctor.py --target codex` để kiểm tra nguồn chung. Khi dùng `--target antigravity --skill-dir "$HOME/.agents/skills/dev-flow"`, doctor kiểm tra cả ba skill tại thư mục chung. Kiểm tra thêm `frontend-design` riêng nếu có và xác nhận các skill trong **Customizations → Installed**. Doctor không xác nhận ứng dụng đã nạp manifest.

## Quy trình Codex ngày 14 tháng 12 năm 2026

Dùng [hướng dẫn toàn cục](../config/AGENTS.md) cùng [quy trình theo dự án](agents-workflow.md). Với UI, gửi bản xuất thiết kế hoặc ảnh đã duyệt, tái sử dụng thành phần của dự án và kiểm tra bản chạy với trình duyệt sẵn có, Chrome DevTools hoặc thiết bị đích. Đã gỡ Figma MCP và shadcn MCP khỏi Codex. Trình cài của kho không cài MCP.

## Hồ sơ lịch sử ngày 3 tháng 12 năm 2026

Phần dưới và [bản ghi JSON](../config/mac-mini-ui.json) mô tả lần kiểm tra cũ. Không dùng chúng để suy ra trạng thái hiện tại, khôi phục kết nối hay cấp quyền. Không kiểm tra lại bản cài Antigravity trong lần cập nhật Codex này.

Kiểm tra ngày 3 tháng 12 năm 2026 trên macOS 26.7.2 (25G332), Apple M4. Codex chạy trong ứng dụng ChatGPT 26.1123.92249 với CLI 0.173.0-alpha.4.1. Antigravity App dùng bản 2.37.0.

## Bắt đầu một tác vụ

Gõ `$dev-flow` trong Codex hoặc `/dev-flow` trong Antigravity, sau đó mô tả người dùng, tác vụ chính và màn hình cần làm. Khi dựng mới hoặc thiết kế lại, `dev-flow` chọn `product-ui-ux`. Nếu đã có thiết kế được duyệt, gửi kèm ảnh hoặc liên kết đến frame Figma.

## Skill trên hai ứng dụng

| Thành phần | Trạng thái đã kiểm tra |
| --- | --- |
| `dev-flow`, `product-ui-ux`, `frontend-design` | Cả hai ứng dụng nhận đủ 3 skill. Nội dung ở các thư mục cài mặc định trùng với repo. |
| Hướng dẫn toàn cục | Codex dùng `AGENTS.md`, Antigravity dùng `GEMINI.md`. Cả hai khớp mẫu của repo. |
| Agent Skills 0.6.17 | Cả hai đã bật đủ 25 skill theo [bản khóa](../config/specialists.lock.json). Codex dùng marketplace `dev-flow-specialists`, Antigravity dùng plugin `agent-skills`. |
| Design Taste Frontend 2.5.1, Impeccable 4.10.0, UI UX Pro Max | Codex và Antigravity cùng đọc một bản của từng skill trong `~/.agents/skills`. Antigravity chọn đúng ba tên qua `~/.gemini/config/skills.json`. |

Codex trả về đủ 6 skill lập trình và thiết kế cùng 25 skill chuyên sâu qua `skills/list` sau khi quét lại. Trong Antigravity, mục **Customizations → Installed** hiển thị 6 skill, hướng dẫn toàn cục và plugin chuyên sâu. Các tiện ích riêng của từng ứng dụng gồm Expo 1.15.4 trên Codex (Expo MCP đang chờ đăng nhập), plugin Chrome DevTools 1.10.1 với 6 skill và trình duyệt tích hợp trên Antigravity.

## MCP phục vụ thiết kế

| MCP | Codex | Antigravity App |
| --- | --- | --- |
| Chrome DevTools 1.13.0 | `list_pages` trả về trang trình duyệt. | App nạp 33 công cụ. Chạy thử lệnh stdio từ cấu hình bằng `list_pages` thành công. Có thêm `--isolated` để hai ứng dụng có thể chạy Chrome cùng lúc với hai hồ sơ riêng. |
| shadcn 4.23.0 | Tìm thấy `button` trong registry `@shadcn`. | App nạp 7 công cụ. Chạy thử lệnh stdio từ cấu hình và tìm thấy cùng component. |
| Figma từ xa | `whoami` xác nhận phiên đã đăng nhập. | Đã xác thực trên cùng endpoint. Trong **MCP Servers**, app hiển thị **Sign out** và **51 tools enabled**. |

[Bản ghi cấu hình của máy](../config/mac-mini-ui.json) lưu phiên bản Node, lệnh khởi chạy, tham số theo ứng dụng, endpoint Figma và dấu kiểm SHA-256 của ba skill bên ngoài. Khi đối chiếu với cấu hình đang chạy, thay `${HOME}` bằng đường dẫn thư mục người dùng. Dấu kiểm của mỗi cây skill được tính theo thứ tự đường dẫn tương đối, ghép đường dẫn UTF-8, một byte NUL và 32 byte SHA-256 của nội dung từng tệp, rồi lấy SHA-256 của toàn bộ chuỗi. Bỏ qua `.git`, `.DS_Store` và `__pycache__`.

## Kiểm tra lại

- Chạy `python3 scripts/doctor.py --require-specialists` trong repo để so sánh các skill chính, hướng dẫn toàn cục và gói chuyên sâu với bản cài của cả hai ứng dụng.
- Mở danh sách skill và chạy `codex mcp list` trên Codex. Trong Antigravity, mở **Customizations → Installed → MCP Servers** để xem số công cụ đã nạp hoặc yêu cầu xác thực. Figma xác thực riêng cho từng ứng dụng.
- Thử `list_pages`, tra `button` trong `@shadcn` và gọi `whoami` để kiểm lại từng kết nối. Quyền đọc một frame cụ thể phụ thuộc vào tài khoản và tệp Figma.

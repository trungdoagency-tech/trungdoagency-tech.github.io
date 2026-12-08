# Khảo sát sử dụng AI

Trang khảo sát tĩnh (GitHub Pages) lưu câu trả lời vào Supabase.

- `index.html` – phiếu khảo sát, ai cũng điền được, không cần đăng nhập.
- `admin.html` – báo cáo tổng hợp, chỉ email admin khai báo trong cơ sở dữ liệu xem được dữ liệu.
- `supabase-setup.sql` – tạo bảng và quyền (chạy 1 lần).

## Cài đặt

1. Tạo project miễn phí tại https://supabase.com
2. **SQL Editor** → New query → dán `supabase-setup.sql` → **Run**.
3. **Project Settings → API**: copy *Project URL* và *anon public key* vào `config.js`.
4. **Authentication → URL Configuration**:
   - Site URL: `https://trungdoagency-tech.github.io/admin.html`
   - Redirect URLs: thêm đúng URL trên.

Link gửi mọi người: https://trungdoagency-tech.github.io/
Link báo cáo: https://trungdoagency-tech.github.io/admin.html

Đổi email admin: sửa 2 dòng email trong `supabase-setup.sql` rồi chạy lại SQL.


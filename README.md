# Đăng ký khám sơ tuyển - Vercel + Supabase + Resend

## Source hiện có
- `index.html`, `style.css`, `form.js`: biểu mẫu người đăng ký.
- `api/submit.js`: lưu hồ sơ vào Supabase và gửi email qua Resend.
- `supabase/schema.sql`: tạo bảng hồ sơ, bật RLS.
- `vercel.json`: cấu hình function.

## Thiết lập
1. Tạo Supabase project tại https://supabase.com/.
2. Chạy `supabase/schema.sql` trong SQL Editor.
3. Tạo Resend API key và xác minh domain gửi tại https://resend.com/.
4. Import repo này vào https://vercel.com/.
5. Vercel > Project > Settings > Environment Variables, thêm:
   - `SUPABASE_URL`: Project URL
   - `SUPABASE_SERVICE_ROLE_KEY`: service role/secret key (chỉ lưu phía server, tuyệt đối không commit)
   - `RESEND_API_KEY`: Resend API key
   - `TO_EMAIL`: email nhận thông báo
   - `FROM_EMAIL`: địa chỉ gửi thuộc domain đã xác minh
6. Redeploy.

## Lưu ý
Đây là biểu mẫu tham khảo, không phải cổng thông tin chính thức của cơ quan nhà nước. Không thu thập bệnh án, chẩn đoán hay dữ liệu sức khỏe nhạy cảm. Trước khi công khai cần bổ sung CAPTCHA/rate limiting, chính sách quyền riêng tư, thời hạn lưu trữ và quy trình xóa dữ liệu.

## Phần quản trị
Bản commit đầu tiên triển khai form + API + database schema. Trang Admin Dashboard và phân quyền quản trị sẽ được bổ sung ở bước tiếp theo; không nên công khai quản trị cho đến khi có Auth + RLS policy đã kiểm thử.
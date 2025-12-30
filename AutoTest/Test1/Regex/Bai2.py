import re
# 2.Tìm tất cả số điện thoại (gồm đúng 10 số, chia bởi dấu -)
phone_text = "Liên hệ 091-234-5678 hoặc 123-4567-890 để được tư vấn. Gọi 987-654-3210 ngay!"

pattern = r'\b(\d{3}-\d{3}-\d{4}|\d{3}-\d{4}-\d{3})\b'

phone = re.findall(pattern, phone_text)

print("Số điện thoại hợp lệ gồm đúng 10 số chia bởi dấu '-':", phone)


# \b	Ranh giới từ – đảm bảo không bắt giữa một chuỗi dài hơn
# (\d{3}-\d{3}-\d{4}	Nhóm đầu tiên: 3 số – 3 số – 4 số (ví dụ: 123-456-7890)
# `	`
# \d{3}-\d{4}-\d{3})	Nhóm thứ hai: 3 số – 4 số – 3 số (ví dụ: 123-4567-890)
# \b	Ranh giới từ kết thúc
# ()	Gom nhóm để sử dụng chung hoặc truy xuất từng phần nếu cần
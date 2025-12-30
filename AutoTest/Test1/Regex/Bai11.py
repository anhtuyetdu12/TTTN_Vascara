import re

email_text = "Liên hệ qua email: support@example.com, admin@domain.org hoặc hello.world123@gmail.com."

pattern = r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'

emails = re.findall(pattern, email_text)

print("Các email tìm được:", emails)


# [a-zA-Z0-9._%+-]+	Tên người dùng (trước @), gồm chữ, số, ., _, %, +, -
# @	Dấu @ bắt buộc
# [a-zA-Z0-9.-]+	Tên miền
# \.	Dấu chấm ngăn cách giữa tên miền và đuôi
# [a-zA-Z]{2,}	Đuôi miền (như com, org, net,...) – tối thiểu 2 chữ

# [a-zA-Z0-9._%+-]+	Tên email (username) – chứa:
# – chữ thường: a-z	
# – chữ hoa: A-Z	
# – số: 0-9	
# – dấu ., _, %, +, -	
# 👉 dấu + ngoài cùng nghĩa là ít nhất 1 ký tự	
# @	Dấu @ bắt buộc phân cách giữa username và domain
# [a-zA-Z0-9.-]+	Tên miền (domain): gồm chữ, số, dấu . hoặc -
# 👉 Không chứa ký tự đặc biệt như #, !, v.v.	
# \.	Dấu chấm phân cách giữa domain và đuôi
# [a-zA-Z]{2,}	Đuôi miền như: com, org, net, vn, edu, ...
# → Phải có ít nhất 2 ký tự	
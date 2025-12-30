import re

dirty_text = "Hello! This is test123 #2025."

pattern = r'[^a-zA-Z]'
clean_text = re.sub(pattern, '', dirty_text)

print("Chuỗi sau khi loại bỏ ký tự không phải chữ cái:", clean_text)

# r'...'	Đây là raw string trong Python — giúp giữ nguyên các ký tự \
# [a-zA-Z]	Một lớp ký tự, nghĩa là:

# a-z: mọi chữ cái thường
# sub : thay thế cho các ký tự không khớp với chuỗi
# subn : thay thế và trả về tuple(chuỗi mới, số lượng được thay thế)

# A-Z: mọi chữ cái in hoa |
# | [^...] | Dấu ^ đứng đầu trong [] nghĩa là phủ định (không thuộc nhóm này) |
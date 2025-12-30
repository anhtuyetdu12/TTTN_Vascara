import re

urls = ["https://www.google.com", "http://facebook.com", "https://news.yahoo.com"]

pattern = r'https?://(?:www\.|news\.)?([a-zA-Z0-9-]+)\.'

for url in urls:
    match = re.search(pattern, url)
    if match:
        print(f"{url} ➜ {match.group(1)}")
        

# https?://	Khớp http:// hoặc https://
# `(?:www.	news.)?`
# ([a-zA-Z0-9-]+)	Bắt tên miền chính (chỉ chữ cái, số, gạch ngang)
# \.	Sau tên miền là dấu chấm (trước .com, .org,...)

# ([a-zA-Z0-9-]+)	Đây là capturing group số 1 – dùng dấu ngoặc () để ghi nhớ giá trị khớp được
# match.group(1)	Trả về giá trị đã khớp trong nhóm 1
# match.group(0)	Trả về toàn bộ chuỗi khớp với regex (cả http, tên miền, v.v.)

# https?	Khớp với "http" hoặc "https" (dấu ? nghĩa là chữ "s" có hoặc không có)
# ://	Khớp đúng dấu hai chấm và hai gạch chéo :// (sau http)
# (?:...)	Non-capturing group – nhóm không cần lấy giá trị ra
# www\.	Khớp với chuỗi "www."
# news\.	Hoặc "news."
# `(?:www.	news.)?`
# ([a-zA-Z0-9-]+)	✅ Nhóm cần trích – khớp với tên miền chính, gồm:
# – chữ cái thường hoặc hoa	
# – chữ số	
# – hoặc dấu -	
# \.	Khớp với dấu chấm sau tên miền (trước .com, .org, v.v.)
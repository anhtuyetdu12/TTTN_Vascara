import re

postal_codes = ["70000", "123456", "ABCDE", "00000", "7500"]

pattern = r'^\d{5}$'  

for code in postal_codes:
    if re.fullmatch(pattern, code):
        print(f"{code} Mã hợp lệ")
    else:
        print(f"{code} Mã không hợp lệ")
        
# ^	Bắt đầu chuỗi — khớp từ đầu chuỗi trở đi
# \d	Một chữ số (0–9)
# {5}	Lặp lại đúng 5 lần
# $	Kết thúc chuỗi — khớp đến hết chuỗi
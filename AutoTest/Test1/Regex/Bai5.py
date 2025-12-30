import re

passwords = ["Abc12345", "abcdef", "ABC123456", "abcD1"]
pattern = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$'

for pw in passwords:
    if re.match(pattern, pw):
        print(f"{pw} Mạnh")
    else:
        print(f"{pw} Yếu")
        
# ^	Bắt đầu chuỗi
# (?=.*[a-z])	Lookahead: trong chuỗi phải có ít nhất một chữ thường
# (?=.*[A-Z])	Lookahead: trong chuỗi phải có ít nhất một chữ in hoa
# (?=.*\d)	Lookahead: trong chuỗi phải có ít nhất một chữ số
# .{8,}	Bất kỳ ký tự nào (trừ dòng mới), ít nhất 8 ký tự
# $	Kết thúc chuỗi

# (?=...)	Positive Lookahead – yêu cầu điều kiện bên trong phải tồn tại
# .*[a-z]	Bắt đầu từ đầu chuỗi, duyệt qua bất kỳ ký tự nào đến khi gặp [a-z]

# match : tìm kiếm từ đầu chuỗi (giống như là chuỗi có kí tự hoặc dấu nào thì phải tìm từ đầu đến 
# cuối luôn )

# (?=...)	Positive Lookahead	Khớp nếu sau vị trí hiện tại là đoạn phù hợp với ...(phía trước)
# (?<=...)	Positive Lookbehind	Khớp nếu trước vị trí hiện tại là đoạn phù hợp với ...(phía sau)

#    Tôi có 2 con mèo và 1 con chó và sữa tươi
#                  |
#      Lookahead       Lookbehind
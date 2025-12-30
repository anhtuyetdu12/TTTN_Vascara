import re

capital_text = "Today is a good day. My name is Hoa. How are you?"

pattern = r'\s*([A-Z][a-z]*)'

sentences = re.split(r'[.!?]\s*', capital_text)

capital_words = []

for sentence in sentences:
    match = re.match(pattern, sentence)
    if match:
        capital_words.append(match.group(1))

print("Từ viết hoa đầu câu:", capital_words)

# \s*	Khớp với 0 hoặc nhiều ký tự khoảng trắng đầu dòng hoặc sau dấu chấm
# ([A-Z][a-z]*)	Nhóm 1: bắt 1 từ viết hoa:

# [A-Z] là chữ cái in hoa đầu tiên

# [a-z]* là 0 hoặc nhiều chữ thường theo sau |
# | () | Dùng để gom nhóm và lấy ra từ viết hoa khớp đầu tiên |
# [.!?]	Khớp với một trong các dấu chấm câu ., !, ?
# \s*	Khớp với 0 hoặc nhiều khoảng trắng sau dấu câu

# Tách câu	re.split(r'[.!?]\s*', ...)
# Lấy từ viết hoa đầu câu	re.match(r'\s*([A-Z][a-z]*)')
# Lưu từ phù hợp	.group(1)

# append() là phương thức của list (danh sách) dùng để thêm một phần tử vào cuối danh sách.
# [.!?]	Lớp ký tự: khớp với một trong các dấu câu sau:
# . (dấu chấm)
# ! (dấu chấm than)
# ? (dấu hỏi) |
# | \s* | 0 hoặc nhiều ký tự khoảng trắng theo sau, bao gồm:
# khoảng trắng
# tab
# xuống dòng |
import re

number_text = "Nhiệt độ hôm nay là -10.5 độ, hôm qua là 25 và ngày mai có thể là -3."
pattern = r'[-+]?\d+(\.\d+)?'

numbers = re.findall(pattern, number_text)

matches = re.finditer(r'[-+]?\d+(?:\.\d+)?', number_text)
results = [match.group() for match in matches]

print("Các số tìm được:", results)



# [-+]?	Dấu - hoặc + đầu số (tùy chọn)
# \d+	Một hoặc nhiều chữ số (phần nguyên)
# (\.\d+)?	Phần thập phân (tùy chọn): dấu chấm + ít nhất 1 số

# r'...'	Chuỗi raw trong Python – giữ nguyên ký tự \, tránh phải gõ \\.
# [-+]?	Một ký tự - hoặc + xuất hiện 0 hoặc 1 lần (dấu số tuỳ chọn).
# \d+	Một hoặc nhiều chữ số liên tiếp (phần nguyên).
# (\.\d+)?	Nhóm tuỳ chọn:
# • \. – dấu chấm thập phân.
# • \d+ – một hoặc nhiều chữ số theo sau.
# Cả nhóm xuất hiện 0 hoặc 1 lần, nên phần thập phân có thể có hoặc không.
# (ngoặc tròn)	Tạo capturing group (nhóm 1) chứa phần thập phân nếu có.
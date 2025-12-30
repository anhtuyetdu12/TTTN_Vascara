import re

dates = ["18/06/2025", "31/13/2022", "00/12/2020", "5/6/2020"]
pattern = r'^(0?[1-9]|[12][0-9]|3[01])/(0?[1-9]|1[0-2])/\d{4}$'

for date in dates:
    if re.match(pattern, date):
        print(f"{date} Định dạng hợp lệ ")
    else:
        print(f"{date} Định dạng không hợp lệ")
        

# ^	Bắt đầu chuỗi
# `(0?[1-9]	:   01 hoặc 1, 01,02,03,...09   -> có số 0 hoặc không có số 0 đều được
# [12][0-9]	: [12] là số 1,2  -> 10,11,12...19  20,21,22,...29
# 3[01]	Ngày 30 hoặc 31   [01] là số 0,1
# /	Dấu gạch phân tách giữa ngày và tháng
# `(0[1-9]	1[0-2])`
# 0[1-9]	Tháng từ 01 → 09
# 1[0-2]	Tháng 10, 11, 12
# /	Dấu gạch phân tách giữa tháng và năm
# \d{4}	Năm gồm đúng 4 chữ số (ví dụ 2025, 1999)
# $	Kết thúc chuỗi
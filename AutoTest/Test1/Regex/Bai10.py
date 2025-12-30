import re

nums = ["3.14", "0.5", "10.0", ".", "3.", "abc", "-1.2"]
pattern = r'^[0-9]+\.[0-9]+$'

for num in nums:
    if re.match(pattern, num):
        print(f"{num}  Hợp lệ")
    else:
        print(f"{num}  Không hợp lệ")
        
        
        
# ^	Bắt đầu chuỗi
# [0-9]+	Một hoặc nhiều chữ số trước dấu chấm
# \.	Dấu chấm thập phân
# [0-9]+	Một hoặc nhiều chữ số sau dấu chấm
# $	Kết thúc chuỗi

# * : 0 hoặc 1 kí tự hoặc lớn hơn 1 kí tự
# + : 1 hoặc nhiều 1 kí tự trở lên
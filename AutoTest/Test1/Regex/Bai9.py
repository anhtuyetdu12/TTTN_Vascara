import re

hashtag_text = "Tôi yêu #Python và #MachineLearning, bạn có thích #AI không?"
pattern = r'#\w+'

hashtags = re.findall(pattern, hashtag_text)
print("Các hashtag tìm được:", hashtags)

# #	Ký tự bắt buộc đầu tiên (dấu thăng)
# \w+	Một hoặc nhiều ký tự từ a-z, A-Z, 0-9 hoặc dấu gạch dưới _
# Tìm hashtag	r'#\w+'
# Tìm hashtag kể cả có dấu tiếng Việt	r'#[^\s#]+' (tùy mở rộng thêm)
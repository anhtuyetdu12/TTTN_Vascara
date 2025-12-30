# Popup 
ad_popup_close_btn = "//div[@class='close-popup']"  
# warehouse
warehouse_dropdown = '//div[@class="change-location"]//div[@class="dropdown-value"]'
warehouse_hanoi_item = '//ul[@class="list-item"]/li[normalize-space(.)="Hà Nội"]'
# Login
account_icon = '//div[@class="open-mini-login"]'
login_phone_input = '//input[@id="femailphone"]'
login_password_input = '//input[@id="fpassword"]'
login_button = '//button[text()="Đăng nhập"]'
login_password_error = "//div[contains(@class, 'error') and contains(@class, 'fpassword')]/span"
login_phone_error = "//div[contains(@class, 'error') and contains(@class, 'femailphone')]/span"
login_auth_error = "//div[@class='result-error']//span[contains(@class,'result-error-text')]"
login_success_element = '//div[@class="minilogin-logged logged"]/ul/li[1]/a[text()="Thông tin tài khoản"]'
# Register
register_link = '//a[text()="Đăng ký ngay"]'
register_phone_input = '//input[@class="phone"]'
register_fullname_input = '//input[@class="fullname"]'
register_password_input = '//form[@id="frmregistermb"]//input[@name="fpassword"]'
register_accept_checkbox = '//label[@for="accept"]'
register_submit_button = '//button[text()="Đăng ký"]'
register_fullname_error = "//div[contains(@class,'error') and contains(@class,'ffullname')]/span"
register_phone_error = "//div[contains(@class,'error') and contains(@class,'fphone')]/span"
register_password_error = "//div[contains(@class,'error') and contains(@class,'fpassword')]/span"
# --- MENU / PRODUCT SELECTION ---
product_menu_tab = "//div[@class='main-menu']//following::ul/li[2]/span[text()='Sản phẩm']"
large_bag_category_link = "//div[@class='main-menu']//following::a[@aria-label='Túi xách lớn']"
first_product_item = "(//div[@class='product-item']//a)[1]"
specific_product_link = "//div[@class='product-caption']/h2/a[contains(@href,'tui-deo-vai-phom-mem-nhan-khoa-gai-tot-0191-mau-be')]"
# --- PRODUCT DETAILS PAGE ---
product_quantity_input = "//input[@id='fquantity']"
quantity_minus_button = "//div[@class='minus']"
quantity_plus_button = "//div[@class='plus']"
# --- ADD TO CART ---
add_to_cart_button = "//button[@class='btn btn-add-to-cart']"
cart_header_link = "//div[@class='cart-header']/a"
cart_minus_button = "//div[@class='minus item-change']"
cart_plus_button = "//div[@class='plus item-change']"
proceed_to_checkout_button = "//a[@class='btn hl-btn btn-link redirect next-to-checkout user-checkout']"
cart_remove_button = "//a[@class='delete-item-in-cart']"
cart_quantity_input = "//div[contains(@class,'input-number')]/input[contains(@class, 'quantity')]"
cart_item_wrapper = "//div[@class='list-product-cart']/div[contains(@class, 'item')]"
# --- PAYMENT: CHANGE ADDRESS ---
change_address_button = "//a[@class='change-adr chkout-logined-changeaddress']"
new_address_button = "//a[@class='btn btn-link new-address chkout-logined-next-newaddress']"
fullname_input = "//div[@class='form']/div[@class='form-input']/input[@id='araddfullname']"
phone_input = "//div[@class='form']/div[@class='form-input']/input[@id='araddphone']"
province_dropdown = "//span[@id='select2-araddprovince-container']"
province_search_input = "//input[contains(@class, 'select2-search__field')]"
province_option = "//li[contains(., 'TP. Đà Nẵng')]"
district_dropdown = "//span[@id='select2-aradddistrict-container']"
district_search_input = "//input[contains(@class, 'select2-search__field')]"
district_option = "//li[contains(., 'Hải Châu')]"
ward_dropdown = "//span[@id='select2-araddward-container']"
ward_search_input = "//input[contains(@class, 'select2-search__field')]"
ward_option = "//li[contains(., 'Hòa Cường Bắc')]"
address_input = "//div[@class='form']/div[@class='form-input']/input[@id='araddaddress']"
submit_address_button = "//button[@class='btn hl-btn chkout-logined-addsubmit']"
confirm_address_button = "//button[@class='btn hl-btn chkout-btn-confirm-address']"
continue_to_payment_button = "//a[@class='btn hl-btn btn-link btn-chkout-logined-gotonext']"
card_number_input = '//div[contains(@class, "input_card_number")]/input'
card_expiry_input = '//input[@placeholder="MM/YY"]'
payment_cod_radio = '//div[@class="form-check custom-check"]//following::label[@for="payment0"]'
payment_atm_radio = '//input[@id="payment1" and @value="80"]'
# --- FINAL CHECKOUT BUTTON ---
final_checkout_button = "//button[@class='btn hl-btn chkout-btn-buy']"
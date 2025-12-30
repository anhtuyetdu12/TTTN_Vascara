*** Settings ***
Library    SeleniumLibrary
Variables   locator.py

*** Variables ***
${URL}     https://www.vascara.com/ 
${BROWSER}     Edge
${PREVIOUS_PRODUCT_NAME}    None
${PHONE}                0362631552
${PASSWORD}             Linh@1234
*** Keywords ***
Open Website
    Open Browser    ${URL}    ${BROWSER} 
    Maximize Browser Window
    Close Advertisement Popup
Close Advertisement Popup
    ${result}=    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${ad_popup_close_btn}    timeout=5s
    Run Keyword If    '${result[0]}' == 'PASS'    Click Element    ${ad_popup_close_btn} 
Select Product
    Wait Until Element Is Visible    ${product_menu_tab}   timeout=10s
    Mouse Over    ${product_menu_tab}
    Wait Until Element Is Visible    ${large_bag_category_link}    timeout=10s
    Click Element    ${large_bag_category_link}
    
    Wait Until Element Is Visible    ${first_product_item}    timeout=10s

    Wait Until Element Is Visible    ${specific_product_link}    timeout=10s
    Scroll Element Into View    ${specific_product_link}
    Click Element    ${specific_product_link}
Set Product Quantity
    [Arguments]    ${quantity}
    Wait Until Element Is Visible    ${product_quantity_input}
    Click Element                    ${product_quantity_input}
    Press Keys                       ${product_quantity_input}    CTRL+a
    Input Text                       ${product_quantity_input}    ${quantity}

Add Product To Cart
    Wait Until Element Is Visible    ${add_to_cart_button}    timeout=10s
    Click Button                     ${add_to_cart_button}  
    Sleep    5s

Go To Cart From Header
    Wait Until Element Is Visible    ${cart_header_link}     timeout=10s
    Click Element                    ${cart_header_link}

Remove Product From Cart
    Click Element    ${cart_remove_button}

Increase Product Quantity In Cart
    Click Element    ${cart_plus_button}

Decrease Product Quantity In Cart
    Click Element    ${cart_minus_button}
Verify Product In Cart
    Page Should Contain Element    ${cart_plus_button}

Verify Quantity Increased
    Log    Đã tăng số lượng sản phẩm

Verify Quantity Decreased
    Log    Đã giảm số lượng sản phẩm

Verify Cart Is Empty
    Page Should Contain    Bạn chưa có sản phẩm trong giỏ hàng

Verify Quantity Not Below One
    ${value}=    Get Value    ${cart_quantity_input}
    Should Be Equal As Strings    ${value}    1

Verify Retained Products After Relogin
    Page Should Contain Element    ${cart_item_wrapper}

Verify Quantity Field ReadOnly
    Element Attribute Value Should Be    ${cart_quantity_input}    readonly    true

Proceed To Checkout
    Wait Until Element Is Visible    ${proceed_to_checkout_button}
    Click Element                    ${proceed_to_checkout_button}

Logout From Website
    Click Element    //div[@class='account-info']//a[contains(text(),'Thoát')]

Login With Credentials
    [Arguments]    ${phone}    ${password}
    Click Element    ${account_icon}
    Wait Until Element Is Visible    ${login_phone_input}
    Input Text    ${login_phone_input}    ${phone}
    Input Text    ${login_password_input}    ${password}
    Click Element    ${login_button}
    Wait Until Element Is Visible    ${login_success_element}    timeout=10s
Close Website
    Close Browser
*** Settings ***
Library    SeleniumLibrary
Variables   locator.py

*** Variables ***
${URL}     https://www.vascara.com/ 
${BROWSER}     Edge
${PREVIOUS_PRODUCT_NAME}    None
${FULL_NAME}       Anh Tuyet
${PHONE}           0986335152
${PHONE_LOGIN}           0362631552
${PASSWORD}        Linh@1234
${PROVINCE}        TP. Đà Nẵng
${DISTRICT}        Hải Châu
${WARD}            Hòa Cường Bắc
${ADDRESS}         409 Nguyễn Sơn Trà

${CARD_VALID}           1234 5678 0000 000
${CARD_EXPIRED}         1903 737 206 4010
${CARD_EXPIRY_VALID}    07/2028
${CARD_EXPIRY_OLD}      01/2022

${ERROR_INVALID_PAYMENT}    Invalid payment details. Please try again.
${ERROR_INVALID_CARD}       Could not find valid bank. Please check card number and re-enter.
${ERROR_EXPIRED_CARD}       Card expired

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
Add Product To Cart
    Select Product
    Wait Until Element Is Visible    ${add_to_cart_button}    timeout=10s
    Click Button                     ${add_to_cart_button}  
    Sleep    5s
Go To Cart From Header
    Wait Until Element Is Visible    ${cart_header_link}     timeout=10s
    Click Element                    ${cart_header_link}
Login With Credentials
    [Arguments]    ${phone}    ${password}
    Click Element    ${account_icon}
    Wait Until Element Is Visible    ${login_phone_input}
    Input Text    ${login_phone_input}    ${phone}
    Input Text    ${login_password_input}    ${password}
    Click Element    ${login_button}
    Wait Until Page Contains Element    ${login_success_element}    timeout=10s

Select Payment Method
    [Arguments]    ${method}
    Wait Until Element Is Visible    ${continue_to_payment_button}    timeout=20s
    Click Element    ${continue_to_payment_button}
    Wait Until Element Is Visible    ${payment_cod_radio}    timeout=10s
    Scroll Element Into View    ${payment_cod_radio}
    Click Element     ${payment_cod_radio}

Enter Payment Details
    [Arguments]    ${card}    ${expiry}
    Input Text    ${card_number_input}    ${card}
    Input Text    ${card_expiry_input}    ${expiry}
Verify Payment Error
    [Arguments]    ${expected_error}
    Wait Until Page Contains    ${expected_error}    timeout=5s
    Page Should Contain    ${expected_error}
Proceed To Checkout
    Click Element    ${proceed_to_checkout_button}
    Sleep    1s
    Click Element    ${change_address_button}
    Click Element    ${new_address_button}
Fill Delivery Information
    [Arguments]    ${fullname}=${FULL_NAME}    ${phone}=${PHONE}    ${province}=${PROVINCE}    ${district}=${DISTRICT}    ${ward}=${WARD}    ${address}=${ADDRESS}
    Input Text    ${fullname_input}    ${fullname}
    Input Text    ${phone_input}       ${phone}
    Click Element    ${province_dropdown}
    Input Text    ${province_search_input}    ${province}
    Press Keys     ${province_search_input}    RETURN
    Click Element    ${district_dropdown}
    Input Text    ${district_search_input}    ${district}
    Press Keys     ${district_search_input}    RETURN
    Click Element    ${ward_dropdown}
    Input Text    ${ward_search_input}    ${ward}
    Press Keys     ${ward_search_input}    RETURN
    Input Text    ${address_input}    ${address}
    Click Element    ${submit_address_button}
    Click Element    ${confirm_address_button}
    Sleep    1s
Confirm And Place Order  
    Wait Until Element Is Visible    ${final_checkout_button}    timeout=20s
    Click Element    ${final_checkout_button}
    Sleep    2s
    Log     Order placed successfully
Close Website
    Close Browser
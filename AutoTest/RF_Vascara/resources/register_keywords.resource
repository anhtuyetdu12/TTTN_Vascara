*** Settings ***
Library    SeleniumLibrary
Variables   locator.py
Library    Collections
Library    String
Library    BuiltIn
Library    SeleniumLibrary
Library    OperatingSystem
*** Variables ***
${URL}     https://www.vascara.com/ 
${BROWSER}     Edge

${FULLNAME}              Huu Tri
${PHONE}                 0987226152
${PASSWORD}             Tri#223nguyen
${EMPTY_STRING}                   
${INVALID_PHONE}        0987abc099
${INVALID_PASSWORD}     nhTquynh
${SHORT_PASSWORD}       123
${SPECIAL_CHARACTERS_FULLNAME}   Ng@@yenVanAi
${PHONE_EXISTS}         0362631552
${FULLNAME_EXISTS}      Anh Tuyet
${PASSWORD_EXISTS}      Linh@1234

${ERROR_MESSAGE_LOCATOR_FULLNAME}    //div[@class="form-input"]//div[contains(@class,"error") and contains(@class,"ffullname")]/span
${ERROR_MESSAGE_LOCATOR_PHONE}    //div[@class="form-input"]//div[contains(@class,"error") and contains(@class,"fphone")]/span 
${ERROR_MESSAGE_LOCATOR_PASSWORD}   //div[@class="form-input"]//div[contains(@class, "error") and contains(@class, "fpassword")]/span

${EMPTY_PHONE_ERROR_MESSAGE}    Số điện thoại còn trống, vui lòng nhập đầy đủ                 #Thông tin còn trống, vui lòng nhập đầy đủ
${EMPTY_FULLNAME_ERROR_MESSAGE}    Họ và tên còn trống, vui lòng nhập đầy đủ                    # Thông tin còn trống, vui lòng nhập đầy đủ
${EMPTY_PASSWORD_ERROR_MESSAGE}    Mật khẩu còn trống, vui lòng nhập đầy đủ                     #Thông tin còn trống, vui lòng nhập đầy đủ

${ERROR_PASSWORD_TO_SHORT}     Mật khẩu ít nhất 8 kí tự bao gồm chữ hoa, chữ thường và số
${ERROR_PHONE_ALREADY_EXISTS}    Số điện thoại đã đăng ký tài khoản
${INCORRECT_PHONE_ERROR_MESSAGE}    Số điện thoại không đúng định dạng, vui lòng nhập lại

*** Keywords ***
Open Website
    Open Browser    ${URL}    ${BROWSER} 
    Maximize Browser Window
    Close Advertisement Popup
Close Advertisement Popup
    ${result}=    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${ad_popup_close_btn}    timeout=5s
    Run Keyword If    '${result[0]}' == 'PASS'    Click Element    ${ad_popup_close_btn}    
Register With Info
    [Arguments]    ${phone}    ${fullname}    ${password}
    Click Register Link
    Wait Until Element Is Visible    ${register_phone_input}     timeout=5s
    Input Text    ${register_phone_input}     ${phone}
    Wait Until Element Is Visible    ${register_fullname_input}  timeout=5s
    Input Text    ${register_fullname_input}  ${fullname}
    Wait Until Element Is Visible    ${register_password_input}  timeout=5s
    Input Text    ${register_password_input}  ${password}
    Wait Until Element Is Visible    ${register_accept_checkbox}  timeout=5s
    Click Element    ${register_accept_checkbox}
    Wait Until Element Is Visible    ${register_submit_button}  timeout=5s
    Click Element    ${register_submit_button}
    Sleep    2s

Click Register Link
    Click Element    ${account_icon}
    Click Element    ${register_link}
    Sleep    1s

Verify Registration Success
    Wait Until Element Is Visible    ${login_phone_input}    timeout=5s
    Page Should Contain Element      ${login_phone_input}
Wait For Error Message
   [Arguments]    ${locator}    ${expected_message}
    Wait Until Element Is Visible    ${locator}    timeout=5s
    ${actual_message}=    Get Text    ${locator}
    ${is_match}=    Evaluate    '${actual_message}' == '${expected_message}'
    IF    not ${is_match}
        Log    System message: "${actual_message}" does not match the expected: "${expected_message}"    level=WARN
        Fail    Error message mismatch.
    END

Close Website
    Close Browser
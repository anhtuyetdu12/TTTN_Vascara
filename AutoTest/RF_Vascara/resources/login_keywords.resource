*** Settings ***
Library    SeleniumLibrary
Variables   locator.py

*** Variables ***
${URL}     https://www.vascara.com/ 
${BROWSER}     Edge

${PHONE}                0362631552
${PASSWORD}             Linh@1234
${EMPTY_STRING}                   
${INVALID_PHONE}        0000000000
${WRONG_PASSWORD}       saiMatKhau123

${ERROR_MESSAGE_LOCATOR_PHONE}    //div[@class="form-input"]//div[contains(@class,"error") and contains(@class,"femailphone")]/span
${ERROR_MESSAGE_LOCATOR_PASSWORD}    //div[contains(@class, "form-input")]//div[contains(@class, "error") and contains(@class, "fpassword")]/span

${EMPTY_PHONE_ERROR_MESSAGE}   Số điện thoại còn trống, vui lòng nhập đầy đủ         #Thông tin còn trống, vui lòng nhập đầy đủ
${EMPTY_PASSWORD_ERROR_MESSAGE}      Mật khẩu còn trống, vui lòng nhập đầy đủ
${ERROR_PASSWORD_TO_SHORT}     Mật khẩu ít nhất 8 kí tự bao gồm chữ hoa, chữ thường và số.
${ERROR_PHONE_ALREADY_EXISTS}    Số điện thoại đã tồn tại.
${INVALID_PHONE_ERROR_MESSAGE}    Số điện thoại không đúng định dạng, vui lòng nhập lại
${INCORRECT_PASSWORD_ERROR_MESSAGE}     Thông tin đăng nhập không chính xác, vui lòng thử lại

*** Keywords ***
Open Website
    Open Browser    ${URL}    ${BROWSER} 
    Maximize Browser Window
    Close Advertisement Popup
Close Advertisement Popup
    ${result}=    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${ad_popup_close_btn}    timeout=5s
    Run Keyword If    '${result[0]}' == 'PASS'    Click Element    ${ad_popup_close_btn} 
Login With Credentials
    [Arguments]    ${phone}    ${password}
    Click Login Link
    Wait Until Element Is Visible    ${login_phone_input}    timeout=5s
    Input Text    ${login_phone_input}     ${phone}
    Input Text    ${login_password_input}  ${password}
    Click Element  ${login_button}
    Sleep    2s

Click Login Link
    Click Element    ${account_icon}
    Sleep    1s
Input Phone
    [Arguments]    ${phone}
    Click Login Link
    Input Text    ${login_phone_input}    ${phone}
    Click Element  ${login_button}
Input Login Password
    [Arguments]    ${password}
    Click Login Link
    Input Text    ${login_password_input}    ${password}
    Click Element  ${login_button}
Wait For Error Message
    [Arguments]    ${locator}    ${expected_message}
    Wait Until Element Is Visible    ${locator}    timeout=10s
    Element Text Should Be           ${locator}    ${expected_message}
Verify Login Success
    Wait Until Element Is Visible    ${login_success_element}    timeout=10s

Verify Login Error
    Wait Until Element Is Visible    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    timeout=5s
    Element Text Should Be           ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${INCORRECT_PASSWORD_ERROR_MESSAGE}
Close Website
    Close Browser
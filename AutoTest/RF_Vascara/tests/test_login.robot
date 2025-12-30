*** Settings ***
Library           SeleniumLibrary
Library           ../resources/locator.py
Resource          ../resources/login_keywords.resource
Suite Setup       Open Website
Suite Teardown    Close Website

*** Test Cases ***
Valid Login
    [Documentation]    Test valid login
    Login With Credentials     ${PHONE}    ${PASSWORD}
    Verify Login Success
    Sleep    2s

Empty Phone
    [Documentation]    Test empty Phone
    Input Login Password   ${PHONE}
    Wait For Error Message    ${EMPTY_PHONE_ERROR_MESSAGE}    ${ERROR_MESSAGE_LOCATOR_PHONE}
    Sleep    2s

Empty Password
    [Documentation]    Test empty password
    Input Phone   ${PHONE}
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${EMPTY_PASSWORD_ERROR_MESSAGE}
    Sleep    2s

Invalid Phone Format
    [Documentation]    Test invalid Phone format
    Input Phone    ${INVALID_PHONE}
    Input Login Password   ${PASSWORD}
    Wait For Error Message    ${EMPTY_PHONE_ERROR_MESSAGE}    ${INVALID_PHONE_ERROR_MESSAGE}
    Sleep    2s

Incorrect Password
    [Documentation]    Test login with incorrect password
    Input Phone    ${PHONE}
    Input Login Password   ${WRONG_PASSWORD}
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${INCORRECT_PASSWORD_ERROR_MESSAGE}
    Sleep    2s
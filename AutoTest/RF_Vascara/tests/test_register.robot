*** Settings ***
Library           SeleniumLibrary
Resource          ../resources/register_keywords.resource
Suite Setup       Open Website
Suite Teardown    Close Website

*** Test Cases ***
Valid Registration
    [Documentation]    Test valid registration
    Register With Info    ${PHONE}      ${FULLNAME}    ${PASSWORD}   
    Verify Registration Success
Empty Fullname
    [Documentation]    Test registration with empty fullname
    Register With Info   ${PHONE}       ${EMPTY_STRING}     ${PASSWORD}   
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_FULLNAME}    ${EMPTY_FULLNAME_ERROR_MESSAGE} 
    Sleep    2s
Empty Phone
    [Documentation]    Test registration with empty Phone
    Register With Info     ${EMPTY_STRING}       ${FULLNAME}     ${PASSWORD}   
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PHONE}    ${EMPTY_PHONE_ERROR_MESSAGE} 
    Sleep    2s

Empty Password
    [Documentation]    Test registration with empty password
    Register With Info     ${PHONE}       ${FULLNAME}     ${EMPTY_STRING}  
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${EMPTY_PASSWORD_ERROR_MESSAGE} 
    Sleep    2s

Password is too short
    [Documentation]    Test registration with Password less than 8 characters
    Register With Info    ${PHONE}       ${FULLNAME}    ${SHORT_PASSWORD}
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${ERROR_PASSWORD_TO_SHORT}
    Sleep    2s

Password is in wrong format
    [Documentation]    Test registration with Password is not strong enough
    Register With Info    ${PHONE}       ${FULLNAME}    ${INVALID_PASSWORD} 
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PASSWORD}    ${ERROR_PASSWORD_TO_SHORT}
    Sleep    2s

Password contains special characters
    [Documentation]    Test registration with Password contains special characters
    Register With Info     ${PHONE}       ${FULLNAME}   ${PASSWORD}   
    Verify Registration Success

Phone number is in wrong format
    [Documentation]   Test registration with phone number contains invalid characters
    Register With Info    ${INVALID_PHONE}     ${FULLNAME}     ${PASSWORD}   
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PHONE}    ${INCORRECT_PHONE_ERROR_MESSAGE}
    Sleep    2s

FullName contains special characters
    [Documentation]    Test registration with Names with special characters 
    Register With Info    ${PHONE}     ${SPECIAL_CHARACTERS_FULLNAME}      ${PASSWORD}   
    Verify Registration Success

Register with existing phone number
    [Documentation]    Test registration with  phone number has been previously registered
    Register With Info    ${PHONE_EXISTS}     ${FULLNAME_EXISTS}     ${PASSWORD_EXISTS}
    Wait For Error Message    ${ERROR_MESSAGE_LOCATOR_PHONE}    ${ERROR_PHONE_ALREADY_EXISTS} 
    Sleep    2s

*** Settings ***
Library           SeleniumLibrary
Library           ../resources/locator.py
Resource          ../resources/payment_keywords.resource
Suite Setup       Open Website
Suite Teardown    Close Website

*** Test Cases ***
Verify successful checkout with valid information
    Login With Credentials    ${PHONE_LOGIN}      ${PASSWORD}
    Add Product To Cart
    Go To Cart From Header
    Proceed To Checkout
    Fill Delivery Information    ${FULL_NAME}    ${PHONE}    ${PROVINCE}    ${DISTRICT}    ${WARD}    ${ADDRESS}
    Select Payment Method     COD
    Confirm And Place Order
    Log    Order placed successfully

Checkout with invalid payment info
    Login With Credentials    ${PHONE_LOGIN}      ${PASSWORD}
    Add Product To Cart
    Go To Cart From Header
    Proceed To Checkout
    Fill Delivery Information    ${FULL_NAME}    ${PHONE}    ${PROVINCE}    ${DISTRICT}    ${WARD}    ${ADDRESS}
    Select Payment Method     ATM
    Enter Payment Details     card=${CARD_VALID}     expiry=${CARD_EXPIRY_VALID}
    Confirm And Place Order
    Verify Payment Error      ${ERROR_INVALID_PAYMENT}

Checkout with invalid card number
    Login With Credentials    ${PHONE_LOGIN}      ${PASSWORD}
    Add Product To Cart
    Go To Cart From Header
    Proceed To Checkout
    Fill Delivery Information    ${FULL_NAME}    ${PHONE}    ${PROVINCE}    ${DISTRICT}    ${WARD}    ${ADDRESS}
    Select Payment Method     ATM
    Enter Payment Details     card=${CARD_VALID}     expiry=${CARD_EXPIRY_VALID}
    Confirm And Place Order
    Verify Payment Error      ${ERROR_INVALID_CARD}

Checkout with expired card
    Login With Credentials    ${PHONE_LOGIN}      ${PASSWORD}
    Add Product To Cart
    Go To Cart From Header
    Proceed To Checkout
    Fill Delivery Information    ${FULL_NAME}    ${PHONE}    ${PROVINCE}    ${DISTRICT}    ${WARD}    ${ADDRESS}
    Select Payment Method     ATM
    Enter Payment Details     card=${CARD_EXPIRED}     expiry=${CARD_EXPIRY_OLD}
    Confirm And Place Order
    Verify Payment Error      ${ERROR_EXPIRED_CARD}
*** Settings ***
Library           SeleniumLibrary
Library           ../resources/locator.py
Resource          ../resources/cart_keywords.resource
Suite Setup       Open Website
Suite Teardown    Close Website

*** Test Cases ***
Add Product To Cart
    [Documentation]    Verify the ability to add a product to the shopping cart
    Select Product
    Add Product To Cart
    Go To Cart From Header

Remove Product From Cart
    [Documentation]    Test the functionality of removing a product from the cart
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Remove Product From Cart
    Verify Cart Is Empty

View Cart Details
    [Documentation]    Test displaying detailed cart information
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Verify Product In Cart

Update Product Quantity
    [Documentation]    Verify that the product quantity can be updated in the cart
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Increase Product Quantity In Cart
    Decrease Product Quantity In Cart
    Verify Quantity Increased
    Verify Quantity Decreased

Verify Total Price Updates
    [Documentation]    Verify that total price updates correctly when quantity changes
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Increase Product Quantity In Cart

Verify Empty Cart Message
    [Documentation]    Verify that the cart shows message when empty
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Remove Product From Cart
    Verify Cart Is Empty

Prevent Quantity Below One
    [Documentation]    Verify that quantity cannot be reduced below 1 using the minus button
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Decrease Product Quantity In Cart
    Verify Quantity Not Below One

Verify Retained Cart After Relogin
    [Documentation]    Verify that items in the cart are retained after logout and login
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Logout From Website
    Login With Credentials    ${PHONE}    ${PASSWORD}
    Go To Cart From Header
    Verify Retained Products After Relogin

Verify Quantity Field Is ReadOnly
    [Documentation]    Verify that quantity input is read-only (cannot manually type value)
    Select Product
    Add Product To Cart
    Go To Cart From Header
    Verify Quantity Field ReadOnly

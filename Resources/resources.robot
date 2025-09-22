
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    https://www.saucedemo.com
${username}    standard_user
${password}    secret_sauce


*** Keywords ***

Open Website
    ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_argument    --headless
    Open browser    ${url}    chrome    options=${options}
    Maximize Browser Window

Login
    Input text    id:user-name    ${username}
    Input text    id:password     ${password}
    Click button    id:login-button

Add Products
    Click button    xpath: //*[@id="add-to-cart-sauce-labs-backpack"] 
    Click button    id: add-to-cart-sauce-labs-bolt-t-shirt

Checkout
    Click Link    xpath: //*[@id="shopping_cart_container"]/a
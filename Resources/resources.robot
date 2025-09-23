
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    https://www.saucedemo.com
${username}    standard_user
${password}    secret_sauce
${CHROME_ARG_HEADLESS}    --headless
${CHROME_ARG_NO_SANDBOX}    --no-sandbox
${CHROME_ARG_DISABLE_DEV_SHM}    --disable-dev-shm-usage


*** Keywords ***
Open Website
    # Initialize Chrome options using fully-qualified reference; import top-level selenium only
    ${options}=    Evaluate    selenium.webdriver.chrome.options.Options()    modules=selenium
    Call Method    ${options}    add_argument    ${CHROME_ARG_HEADLESS}
    Call Method    ${options}    add_argument    ${CHROME_ARG_NO_SANDBOX}
    Call Method    ${options}    add_argument    ${CHROME_ARG_DISABLE_DEV_SHM}
    # Let Selenium Manager handle the driver; just pass options
    Create WebDriver    Chrome    options=${options}
    Go To    ${url}
    Maximize Browser Window


Login
    Input text    id:user-name    ${username}
    Input text    id:password     ${password}
    Click button    id:login-button

Add Products
    Click button    id:add-to-cart-sauce-labs-backpack
    Click button    id:add-to-cart-sauce-labs-bolt-t-shirt

Checkout
    Wait Until Page Contains Element    css:#shopping_cart_container a    20s
    Click Element    css:#shopping_cart_container a
    Wait Until Location Contains    cart    20s
    Wait Until Page Contains Element    id:checkout    40s
    Click button    id:checkout
    Wait Until Page Contains Element    id:first-name    20s
    Input text    id:first-name    John
    Input text    id:last-name     Smith
    Input text    id:postal-code   12345
    Click button    id:continue
    Wait Until Page Contains Element    id:finish    20s
    Click button    id:finish
    Page Should Contain    Thank you for your order!


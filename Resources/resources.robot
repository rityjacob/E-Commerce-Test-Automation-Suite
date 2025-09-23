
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
    Wait Until Element Is Visible    css:#shopping_cart_container a    20s
    ${cart_link}=    Get WebElement    css:#shopping_cart_container a
    Run Keyword And Ignore Error    Click Element    css:#shopping_cart_container a
    ${on_cart}=    Run Keyword And Return Status    Page Should Contain Element    id:checkout    0s
    Run Keyword If    ${on_cart} == False    Execute Javascript    arguments[0].click();    ${cart_link}
    Wait Until Page Contains Element    id:checkout    40s
    Click button    id:checkout
    Wait Until Page Contains Element    id:first-name    20s
    Input text    id:first-name    John
    Input text    id:last-name     Smith
    Input text    id:postal-code   12345
    Click button    id:continue
    Wait Until Page Contains Element    id:finish    40s
    Wait Until Element Is Visible    id:finish    40s
    ${finish_btn}=    Get WebElement    id:finish
    Run Keyword And Ignore Error    Click button    id:finish
    ${finished}=    Run Keyword And Return Status    Page Should Contain    Thank you for your order!    0s
    Run Keyword If    ${finished} == False    Execute Javascript    arguments[0].scrollIntoView({behavior:'instant',block:'center'});    ${finish_btn}
    Run Keyword If    ${finished} == False    Execute Javascript    arguments[0].click();    ${finish_btn}
    Page Should Contain    Thank you for your order!


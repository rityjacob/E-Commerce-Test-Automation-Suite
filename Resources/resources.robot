
*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    https://www.saucedemo.com
${username}    standard_user
${password}    secret_sauce


*** Keywords ***
Open Website
    # Import Options class properly with modules=
    ${options}=    Evaluate    Options()    modules=selenium.webdriver.chrome.options
    Call Method    ${options}    add_argument    --headless=new
    Call Method    ${options}    add_argument    --no-sandbox
    Call Method    ${options}    add_argument    --disable-dev-shm-usage

    # Get ChromeDriver via webdriver-manager
    ${driver_path}=    Evaluate    ChromeDriverManager().install()    modules=webdriver_manager.chrome

    # Create WebDriver using correct driver and options
    Create WebDriver    Chrome    executable_path=${driver_path}    options=${options}
    Go To    ${url}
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
    Click button    id: checkout
    Input text    xpath: //*[@id="first-name"]    John
    Input text    xpath: //*[@id="last-name"]     Smith
    Input text    id: postal-code   12345
    Click button    id: continue
    Click button    xpath: //*[@id="finish"]
    Page Should Contain    Thank you for your order!



*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}    https://www.saucedemo.com
${username}    standard_user
${password}    secret_sauce


*** Keywords ***

Open Website
    # Get Chrome Options via importlib to avoid __import__ quirks
    ${options}=        Evaluate    __import__('importlib').import_module('selenium.webdriver.chrome.options').Options()
    Call Method        ${options}    add_argument    --headless
    Call Method        ${options}    add_argument    --no-sandbox
    Call Method        ${options}    add_argument    --disable-dev-shm-usage

    # Get a matching ChromeDriver path from webdriver-manager
    ${driver_path}=    Evaluate    __import__('importlib').import_module('webdriver_manager.chrome').ChromeDriverManager().install()

    # Create Selenium 4 Service object (modern way) with that driver
    ${Service}=        Evaluate    __import__('importlib').import_module('selenium.webdriver.chrome.service').Service
    ${service}=        Evaluate    ${Service}(executable_path=r"${driver_path}")    ${Service}

    # Create the driver via SeleniumLibrary using the service + options
    Create Webdriver   Chrome    service=${service}    options=${options}
    Go To              ${url}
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


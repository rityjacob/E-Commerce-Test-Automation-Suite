## E-Commerce Test Automation Suite

### Overview
Robot Framework test suite for end-to-end validation of the Sauce Demo e-commerce site. It uses SeleniumLibrary with Chrome in headless mode and includes resilient waits and JS-click fallbacks suitable for CI.

### Tech stack
- **Robot Framework**: keyword-driven test runner
- **SeleniumLibrary**: browser automation
- **Chrome + Selenium Manager**: automatic driver management (no manual chromedriver needed)

### Project structure
```
E-Commerce Test Automation Suite/
  Resources/
    resources.robot        # Keywords: browser setup, login, add to cart, checkout
  Testcases/
    E2E_testing.robot      # Test cases (E2E flow)
  Output/                  # Test results (log.html, report.html, output.xml)
  venv/                    # (optional) Python virtual environment
```

### Prerequisites
- Python 3.10+ recommended
- Google Chrome installed

### Setup
```bash
cd "E-Commerce Test Automation Suite"
python -m venv venv
source venv/bin/activate
pip install -U pip
pip install robotframework robotframework-seleniumlibrary selenium

# Verify
robot --version
```

### Run tests
- **Run all tests**
```bash
robot Testcases
```

- **Run a single test**
```bash
robot --test "Checkout and Complete Purchase" Testcases/E2E_testing.robot
```

- **Open results** (generated in the project root or `Output/` as configured)
  - `log.html`
  - `report.html`

### Headless vs headed
The suite runs Chrome headlessly by default. To run headed (visible browser), override the variable at runtime:
```bash
robot --variable CHROME_ARG_HEADLESS= Testcases
```

### CI notes
- Works on GitHub Actions Ubuntu runners with default Chrome. No custom driver setup required.
- The checkout navigation includes a JS-click fallback for the cart icon to avoid headless click flakiness.

Example job step:
```yaml
- name: Run Robot tests
  run: |
    python -m venv venv
    . venv/bin/activate
    pip install -U pip
    pip install robotframework robotframework-seleniumlibrary selenium
    robot --test "Checkout and Complete Purchase" Testcases/E2E_testing.robot
```

### Troubleshooting
- **NameError around `Options`/`ChromeOptions`**: Ensure `selenium` is installed and you are on the latest repo version. The suite uses `selenium.webdriver.chrome.options.Options()` via `Evaluate`.
- **Cart click does not navigate in CI**: Already mitigated with JS-click fallback. If it still occurs, increase timeouts or navigate directly to `https://www.saucedemo.com/cart.html` as a last resort.
- **Element not visible/timeouts**: The suite uses presence/visibility waits. Consider increasing wait durations or checking network stability in CI.

### Contributing
- Keep keywords clear and idempotent.
- Prefer reliable locators (`id:` when available), add waits near navigation.
- Test locally with the provided commands before opening PRs.

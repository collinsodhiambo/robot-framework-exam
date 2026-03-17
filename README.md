# Robot Framework Practical Exam (Full Stack Automation)

This project is a comprehensive full-stack test automation framework covering UI, API, and Mobile testing, built for the practical exam.

## Libraries Used
The following libraries are used in this framework:
* `robotframework` (Core framework)
* `robotframework-seleniumlibrary` (UI Automation)
* `robotframework-requests` (API Automation)
* `robotframework-appiumlibrary` (Mobile Automation)

## How to Install
1. Ensure you have Python 3 installed.
2. Clone this repository to your local machine.
3. Open your terminal and navigate to the project root directory.
4. Install the required dependencies by running:
   ```bash
   pip install -r requirements.txt
   ```
5. **Prerequisites:** * Ensure you have Google Chrome and the corresponding ChromeDriver installed for UI tests.
   * Ensure Appium Server and an Android Emulator are running for Mobile tests.

## How to Run Tests
To execute the entire test suite and generate reports in the custom `reports/` directory, run the following command from the project root:

```bash
robot -d reports tests/
```

To run specific test suites individually:
* **UI Tests:** `robot -d reports tests/ui/`
* **API Tests:** `robot -d reports tests/api/`
* **Mobile Tests:** `robot -d reports tests/mobile/`

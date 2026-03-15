*** Settings ***
Library             AppiumLibrary
Resource            ../variables/mobile_variables.robot

*** Keywords ***
Open Guard Application
    Open Application    ${APPIUM_SERVER}    
    ...                 platformName=${PLATFORM_NAME}    
    ...                 deviceName=${DEVICE_NAME}    
    ...                 app=${APP_PATH}
    ...                 automationName=UiAutomator2
    ...                 autoGrantPermissions=true

Close Guard Application
    Close Application

Navigate To Profile
    # Waits for the app to load and taps the Profile navigation element
    Wait Until Page Contains    Profile    15s
    Click Text                  Profile

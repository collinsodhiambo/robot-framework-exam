*** Settings ***
Library             SeleniumLibrary
Resource            ../variables/ui_variables.robot
Resource            ../locators/landing_locators.robot

*** Keywords ***
Open University Portal
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Implicit Wait    10s

Close University Portal
    Close Browser

Scroll To Member Form
    Scroll Element Into View    ${FORM_NAME_INPUT}

Fill Membership Form
    [Arguments]    ${name}    ${email}    ${phone}
    Input Text     ${FORM_NAME_INPUT}     ${name}
    Input Text     ${FORM_EMAIL_INPUT}    ${email}
    Input Text     ${FORM_PHONE_INPUT}    ${phone}

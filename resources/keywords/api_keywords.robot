*** Settings ***
Library               RequestsLibrary
Library               Collections
Library               String
Resource              ../variables/api_variables.robot

*** Keywords ***
Register A New User
    [Arguments]       ${payload}
    Create Session    api_session    ${API_BASE_URL}    verify=True
    ${headers}=      Create Dictionary    Content-Type=application/json
    ${response}=     POST On Session    api_session    ${REGISTER_URI}    json=${payload}    headers=${headers}    expected_status=any
    RETURN            ${response}

Login Existing User
    [Arguments]       ${payload}
    Create Session    api_session    ${API_BASE_URL}    verify=True
    ${headers}=      Create Dictionary    Content-Type=application/json
    ${response}=     POST On Session    api_session    ${LOGIN_URI}    json=${payload}    headers=${headers}    expected_status=any
    RETURN            ${response}

*** Settings ***
Documentation         API Automation for Register and Login
Resource              ../../resources/keywords/api_keywords.robot

*** Test Cases ***
TC01: Verify Successful User Registration
    [Documentation]   Validates status code and response body for Registration
    ${random_string}    Generate Random String  8   [LETTERS]
    ${payload}=      Create Dictionary    fname=Jackson     lname=Chacha   email=${random_string}@gmail.com    password=Pistol123!  Phone=+254712345678
    ${response}=     Register A New User    ${payload}
    
    # Validations required by the rubric
    Status Should Be    200    ${response}
    Log To Console      ${response.json()}

    ${response_body}=    Set Variable    ${response.json()}

    Should Be Equal     ${response_body['message']}     Registration successful
    ${userinfo}=     Set Variable    ${response_body['userdetails'][0]}
    ${email}=       Set Variable    ${userinfo['email']}

    Dictionary Should Contain Key    ${userinfo}    id
    ${userID}=      Set Variable     ${userinfo['id']}
    Dictionary Should Contain Key    ${userinfo}    fullname

    Set Suite Variable       ${SUITE_USERID}      ${userID}
    Set Suite Variable       ${SUITE_EMAIL}      ${email}

TC02: Verify Successful User Login
    [Documentation]   Validates status code and response body for Login
    ${payload}=      Create Dictionary    email=${SUITE_EMAIL}    password=Pistol123!
    ${response}=     Login Existing User    ${payload}
    
    # Validations required by the rubric
    Status Should Be    200    ${response}
    Log To Console      ${response.json()}

    ${response_body}=   Set Variable                    ${response.json()}
    ${userinfo}=        Set Variable                    ${response_body['userdetails'][0]}

    Should Be Equal     ${response.json()['message']}   Login success
    Should Be Equal     ${userinfo['id']}               ${SUITE_USERID}

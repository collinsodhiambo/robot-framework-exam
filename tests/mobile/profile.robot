*** Settings ***
Documentation       Mobile Automation for Guard App - Profile Section
Resource            ../../resources/keywords/mobile_keywords.robot
Test Setup          Open Guard Application
Test Teardown       Close Guard Application

*** Test Cases ***
TC01: Verify User Can View Profile Successfully
    [Documentation]    Positive Scenario: Profile page loads with user data
    Navigate To Profile
    Page Should Contain Text    Profile
    # Update this text if the default profile name differs
    Page Should Contain Text    Collins  

TC02: Verify Profile Edit Rejects Empty Name
    [Documentation]    Negative Scenario: Cannot save a profile with a blank name
    Navigate To Profile
    Click Text                  Edit
    # Clears the first text input field on the screen (usually the name)
    Clear Text                  xpath=//android.widget.EditText[@index='0']
    Click Text                  Save
    Page Should Contain Text    empty

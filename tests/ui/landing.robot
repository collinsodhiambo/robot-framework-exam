*** Settings ***
Documentation       UI Automation for University Testing Club
Resource            ../../resources/keywords/landing_keywords.robot
Test Setup          Open University Portal
Test Teardown       Close University Portal

*** Test Cases ***
TC01: Verify Page Title Is Not Empty
    ${title}=    Get Title
    Should Not Be Empty    ${title}

TC02: Verify Site Header Text Is Visible
    Element Should Be Visible    ${HEADER_TEXT}

TC03: Verify Navigation Menu 'About' Link Exists
    Element Should Be Visible    ${NAV_ABOUT}

TC04: Verify Hero Section Title Exists
    Element Should Be Visible    ${HERO_TITLE}

TC05: Verify 'Enroll Your School' Button Is Visible
    Element Should Be Visible    ${ENROLL_SCHOOL_BTN}

TC06: Verify 'About the Club' Section Loads
    Scroll Element Into View     ${ABOUT_SECTION}
    Element Should Be Visible    ${ABOUT_SECTION}

TC07: Verify 'Perks' Section Is Displayed
    Scroll Element Into View     ${PERKS_SECTION}
    Element Should Be Visible    ${PERKS_SECTION}

TC08: Verify 'Multimedia University' Is Listed
    Scroll Element Into View     ${MMU_CARD}
    Element Should Be Visible    ${MMU_CARD}

TC09: Verify Mentorship & Career Support Section Exists
    Scroll Element Into View     ${MENTORSHIP_SECTION}
    Element Should Be Visible    ${MENTORSHIP_SECTION}

TC10: Verify 'Become a Member' Form Name Field Is Editable
    Scroll To Member Form
    Input Text    ${FORM_NAME_INPUT}    Collins Test
    ${val}=      Get Value              ${FORM_NAME_INPUT}
    Should Be Equal    ${val}    Collins Test

TC11: Verify 'Become a Member' Form Email Field Is Editable
    Scroll To Member Form
    Input Text    ${FORM_EMAIL_INPUT}    collins@test.com
    ${val}=      Get Value               ${FORM_EMAIL_INPUT}
    Should Be Equal    ${val}    collins@test.com

TC12: Verify 'Become a Member' Form Phone Field Is Editable
    Scroll To Member Form
    Input Text    ${FORM_PHONE_INPUT}    0712345678
    ${val}=      Get Value               ${FORM_PHONE_INPUT}
    Should Be Equal    ${val}    0712345678

TC13: Verify Contact Email Is Displayed
    Scroll Element Into View     ${CONTACT_EMAIL}
    Element Should Be Visible    ${CONTACT_EMAIL}

TC14: Verify Social Media Links Exist
    Scroll Element Into View     ${SOCIAL_LINKEDIN}
    Element Should Be Visible    ${SOCIAL_LINKEDIN}

TC15: Verify Footer Copyright Year Is 2026
    Scroll Element Into View     ${FOOTER_COPYRIGHT}
    Element Should Be Visible    ${FOOTER_COPYRIGHT}
    Element Text Should Be       ${FOOTER_COPYRIGHT}    2026

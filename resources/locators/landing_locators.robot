*** Variables ***
${HEADER_TEXT}              xpath=//*[contains(text(), 'University Software Testing Club')]
${NAV_ABOUT}                xpath=//a[contains(text(), 'About')] | //*[contains(@class, 'nav')]//*[contains(text(), 'About')]
${HERO_TITLE}               xpath=//h2[contains(., 'University Testing Club')]
${ENROLL_SCHOOL_BTN}        xpath=//*[contains(text(), 'Enroll Your School')]
${ABOUT_SECTION}            xpath=//*[contains(text(), 'About the Club')]
${PERKS_SECTION}            xpath=//*[contains(text(), 'Perks for Software Testing Club')]
${MMU_CARD}                 xpath=//*[contains(text(), 'Multimedia University')]
${MENTORSHIP_SECTION}       xpath=//*[contains(text(), 'Mentorship & Career Support')]
${FORM_NAME_INPUT}          xpath=//input[contains(@placeholder, 'full name')]
${FORM_EMAIL_INPUT}         xpath=//input[contains(@placeholder, 'Email')]
${FORM_PHONE_INPUT}         xpath=//input[contains(@placeholder, '07XX')]
${FORM_UNI_DROPDOWN}        xpath=//select
${CONTACT_EMAIL}            xpath=//*[contains(text(), 'community@kiwamitech.com')]
${SOCIAL_LINKEDIN}          xpath=//*[contains(text(), 'LinkedIn')]
${FOOTER_COPYRIGHT}         id=year

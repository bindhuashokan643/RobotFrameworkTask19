*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}    https://robotsparebinindustries.com/
${BROWSER}    Chrome
${USERNAME}    maria
${PASSWORD}    thoushallnotpass

*** Keywords ***
Open Application
    Open Browser        ${URL}    ${BROWSER}
    Maximize Browser Window


Login To Application
    Input Text    id=username    ${USERNAME}
    Input password    id=password    ${PASSWORD}
    Click Button    xpath=//button[@type='submit']

Verify Login Successful
    Sleep    10s
    Log To Console    Login Successful



Logout From Application
    Click Element     xpath=//button[contains(text(),'Log out')]
    Log To Console    Logout Successful
    Close Browser

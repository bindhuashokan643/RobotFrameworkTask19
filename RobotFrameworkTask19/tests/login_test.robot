*** Settings ***
Resource    ../resources/keywords.robot

*** Test Cases ***
Verify User Can Login And Logout
    Open Application
    Login To Application
    Verify Login Successful
    Logout From Application

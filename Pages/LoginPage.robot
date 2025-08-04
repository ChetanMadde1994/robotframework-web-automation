*** Settings ***
Library    SeleniumLibrary
Resource    ../Resources/Variables.robot
Resource          ../Pages/LoginPage.robot


*** Keywords ***
Open Browser To Login Page
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Sleep    5s


Login With Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Page Contains Element    xpath=//input[@name='username']
    Input Text    xpath=//input[@name='username']    ${username}
    Input Text    xpath=//input[@name='password']    ${password}
    Click Button  xpath=//button[@type='submit']

Validate Login Success

    Wait Until Page Contains Element    xpath=//span[text()='Admin']    timeout=10s



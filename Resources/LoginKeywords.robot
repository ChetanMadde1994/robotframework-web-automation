*** Settings ***
Library    SeleniumLibrary
Resource    Variables.robot

*** Keywords ***
Open Browser Window
    Open Browser        ${URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element    xpath=//input[@name='username']

Login To OrangeHRM
    Input Text    xpath=//input[@name='username']    ${USERNAME}
    Input Text    xpath=//input[@name='password']    ${PASSWORD}
    Click Button  xpath=//button[@type='submit']
    Wait Until Page Contains Element    xpath=//span[text()='Admin']

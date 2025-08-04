*** Settings ***
Documentation     Valid Login Test for OrangeHRM Demo Site
Resource          ../Resources/Variables.robot
Resource          ../Pages/LoginPage.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser

*** Test Cases ***
Valid Login With Correct Credentials
    [Tags]    smoke    login
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Validate Login Success

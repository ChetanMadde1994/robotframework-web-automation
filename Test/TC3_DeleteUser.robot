*** Settings ***
Library           SeleniumLibrary
Library           Collections
Resource          ../Resources/Variables.robot
Resource          ../Pages/LoginPage.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser


*** Variables ***
${USERNAME_TO_DELETE}    Chetan12345


*** Test Cases ***
Delete User From OrangeHRM
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Validate Login Success
    Go To Admin Section
    Search User In Table    ${USERNAME_TO_DELETE}
    Delete User From Table    ${USERNAME_TO_DELETE}
    Validate User Deleted    ${USERNAME_TO_DELETE}


*** Keywords ***
Go To Admin Section
    Click Element    xpath=//span[text()='Admin']
    Wait Until Page Contains    System Users

Search User In Table
    [Arguments]    ${username}
    Input Text    xpath=//label[text()='Username']/../following-sibling::div//input    ${username}
    Click Button  xpath=//button[normalize-space()='Search']
    Wait Until Page Contains Element    xpath=//div[@role="cell"]/div[text()='${username}']    timeout=10s

Delete User From Table
    [Arguments]    ${username}
    Click Element    xpath=//div[@role="cell"]/div[text()='${username}']/../following-sibling::div[4]/div/button
    Wait Until Element Is Visible    xpath=//div[@role='document']
    Click Button    xpath=//button[normalize-space()='Yes, Delete']
    Wait Until Page Does Not Contain Element    xpath=//div[@role='row']/div[2][text()='${username}']    timeout=10s

Validate User Deleted
    [Arguments]    ${username}
    Input Text    xpath=//label[text()='Username']/../following-sibling::div//input    ${username}
    Click Button  xpath=//button[normalize-space()='Search']
    Wait Until Page Contains    No Records Found

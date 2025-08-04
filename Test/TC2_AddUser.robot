*** Settings ***
Library           SeleniumLibrary
Library           Collections
Resource          ../Resources/Variables.robot
Resource          ../Pages/LoginPage.robot

Suite Setup       Open Browser To Login Page
Suite Teardown    Close Browser


*** Variables ***
${EMP_NAME}        a
${NEW_USERNAME}    Chetan12345
${NEW_PASSWORD}    Test@1234


*** Test Cases ***
Add New User To OrangeHRM
    Login With Credentials    ${USERNAME}    ${PASSWORD}
    Validate Login Success
    Go To Admin Section
    Click Add Button
    Fill User Details
    Save User
    Validate User Added


*** Keywords ***
Go To Admin Section
    Click Element    xpath=//span[text()='Admin']
    Wait Until Page Contains    System Users

Click Add Button
    Click Button    xpath=//button[normalize-space()='Add']
    Wait Until Page Contains    Add User

Fill User Details
    Wait Until Element Is Visible    xpath=(//div[@class="oxd-select-wrapper"])[1]
    Click Element                    xpath=(//div[@class="oxd-select-wrapper"])[1]
    Click Element                    xpath=//div[@role='option']//span[text()='ESS']
    Input Text                       xpath=//input[@placeholder='Type for hints...']    ${EMP_NAME}
    Sleep                            4s
    Click Element                    xpath=//div[@role="listbox"]
    Input Text                       xpath=(//input[@class='oxd-input oxd-input--active'])[2]    ${NEW_USERNAME}
    Click Element                    xpath=(//div[@class="oxd-select-wrapper"])[2]
    Click Element                    xpath=//div[@role='option']//span[text()='Enabled']
    Input Password                   xpath=(//input[@type='password'])[1]    ${NEW_PASSWORD}
    Input Password                   xpath=(//input[@type='password'])[2]    ${NEW_PASSWORD}

Save User
    Click Button    xpath=//button[normalize-space()='Save']
    Wait Until Page Contains Element    xpath=//div[@role="row"]/div[2]    timeout=10s

Validate User Added
    @{usernames}=    Create List
    ${user_elements}=    Get Webelements    xpath=//div[@role="row"]/div[2]
    FOR    ${element}    IN    @{user_elements}
        ${username}=    Get Text    ${element}
        Append To List    ${usernames}    ${username}
    END
    Log    Usernames: ${usernames}
    Should Contain    ${usernames}    ${NEW_USERNAME}

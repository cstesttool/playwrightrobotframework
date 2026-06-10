*** Settings ***
Library    Browser

*** Test Cases ***
TC07 Tabs
    Open Browser    https://testautomationpractice.blogspot.com/  chromium
    ${parent}=    Get Page Ids
    Log To Console    Parent Page Id: ${parent}
    Sleep    2s
    Click    xpath=//*[text()='New Tab']
    Sleep    3s
    Switch Page    NEW
    ${url}=    Get Url
    Log To Console    New Tab URL: ${url}
    Sleep    2s
    Switch Page    ${parent}[0]
    ${url}=    Get Url
    Log To Console    Parent Tab URL: ${url}
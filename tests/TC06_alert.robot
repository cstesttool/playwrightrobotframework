*** Settings ***
Library    Browser

*** Test Cases ***
TC06 Alert
    Open Browser    https://testautomationpractice.blogspot.com/  chromium
    #${promise}=    Promise To  Wait For Alert    action=dismiss
    ${promise}=    Promise To  Wait For Alert    action=accept    prompt_input=Hello
    #Click    xpath=//*[@id='alertBtn']
    #Click    xpath=//*[@id='confirmBtn']
    Click    xpath=//*[@id='promptBtn']
    ${text}=    Wait For    ${promise}
    Log To Console    ${text}
    Sleep    5s
    Close Browser
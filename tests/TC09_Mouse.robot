*** Settings ***
Library    Browser

*** Test Cases ***
TC09 Mouse
    #Open Browser    https://testautomationpractice.blogspot.com/  chromium
    Open Browser    https://demo.guru99.com/test/simple_context_menu.html  chromium
    sleep    3s
    #Hover    xpath=//*[text()='Point Me']
    #sleep    3s
    #Hover    xpath=//*[text()='Mobiles']
    #sleep    3s
    #Click With Options    xpath=//*[text()='Copy Text']    clickCount=2
    #sleep    3s
    #Drag And Drop    xpath=//*[@id='draggable']    xpath=//*[@id='droppable']
    #sleep    3s
    #${text}=    Get Text    xpath=//*[@id='droppable']
    #Log To Console    ${text}
    Click    xpath=//*[text()='right click me']    button=right
    sleep    3s
    ${promise}=    Promise To  Wait For Alert    action=accept
    Click    xpath=//*[text()='Edit']
    sleep    3s
    ${text}=    Wait For    ${promise}
    Log To Console    ${text}
*** Settings ***
Library           Browser

*** Test Cases ***
verifying Locators Demo
    Open Browser    https://testautomationpractice.blogspot.com/    chromium
    Wait For Elements State    id=name    visible    5000
    Fill Text    id=name    John Doe
    Fill Text    css=[placeholder="Enter EMail"]    john.doe@example.com
    Fill Text    xpath=//*[@placeholder="Enter Phone"]    1234567890
    Click    css=[value="male"]
    Close Browser
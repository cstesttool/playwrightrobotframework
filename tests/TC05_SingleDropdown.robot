*** Settings ***
Library    Browser

*** Test Cases ***
TC05 Single Dropdown
    Open Browser    https://testautomationpractice.blogspot.com/  chromium
    Wait For Elements State    id=country    visible
    Select Options By    id=country    label    India
    Sleep    5s    
    Select Options By    id=country    value    uk
    Sleep    5s
    Select Options By    id=country    index    3
    Sleep    5s
    ${count}=    Get Element Count    xpath=//*[@id="country"]/option

    FOR   ${i}    IN RANGE    1    ${count}+1
        ${option}=    Get Text    xpath=//*[@id="country"]/option[${i}]
        Log To Console    ${option}
    END
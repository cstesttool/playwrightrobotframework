*** Settings ***
Library           Browser

*** Test Cases ***
Login with valid credentials
    Open Browser    https://demo.guru99.com/test/newtours/    chromium
    Close Browser
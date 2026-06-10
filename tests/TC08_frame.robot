*** Settings ***
Library    Browser


*** Test Cases ***
Frame Handling
    Open Browser    https://jqueryui.com/droppable/  chromium
    Sleep    3s
    Drag And Drop    css=iframe.demo-frame >>> #draggable    css=iframe.demo-frame >>> #droppable
    Sleep    5s
    
*** Settings ***
Library           Browser

*** Test Cases ***
verifying Static Table Demo
    Open Browser    https://testautomationpractice.blogspot.com/    chromium
    Wait For Elements State    css=[name="BookTable"]    visible    5000
    # Get the number of rows in the table
    ${rows}=    Get Element Count    css=[name="BookTable"] tbody tr
    Log To Console    Number of rows in the table: ${rows}
    # Get the number of columns in the table
    ${columns}=    Get Element Count    css=[name="BookTable"] tbody tr th
    Log To Console    Number of columns in the table: ${columns}
    # Get the number of cells in the table
    ${cells}=    Get Element Count    css=[name="BookTable"] tbody tr td
    Log To Console    Number of cells in the table: ${cells}
    # print complete table data
    FOR    ${row}    IN RANGE    2    ${rows}+1
        FOR    ${col}    IN RANGE    1    ${columns}+1
            ${cell_data}=    Get Text    css=[name="BookTable"] tbody tr:nth-child(${row}) td:nth-child(${col})
            Log To Console    Row ${row} Column ${col}: ${cell_data}
        END     
    END
    # ASSERTIONS
    ${books}=    Get Text    css=[name="BookTable"] tbody tr:nth-child(2) td:nth-child(1)
    Should Be Equal    ${books}    Learn Selenium
    Close Browser
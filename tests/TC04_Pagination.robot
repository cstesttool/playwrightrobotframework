*** Settings ***
Library           Browser

*** Variables ***
${URL}              https://testautomationpractice.blogspot.com/
${Search_value}    Router

*** Test Cases ***
verifying Pagination Demo
    Open Browser    https://testautomationpractice.blogspot.com/    chromium
    Wait For Elements State    css=#productTable    visible    5000
    # Get total number of pages
    ${total_pages}=    Get Element Count    xpath=//ul[@id='pagination']//li/a
    Log To Console    Total number of pages: ${total_pages}

    ${found}=    Set Variable    False
    # Loop through each page and search for the value
    FOR    ${page}    IN RANGE    1    ${total_pages}+1
        # Click on the page number
        Click    xpath=(//ul[@id='pagination']//li/a)[${page}]
        Wait For Elements State    css=#productTable    visible    5000
        
        # Get Rows
        ${rows}=    Get Element Count    css=#productTable tbody tr
        Log To Console    Number of rows on page ${page}: ${rows}
        # Loop through each row and check for the search value
        FOR    ${row}    IN RANGE    1    ${rows}+1
            ${cell_data}=    Get Text    css=#productTable tbody tr:nth-child(${row}) td:nth-child(2)
            Log To Console    Page ${page} Row ${row}: ${cell_data}
            IF    '${Search_value}' in '${cell_data}'
                Log To Console    Found '${Search_value}' on page ${page} row ${row}
                ${found}=    Set Variable    True
                Click    css=#productTable tbody tr:nth-child(${row}) td:nth-child(4) input
                Exit For Loop                
            END  
            
        END
        IF    ${found} == True
                Exit For Loop            
            END 
    END
    
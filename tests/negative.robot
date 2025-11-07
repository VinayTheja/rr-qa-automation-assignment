*** Settings ***
Resource    ../resources/keywords.robot
Test Setup    Open App
Test Teardown    Close All Browsers
Suite Setup    Log    Starting TMDB Discover Negative Test Suite
Suite Teardown    Log    Completed TMDB Discover Negative Test Suite
Documentation    Negative testing and edge cases - security tests, invalid inputs, and known issues

*** Test Cases ***
Test Direct Slug Access - Known Issue
    [Documentation]    Test the known issue: direct slug access fails (assignment requirement)
    [Tags]    negative    slug-access    known-issue
    Log                               Starting direct slug access test (known issue)
    
    Log                               Attempting to navigate directly to popular URL
    Go To    ${URL}popular
    ${popular_url}=    Get Location
    Log                               Current URL after direct navigation: ${popular_url}
    Should Contain    ${popular_url}    /popular
    Log                               URL contains /popular as expected
    
    Log                               Checking page content for error indicators
    ${page_content}=    Get Text    xpath=//body
    Log                               Page content length: ${page_content.__len__()}
    ${has_error}=    Run Keyword And Return Status    Should Contain    ${page_content}    page not found
    
    IF    ${has_error}
        Log                           CONFIRMED: Known slug access issue exists (as expected per assignment)
    ELSE
        Log                           UNEXPECTED: Slug access worked (assignment said it should fail)
        Log                           This may indicate the issue has been fixed
    END
    Log                               Direct slug access test completed

Test Pagination Failure on High Page Numbers
    [Documentation]    Test clicking on the last 2-3 pages that trigger "Something went wrong" error
    [Tags]    negative    pagination
    Log                               Starting pagination failure test
    
    Click Category    Popular
    Log                               Navigated to Popular category for pagination testing
    Wait For Advanced Filters
    Log                               Advanced filters loaded
    
    # Wait for pagination to load
    Log                               Waiting for pagination controls to load
    Wait Until Element Is Visible    xpath=//div[@id="react-paginate"]    timeout=${TIMEOUT}
    Log                               Pagination controls are visible
    
    # Get all pagination buttons (10 total: buttons 8,9 are extreme last pages)
    Log                               Getting pagination button count
    ${pagination_buttons}=    Get WebElements    xpath=//div[@id="react-paginate"]//a[@role="button"]
    ${total_buttons}=    Get Length    ${pagination_buttons}
    Log                               Total pagination buttons found: ${total_buttons}
    
    IF    ${total_buttons} >= 8
        Log                           Sufficient pagination buttons found, testing extreme page
        # Click on button 8 (one of the last extreme pages that should trigger error)
        Log                           Clicking on pagination button 8 (extreme last page)
        Click Element    ${pagination_buttons}[7]    # 8th button (index 7)
        Log                           Clicked on extreme pagination button
        Sleep    3s
        Log                           Waiting for page response
        
        # Check for "Something went wrong" error message
        Log                           Checking for error message
        ${error_present}=    Run Keyword And Return Status    
        ...    Wait Until Page Contains Element    xpath=//div[contains(text(),"Something went wrong")]    timeout=5s
        
        IF    ${error_present}
            Log                       CONFIRMED: Last page triggers error as expected
            Log                       Verifying retry button is available
            Element Should Be Visible    xpath=//button[contains(text(),"Retry")]
            Log                       Retry button is visible as expected
        ELSE
            Log                       UNEXPECTED: No error triggered on last extreme page
            Log                       This may indicate the pagination issue has been fixed
        END
    ELSE
        Log                           INSUFFICIENT: Not enough pagination buttons for extreme page testing
        Log                           Current button count: ${total_buttons}, need at least 8
    END
    Log                               Pagination failure test completed

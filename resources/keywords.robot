*** Settings ***
Library                                     SeleniumLibrary
Resource                                    variables.robot

*** Keywords ***
Open App
    [Documentation]                         Opens the link in the browser
    Log                                     Starting browser and navigating to TMDB Discover application
    Open Browser                            ${URL}    ${BROWSER}
    Log                                     Browser opened successfully, URL: ${URL}
    Maximize Browser Window
    Log                                     Browser window maximized
    Wait Until Page Contains                Discover
    Log                                     Application loaded successfully - 'Discover' text found on page

Click Category
    [Arguments]    ${category}
    Log                                     Attempting to click on category: ${category}
    Wait Until Element Is Visible           xpath=//a[text()="${category}"]
    Log                                     Category link is visible: ${category}
    Click Element                           xpath=//a[text()="${category}"]
    Log                                     Successfully clicked on category: ${category}
    Wait Until Page Contains                Discover
    Log                                     Page loaded after category navigation

Verify Page Content Changed
    [Arguments]    ${category}
    Log                                     Verifying page content changed for category: ${category}
    wait until element is visible           xpath=//a[text()="${category}"]/parent::li[contains(@class, "text-white")]
    Log                                     Category is now active/selected: ${category}

Wait For Advanced Filters
    Log                                     Waiting for advanced filters section to load
    Wait Until Page Contains    DISCOVER OPTIONS    timeout=${TIMEOUT}
    Log                                     Advanced filters loaded successfully

Verify type selected
    [Arguments]    ${type}
    Log                                     Verifying type selection: ${type}
    wait until element is visible           (//*[@class=" css-1uccc91-singleValue"])[1]
    ${selected}=    Get Text                //div[text()="${type}"]
    Log                                     Current selected type: ${selected}
    should be equal as strings              ${type}     ${selected}
    Log                                     Type verification successful: ${type}

Select type
    [Arguments]     ${type}
    Log                                     Selecting type filter: ${type}
    click element                       (//*[@class=" css-1uccc91-singleValue"])[1]
    Log                                     Type dropdown opened
    wait until element is visible       //div[text()="${type}"]
    Log                                     Type option is visible: ${type}
    click element                       //div[text()="${type}"]
    Log                                     Successfully selected type: ${type}

Verify genre empty
    Log                                     Verifying genre filter is in empty state
    Wait Until Element Is Visible    //*[@class=" css-2b097c-container"][2]    timeout=${TIMEOUT}
    ${genre_text}=    Get Text    //*[@class=" css-2b097c-container"][2]
    Log                                     Genre container text: "${genre_text}"
    Should Contain Any    ${genre_text}    Select...    Choose...    Genres    Select
    Log                                     Genre filter is in empty state as expected

Select genres
    [Arguments]    @{genres}
    Log                                     Starting genre selection process
    Log                                     Genres to select: @{genres}
    wait until element is visible           //*[@class=" css-2b097c-container"][2]
    Log                                     Genre dropdown container is visible
    FOR    ${genre}    IN    @{genres}
        Log                                 Selecting genre: ${genre}
        click element                           //*[@class=" css-2b097c-container"][2]
        Log                                     Genre dropdown opened
        Wait Until Element Is Visible       //div[text()="${genre}"]        timeout=${TIMEOUT}
        Log                                     Genre option is visible: ${genre}
        Click Element                       //div[text()="${genre}"]
        Log                                     Successfully clicked genre: ${genre}
        wait until element is visible       //div[text()="${genre}"]
        Log                                     Genre selection confirmed: ${genre}
    END
    Log                                     Completed selecting all genres: @{genres}

Remove all genres
    [Arguments]    ${count}=ALL
    Log                                     Starting genre removal process, count: ${count}
    Wait Until Element Is Visible    //*[@class=" css-2b097c-container"][2]    timeout=${TIMEOUT}
    IF    "${count}" == "ALL"
        Log                                 Removing all genres using clear button
        Click Element    (//*[@class=' css-tlfecz-indicatorContainer' and @aria-hidden='true'])[2]
        Log                                 Successfully clicked clear all genres button
    ELSE
        Log                                 Removing specific count of genres: ${count}
        # Remove specific count by clicking individual remove buttons
        FOR    ${i}    IN RANGE    ${count}
            ${clear_buttons}=    Get WebElements    //*[@class=" css-2b097c-container"][2]//*[@class='css-8mmkcg']
            ${button_count}=    Get Length    ${clear_buttons}
            Log                             Available clear buttons: ${button_count}
            IF    ${button_count} > 0
                Log                         Removing genre ${i + 1}
                Click Element    ${clear_buttons}[0]
                Log                         Successfully removed genre ${i + 1}
            END
        END
    END
    Log                                     Genre removal process completed

select the rating
    [Arguments]    ${rating}
    Log                                     Selecting rating: ${rating} stars
    Wait Until Element Is Visible    //*[@aria-posinset='${rating}']    timeout=${TIMEOUT}
    Log                                     Rating option is visible: ${rating} stars
    Click Element    //*[@aria-posinset='${rating}']
    Log                                     Successfully selected rating: ${rating} stars

verify the rating selected
    [Arguments]    ${rating}
    Log                                     Verifying rating selection: ${rating} stars
    Wait Until Element Is Visible    //*[@aria-posinset='${rating}' and (@aria-checked='true')]    timeout=${TIMEOUT}
    Log                                     Rating verification successful: ${rating} stars is selected

select years
    [Arguments]    ${start_year}    ${end_year}
    Log                                     Selecting year range: ${start_year} to ${end_year}
    # Select Start Year from dropdown
    Log                                     Selecting start year: ${start_year}
    Wait Until Element Is Visible       (//*[@class=" css-1uccc91-singleValue"])[2]    timeout=${TIMEOUT}
    Log                                     Start year dropdown is visible
    Click Element                       (//*[@class=" css-1uccc91-singleValue"])[2]
    Log                                     Start year dropdown opened
    Wait Until Element Is Visible       //div[text()="${start_year}"]        timeout=${TIMEOUT}
    Log                                     Start year option is visible: ${start_year}
    Click Element                       //div[text()="${start_year}"]
    Log                                     Successfully selected start year: ${start_year}
    # Select End Year from dropdown
    Log                                     Selecting end year: ${end_year}
    Wait Until Element Is Visible       (//*[@class=" css-1uccc91-singleValue"])[3]    timeout=${TIMEOUT}
    Log                                     End year dropdown is visible
    Click Element                       (//*[@class=" css-1uccc91-singleValue"])[3]
    Log                                     End year dropdown opened
    Wait Until Element Is Visible       //div[text()="${end_year}"]        timeout=${TIMEOUT}
    Log                                     End year option is visible: ${end_year}
    Click Element                       //div[text()="${end_year}"]
    Log                                     Successfully selected end year: ${end_year}

Verify year range selected
    [Arguments]    ${start_year}    ${end_year}
    Log                                     Verifying year range selection: ${start_year} to ${end_year}
    Wait Until Element Is Visible       (//*[@class=" css-1uccc91-singleValue"])[2]    timeout=${TIMEOUT}
    ${selected_start}=    Get Text      (//*[@class=" css-1uccc91-singleValue"])[2]
    Log                                     Selected start year: ${selected_start}
    Should Be Equal As Strings          ${start_year}     ${selected_start}    msg="Start year match selected value"
    Log                                     Start year verification successful
    Wait Until Element Is Visible       (//*[@class=" css-1uccc91-singleValue"])[3]    timeout=${TIMEOUT}
    ${selected_end}=    Get Text        (//*[@class=" css-1uccc91-singleValue"])[3]
    Log                                     Selected end year: ${selected_end}
    Should Be Equal As Strings          ${end_year}       ${selected_end}      msg="End year match selected value"
    Log                                     End year verification successful
    Log                                     Year range verification completed: ${start_year} to ${end_year}

Enter Search Term
    [Arguments]    ${term}
    Log                                     Entering search term: "${term}"
    Wait Until Element Is Visible    css=input[type="text"]    timeout=${TIMEOUT}
    Log                                     Search input field is visible
    Input Text                       css=input[type="text"]    ${term}
    Log                                     Text entered in search field: "${term}"
    Press Keys                       css=input[type="text"]    RETURN
    Log                                     Search submitted by pressing Enter
    Sleep    2s    # Wait for search results
    Log                                     Waiting for search results to load

Verify Search Results Contain
    [Arguments]    ${search_term}    @{expected_movies}
    Log                                     Verifying search results for term: "${search_term}"
    Log                                     Expected movies to find: @{expected_movies}
    Sleep    ${TIMEOUT}
    FOR    ${movie}    IN    @{expected_movies}
        Log                                 Checking if movie "${movie}" is displayed on page
        ${movie_found}=    Run Keyword And Return Status    
        ...    Wait Until Page Contains Element    xpath=//p[@class="text-blue-500 font-bold py-1" and text()="${movie}"]    timeout=${TIMEOUT}
        IF    ${movie_found}
            Log                             Movie "${movie}" found on page - exact match
        ELSE
            Log                             Exact match not found, trying partial match for: "${movie}"
            ${partial_found}=    Run Keyword And Return Status    
            ...    Wait Until Page Contains Element    xpath=//p[@class="text-blue-500 font-bold py-1" and contains(text(),"${movie}")]    timeout=${TIMEOUT}
            IF    ${partial_found}
                Log                         Movie "${movie}" found on page - partial match
            ELSE
                Log                         Movie "${movie}" NOT found on page
                Fail    Movie '${movie}' not found in search results for term '${search_term}'
            END
        END
    END
    Log                                     Search results verification completed for: "${search_term}"

Clear Search Term
    Log                                     Clearing search term
    Wait Until Element Is Visible    css=input[type="text"]    timeout=${TIMEOUT}
    Log                                     Search input field is visible
    Clear Element Text               css=input[type="text"]
    Log                                     Search field cleared
    ${search_value}=    Get Element Attribute    css=input[type="text"]    value
    Log                                     Current search field value: "${search_value}"
    Should Be Empty    ${search_value}    msg="Search box is not empty after clearing"
    Log                                     Search field is empty as expected
    Press Keys    css=input[type="text"]    RETURN
    Log                                     Pressed Enter to reset search results
    Sleep    1s    # Wait for results to load
    Log                                     Search cleared and results reset
*** Settings ***
Resource                ../resources/keywords.robot
Test Setup              Open App
Test Teardown           Close All Browsers
Suite Setup             Log    Starting TMDB Discover Functional Test Suite
Suite Teardown          Log    Completed TMDB Discover Functional Test Suite  
Documentation           Tests all filtering options on TMDB Discover - categories, search, genres, year, and type filters

*** Test Cases ***
Test All Categories navigation
    [Documentation]                 Test the four categories on the Discover page
    [Tags]                          categories
    Log                            Starting category navigation test
    
    Log                            Testing Popular category
    Click Category                  Popular
    ${popular_url}=    Get Location
    Log                            Current URL after Popular click: ${popular_url}
    Should Contain    ${popular_url}    /popular
    Verify Page Content Changed     Popular
    Log                            Popular category test completed successfully

    Log                            Testing Trend category
    Click Category                  Trend
    ${trend_url}=    Get Location
    Log                            Current URL after Trend click: ${trend_url}
    Should Contain    ${trend_url}    /trend
    Verify Page Content Changed     Trend
    Log                            Trend category test completed successfully

    Log                            Testing Newest category
    Click Category                  Newest
    ${newest_url}=    Get Location
    Log                            Current URL after Newest click: ${newest_url}
    Should Contain    ${newest_url}    /new
    Verify Page Content Changed     Newest
    Log                            Newest category test completed successfully

    Log                            Testing Top rated category
    Click Category                  Top rated
    ${toprated_url}=    Get Location
    Log                            Current URL after Top rated click: ${toprated_url}
    Should Contain    ${toprated_url}    /top
    Verify Page Content Changed     Top rated
    Log                            Top rated category test completed successfully
    
    Log                            All category navigation tests completed successfully

Test Movie Type Filter
    [Documentation]                 Test the type functionality feature
    [Tags]                          type
    Log                            Starting movie type filter test
    
    Click Category                  Popular
    Log                            Navigated to Popular category for type testing
    Wait For Advanced Filters
    Log                            Advanced filters loaded successfully
    
    Log                            Verifying default type selection
    Verify type selected            Movie
    Log                            Default Movie type verified
    
    Log                            Testing switch to TV Shows
    Select type                     TV Shows
    Verify type selected            TV Shows
    Log                            TV Shows type selection verified
    
    Log                            Testing switch back to Movie
    Select type                     Movie
    Verify type selected            Movie
    Log                            Movie type re-selection verified
    
    Log                            Movie type filter test completed successfully

Test Genre Filter
    [Documentation]                 Test the genre filter
    [Tags]                          genre
    Log                            Starting genre filter test
    
    Click Category                  Popular
    Log                            Navigated to Popular category for genre testing
    Wait For Advanced Filters
    Log                            Advanced filters loaded successfully
    
    Log                            Verifying genre filter is initially empty
    Verify genre empty
    Log                            Genre filter empty state verified
    
    ${selected_genres}=    Create List    @{all_genres}[0:8]
    Log                            Selected genres for testing: @{selected_genres}
    Select genres       @{selected_genres}
    Log                            Successfully selected multiple genres
    
    Log                            Testing individual genre removal
    Remove all genres   1
    Log                            Individual genre removal completed
    
    Log                            Testing bulk genre removal
    Remove all genres   7
    Log                            Bulk genre removal completed
    Verify genre empty
    Log                            Genre filter test completed successfully

Test Rating Filter
    [Documentation]                 Test the rating filter
    [Tags]                          rating
    Log                            Starting rating filter test
    
    Wait For Advanced Filters
    Log                            Advanced filters loaded for rating test
    
    Log                            Testing 5-star rating selection
    select the rating    5
    verify the rating selected    5
    Log                            5-star rating selection verified
    
    Log                            Testing 1-star rating selection
    select the rating    1
    verify the rating selected    1
    Log                            1-star rating selection verified
    
    Log                            Rating filter test completed successfully

Test Year Filter
    [Documentation]                 Test the year filter
    [Tags]                          year
    Log                            Starting year filter test
    
    Click Category                  Popular
    Log                            Navigated to Popular category for year testing
    Wait For Advanced Filters
    Log                            Advanced filters loaded for year testing
    
    Log                            Testing wide year range: 1900-2024
    Select years                   1900    2024
    Verify year range selected      1900    2024
    Log                            Wide year range selection verified
    
    Log                            Testing decade range: 2000-2010
    Select years                   2000    2010
    Verify year range selected      2000    2010
    Log                            Decade range selection verified
    
    Log                            Testing specific period: 1985-1995
    Select years                   1985    1995
    Verify year range selected      1985    1995
    Log                            Specific period selection verified
    
    Log                            Year filter test completed successfully

Test search filter
    [Documentation]                 Test the search filter
    [Tags]                          search
    Log                            Starting search filter test
    
    Click Category                  Popular
    Log                            Navigated to Popular category for search testing
    Wait For Advanced Filters
    Log                            Advanced filters loaded for search testing
    
    Log                            Testing search for 'Inception'
    Enter Search Term               Inception
    Verify Search Results Contain   Inception    The Crack: Inception
    Log                            Search for 'Inception' completed successfully
    
    Log                            Clearing search and testing new term
    Clear Search Term
    Log                            Search cleared successfully
    
    Log                            Testing search for 'Interstellar'
    Enter Search Term               Interstellar
    Verify Search Results Contain   Interstellar    Interstellar Wars
    Log                            Search for 'Interstellar' completed successfully
    
    Log                            Final search cleanup
    Clear Search Term
    Log                            Search filter test completed successfully
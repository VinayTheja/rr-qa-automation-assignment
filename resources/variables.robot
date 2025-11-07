*** Variables ***
# Application Configuration
${URL}                  https://tmdb-discover.surge.sh/
${BROWSER}              chrome
${TIMEOUT}              10s

# Test Data
@{all_genres}           Action      Adventure    Animation    Comedy    Crime    Documentary    Drama    Family   Kids    Mystery     News    Reality     Sci-Fi & Fantasy    Soap    Talk    War & Politics      Western

# Logging Configuration  
${LOG_LEVEL}            INFO
${CONSOLE_LOG}          True
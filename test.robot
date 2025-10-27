*** Settings ***
Library           SeleniumLibrary
Library           OperatingSystem
Library           DateTime
Suite Setup       Start Video Recording
Suite Teardown    Stop Video Recording
# ... other settings ...

*** Variables ***
# ... variables ...

*** Keywords ***
Start Video Recording
    [Documentation]    Inicia la grabación de video antes de la suite.
    # El script start_recording.sh ya maneja el nombre y la ruta por defecto
    # y guarda la ruta del video en el output del script
    ${VIDEO_FILE_PATH}=    Run And Return Standard Output    /usr/local/bin/start_recording.sh
    Log    Grabación iniciada en: ${VIDEO_FILE_PATH}
    Set Suite Variable    ${VIDEO_PATH}    ${VIDEO_FILE_PATH}

Stop Video Recording
    [Documentation]    Detiene la grabación de video después de la suite.
    Run    /usr/local/bin/stop_recording.sh
    Log    Grabación detenida. Archivo: ${VIDEO_PATH}
    

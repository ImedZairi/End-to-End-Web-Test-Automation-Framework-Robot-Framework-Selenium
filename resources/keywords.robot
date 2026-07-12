*** Settings ***

Library    SeleniumLibrary
Resource   variables.robot



*** Keywords ***

Capture Screenshot On Failure

    ${timestamp}=    Get Time    epoch
    Capture Page Screenshot    screenshots/failure_${timestamp}.png

Open Application

    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window



Close Application

    Close Browser



Login

    Input Text        ${TXT_USERNAME}    ${USERNAME}
    Input Password    ${TXT_PASSWORD}    ${PASSWORD}
    Click Button      ${BTN_LOGIN}



Verify Login

    Wait Until Page Contains    Products



Add Backpack

    Wait Until Element Is Visible    ${BTN_BACKPACK}
    Click Button    ${BTN_BACKPACK}



Open Cart

    Click Element    ${SHOPPING_CART}



Verify Cart

    Page Should Contain    Sauce Labs Backpack



Checkout

    Wait Until Element Is Visible    ${BTN_CHECKOUT}
    Click Button    ${BTN_CHECKOUT}



Fill Information

    Input Text    ${TXT_FIRSTNAME}    ${FIRSTNAME}
    Input Text    ${TXT_LASTNAME}     ${LASTNAME}
    Input Text    ${TXT_POSTAL}       ${POSTAL}



Continue

    Click Button    ${BTN_CONTINUE}



Verify Overview

    Page Should Contain    Checkout: Overview



Finish

    Click Button    ${BTN_FINISH}



Verify Complete

    Page Should Contain    Thank you for your order!



Logout

    Click Element    ${MENU_BUTTON}

    Wait Until Element Is Visible    ${BTN_LOGOUT}

    Click Element    ${BTN_LOGOUT}



Verify Logout

    Wait Until Element Is Visible    ${BTN_LOGIN}
*** Settings ***

Resource    ../resources/keywords.robot


Test Teardown    Run Keyword If Test Failed    Capture Screenshot On Failure


*** Test Cases ***


TC01 - Login Test

    Open Application

    Login

    Verify Login

    Close Application



TC02 - Add Product Test

    Open Application

    Login

    Add Backpack

    Open Cart

    Verify Cart

    Close Application



TC03 - Checkout Test

    Open Application

    Login

    Add Backpack

    Open Cart

    Verify Cart

    Checkout

    Fill Information

    Continue

    Verify Overview

    Close Application



TC04 - Complete Purchase Test

    Open Application

    Login

    Add Backpack

    Open Cart

    Checkout

    Fill Information

    Continue

    Finish

    Verify Complete

    Close Application



TC05 - Logout Test

    Open Application

    Login

    Verify Login

    Logout

    Verify Logout

    Close Application
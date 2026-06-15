*** Settings ***
Documentation       TC-E2E — End-to-End Happy Path (2 test cases)
...                 ครอบคลุม Full Registration → OTP flow
Library             SeleniumLibrary
Library             String
Resource            ../resources/keywords.robot
Resource            ../resources/locators.robot
Resource            ../resources/variables.robot

Test Setup          Open Empeo Registration
Test Teardown       Close Test Browser


*** Test Cases ***
TC-E2E-001 Full Flow สมัครสมาชิกโดยไม่ใช้ Promo Code
    [Documentation]
    ...    Critical E2E — Register → Submit → OTP → Verify

    [Tags]
    ...    TC-E2E
    ...    Critical
    ...    E2E
    ...    HappyPath

    ${random}=    Generate Random String    8

    ${company}=    Set Variable
    ...    Auto Company ${random}

    ${email}=    Set Variable
    ...    autotest_${random}@gmail.com

    Fill Registration Form
    ...    company=${company}
    ...    business_type=ซอฟต์แวร์ การพัฒนาแอพ
    ...    user_count=1-20
    ...    email=${email}
    ...    firstname=${FIRST_NAME}
    ...    lastname=${LAST_NAME}
    ...    phone=${PHONE}
    ...    promo=${EMPTY}

    Submit And Expect OTP Screen

    Enter And Confirm OTP
    ...    ${OTP}

    Verify OTP Accepted

TC-E2E-002 Full Flow สมัครสมาชิกพร้อม Promo Code FREE15DAY
    [Documentation]
    ...    Critical E2E — Register + Promo → Submit → OTP → Verify

    [Tags]
    ...    TC-E2E
    ...    Critical
    ...    E2E
    ...    HappyPath

    ${random}=    Generate Random String    8

    ${company}=    Set Variable
    ...    Auto Company ${random}

    ${email}=    Set Variable
    ...    autotest_${random}@gmail.com

    Fill Registration Form
    ...    company=${company}
    ...    business_type=ซอฟต์แวร์ การพัฒนาแอพ
    ...    user_count=1-20
    ...    email=${email}
    ...    firstname=${FIRST_NAME}
    ...    lastname=${LAST_NAME}
    ...    phone=${PHONE}
    ...    promo=${PROMO_CODE}

    Verify Promo Code Accepted

    Submit And Expect OTP Screen

    Enter And Confirm OTP
    ...    ${OTP}

    Verify OTP Accepted
*** Settings ***
Documentation       TC-PROMO — Promo Code Validation (6 test cases)
Library             SeleniumLibrary
Resource            ../resources/keywords.robot
Resource            ../resources/locators.robot
Resource            ../resources/variables.robot

Suite Setup         Open Empeo Registration
Suite Teardown      Close Test Browser
Test Teardown       Take Screenshot On Failure


*** Test Cases ***
TC-PROMO-001 ใช้ Promo Code ที่ถูกต้อง FREE15DAY
    [Documentation]    High Happy Path — Promo: FREE15DAY ควรแสดงข้อความสำเร็จ
    [Tags]    TC-PROMO    High    HappyPath
    [Setup]    Reload Empeo Page
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    ${PROMO_CODE}
    Click Element    ${BTN_APPLY_PROMO}
    Verify Promo Code Accepted

TC-PROMO-002 ใช้ Promo Code ที่ไม่มีในระบบ
    [Documentation]    High Negative — Promo: INVALIDCODE ควรแสดง error
    [Tags]    TC-PROMO    High    Negative
    [Setup]    Reload Empeo Page
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    ${PROMO_INVALID}
    Click Element    ${BTN_APPLY_PROMO}
    Verify Promo Code Rejected

TC-PROMO-003 ใช้ Promo Code ที่หมดสิทธิ์แล้ว (Reused)
    [Documentation]    High Negative — Promo Code ที่ถูกใช้แล้วควรแสดง error หมดสิทธิ์
    [Tags]    TC-PROMO    High    Negative
    [Setup]    Reload Empeo Page
    # หมายเหตุ: ต้องใช้ code ที่ถูกใช้จริงในระบบ UAT
    # สำหรับ exam นี้ใช้ EXPIRED15DAY เป็น placeholder
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    EXPIRED15DAY
    Click Element    ${BTN_APPLY_PROMO}
    Verify Promo Code Rejected

TC-PROMO-004 ไม่กรอก Promo Code (Optional field)
    [Documentation]    Medium Functional — ปล่อย Promo ว่าง ระบบควรผ่านปกติ
    [Tags]    TC-PROMO    Medium    Functional

    [Setup]    Reload Empeo Page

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

TC-PROMO-005 ทดสอบ Case Sensitivity ของ Promo Code
    [Documentation]    Medium Edge Case — free15day (lowercase) ระบบรับหรือ error?
    [Tags]    TC-PROMO    Medium    EdgeCase
    [Setup]    Reload Empeo Page
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    ${PROMO_LOWER}
    Click Element    ${BTN_APPLY_PROMO}
    # รับได้ทั้งสองแบบ — ขึ้นอยู่กับ spec ของระบบ
    ${accepted}=    Run Keyword And Return Status    Verify Promo Code Accepted
    ${rejected}=    Run Keyword And Return Status    Verify Promo Code Rejected
    Should Be True    ${accepted} or ${rejected}
    ...    msg=System should either accept or reject the promo code — not hang

TC-PROMO-006 Promo Code ที่มี Whitespace ก่อนหลัง
    [Documentation]    Low Edge Case — ' FREE15DAY ' (มี space) ระบบควร trim แล้วยอมรับ
    [Tags]    TC-PROMO    Low    EdgeCase
    [Setup]    Reload Empeo Page
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    ${PROMO_SPACE}
    Click Element    ${BTN_APPLY_PROMO}
    # คาดหวังว่าระบบ trim whitespace แล้วยอมรับ
    Verify Promo Code Accepted


*** Keywords ***
Reload Empeo Page
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${BTN_SUBMIT}    timeout=${DEFAULT_TIMEOUT}

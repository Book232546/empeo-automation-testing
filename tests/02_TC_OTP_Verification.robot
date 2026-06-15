*** Settings ***
Documentation       TC-OTP — OTP Verification Flow (7 test cases)
...                 ทุก test case ที่ต้องการหน้า OTP จะ Setup โดย Submit form ก่อน
Library             SeleniumLibrary
Resource            ../resources/keywords.robot
Resource            ../resources/locators.robot
Resource            ../resources/variables.robot

Suite Setup         Open Browser And Navigate To OTP Screen
Suite Teardown      Close Test Browser
Test Teardown       Take Screenshot On Failure


*** Test Cases ***
TC-OTP-001 ยืนยัน OTP ที่ถูกต้องสำเร็จ
    [Documentation]    Critical Happy Path — OTP: 123456 ควร Redirect ไปหน้าถัดไป
    [Tags]    TC-OTP    Critical    HappyPath
    [Setup]    Go To OTP Screen
    Enter And Confirm OTP    ${OTP}
    Verify OTP Accepted

TC-OTP-002 กรอก OTP ที่ไม่ถูกต้อง
    [Documentation]    High Negative — OTP: 000000 ควรแสดง error และยังอยู่หน้า OTP
    [Tags]    TC-OTP    High    Negative
    [Setup]    Go To OTP Screen
    Enter And Confirm OTP    ${OTP_WRONG}
    Verify OTP Rejected

TC-OTP-003 Validate OTP ที่สั้นกว่า 6 หลัก
    [Documentation]    High Negative — OTP: 123 (3 หลัก) ปุ่มไม่ active หรือ error
    [Tags]    TC-OTP    High    Negative
    [Setup]    Go To OTP Screen
    Enter OTP Code    ${OTP_SHORT}
    # ปุ่มยืนยันควร disabled เพราะกรอกไม่ครบ 6 หลัก
    ${btn_enabled}=    Run Keyword And Return Status
    ...    Element Should Be Enabled    ${BTN_CONFIRM_OTP}
    Run Keyword If    ${btn_enabled}
    ...    Run Keywords
    ...    Click Element    ${BTN_CONFIRM_OTP}
    ...    AND    Verify OTP Rejected
    ...    ELSE
    ...    Log    PASS: Confirm button correctly disabled for incomplete OTP

TC-OTP-004 Resend OTP สำเร็จหลัง Countdown ครบ
    [Documentation]
    ...    เมื่อ Countdown ครบ ปุ่ม Resend OTP ต้องกดได้
    ...    และระบบต้อง Reset Countdown ใหม่

    [Tags]
    ...    TC-OTP
    ...    Medium
    ...    Functional

    [Setup]    Go To OTP Screen

    Wait Until Element Is Visible
    ...    ${BTN_RESEND_OTP}
    ...    timeout=120s

    Click Element
    ...    ${BTN_RESEND_OTP}

    Element Should Be Visible
    ...    ${OTP_INPUT_0}

    Element Should Be Visible
    ...    ${OTP_COUNTDOWN}


TC-OTP-005 OTP field ไม่รับตัวอักษร
    [Documentation]    Medium Negative — พิมพ์ ABCDEF ใน OTP field ควรไม่รับหรือ error
    [Tags]    TC-OTP    Medium    Negative
    [Setup]    Go To OTP Screen
    # พยายาม input ตัวอักษรลงใน OTP field แรก
    Wait Until Element Is Visible    ${OTP_INPUT_0}    timeout=${DEFAULT_TIMEOUT}
    Input Text    ${OTP_INPUT_0}    A
    ${value}=    Get Value    ${OTP_INPUT_0}
    Should Be Empty    ${value}    msg=OTP field should not accept alphabets

TC-OTP-006 กด Browser Back แล้วกลับมา OTP
    [Documentation]    Low Edge Case — กด back แล้ว forward state ต้องไม่พัง
    [Tags]    TC-OTP    Low    EdgeCase    Manual
    [Setup]    Go To OTP Screen
    Go Back
    Sleep    2s

    Execute Javascript
    ...    window.history.forward()

    Sleep    2s
    # หน้าไม่ crash — ตรวจสอบว่า page ยังโหลดได้
    ${current_url}=    Get Location
    Should Contain Any    ${current_url}    Register    OTP
    ...    msg=Page should not be broken after back/forward navigation


*** Keywords ***
Open Browser And Navigate To OTP Screen
    [Documentation]    Suite Setup — เปิด browser แต่ไม่ต้อง submit จริง
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Element Is Visible    ${BTN_SUBMIT}    timeout=${DEFAULT_TIMEOUT}

Go To OTP Screen
    Go To    ${BASE_URL}

    ${random}=    Generate Random String    8    [LOWER]

    ${email}=      Set Variable
    ...    autotest_${random}@gmail.com

    ${company}=    Set Variable
    ...    Test Company ${random}

    Fill Registration Form
    ...    company=${company}
    ...    business_type=ซอฟต์แวร์ การพัฒนาแอพ
    ...    user_count=1-20
    ...    email=${email}
    ...    firstname=${FIRST_NAME}
    ...    lastname=${LAST_NAME}
    ...    phone=${PHONE}

    Submit And Expect OTP Screen
*** Settings ***
Documentation       TC-REG — Registration Form Validation (10 test cases)
...                 Suite ครอบคลุม: Smoke, Happy Path, Negative, Security
Library             SeleniumLibrary
Resource            ../resources/keywords.robot
Resource            ../resources/locators.robot
Resource            ../resources/variables.robot

Suite Setup         Open Empeo Registration
Suite Teardown      Close Test Browser
Test Teardown       Take Screenshot On Failure


*** Test Cases ***
TC-REG-001 หน้า Register โหลดสำเร็จและแสดง UI ครบถ้วน
    [Documentation]    Smoke — ตรวจสอบว่าหน้าโหลดสำเร็จและ UI ครบถ้วน
    [Tags]    TC-REG    Smoke    High
    ${title}=    Get Title
    Should Contain    ${title}    GofiveClient
    Element Should Be Visible    ${BTN_SUBMIT}
    Element Should Be Visible    ${Initial_INPUT_COMPANY}
    Element Should Be Visible    ${INPUT_EMAIL}
    Element Should Be Visible    ${INPUT_PHONE}
    Element Should Be Visible    ${INPUT_FIRSTNAME}
    Element Should Be Visible    ${INPUT_LASTNAME}
    Element Should Be Visible    ${CHECKBOX_TERMS}

TC-REG-002 สมัครสมาชิกสำเร็จด้วยข้อมูลที่ถูกต้องครบถ้วน
    [Documentation]    Critical Happy Path
    [Tags]    TC-REG    Critical    HappyPath
    [Setup]    Reload Empeo Page

    # ส่งตามลำดับที่ Keyword กำหนดไว้ หรือระบุชื่อตัวแปรให้ชัดเจน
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

TC-REG-003 Required field validation เมื่อ submit แบบฟอร์มว่าง
    [Documentation]    High Negative — ไม่กรอกข้อมูลใดๆ แล้ว Submit ควรเห็น error
    [Tags]    TC-REG    High    Negative
    [Setup]    Reload Empeo Page
    Submit And Expect Validation Error

TC-REG-004 Validate เบอร์โทรที่มีตัวอักษร
    [Documentation]    High Negative — Phone: abc123defg ควร error
    [Tags]    TC-REG    High    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    phone=${PHONE_LETTERS}
    Submit Registration Form
    Phone Error Should Be Visible

TC-REG-005 Validate เบอร์โทรที่สั้นกว่า 10 หลัก
    [Documentation]    High Negative — Phone: 0967 (4 หลัก) ควร error
    [Tags]    TC-REG    High    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    phone=${PHONE_SHORT}
    Submit Registration Form
    Phone Error Should Be Visible

TC-REG-006 Validate Email format ไม่ถูกต้อง
    [Documentation]    High Negative — Email: invalid-email ควร error
    [Tags]    TC-REG    High    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    email=${EMAIL_INVALID}
    Submit Registration Form
    Email Error Should Be Visible

TC-REG-007 Required validation สำหรับ field ชื่อบริษัท
    [Documentation]    Medium Negative — ปล่อยว่าง Company Name ควร error เฉพาะ field นั้น
    [Tags]    TC-REG    Medium    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    company=${EMPTY}
    Submit Registration Form
    Field Error Should Be Visible
    Page Should Still Be On Registration

TC-REG-008 Validate เบอร์โทรที่มากกว่า 10 หลัก
    [Documentation]    Medium Negative — Phone: 09999999999999 ควร error หรือถูก limit
    [Tags]    TC-REG    Medium    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    phone=${PHONE_LONG}
    Submit Registration Form
    Phone Error Should Be Visible

TC-REG-009 กรอก Special Characters / XSS ใน Name fields
    [Documentation]    Low Security — XSS input ควรถูก sanitize ไม่มี popup
    [Tags]    TC-REG    Low    Security
    [Setup]    Reload Empeo Page
    Fill Registration Form    firstname=${XSS_INPUT}
    Submit Registration Form
    ${alert_present}=    Run Keyword And Return Status    Alert Should Be Present    timeout=3s
    Should Not Be True    ${alert_present}    msg=XSS Alert was triggered!
    Field Error Should Be Visible

TC-REG-010 ลงทะเบียนด้วย Email ที่มีในระบบแล้ว (Duplicate)
    [Documentation]    High Negative — Email ซ้ำควรแสดง error duplicate
    [Tags]    TC-REG    High    Negative
    [Setup]    Reload Empeo Page
    Fill Registration Form    email=duplicate.user@mailinator.com
    Submit Registration Form
    Wait Until Element Is Visible    ${MSG_ERROR_DUPLICATE}    timeout=${DEFAULT_TIMEOUT}
    Element Should Be Visible    ${MSG_ERROR_DUPLICATE}


*** Keywords ***
Reload Empeo Page
    [Documentation]    Navigate กลับหน้า Register (reset state ก่อนแต่ละ test)
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${BTN_SUBMIT}    timeout=${DEFAULT_TIMEOUT}

*** Settings ***
Library     SeleniumLibrary
Library     String
Resource    locators.robot
Resource    variables.robot

# ============================================================
# BROWSER SETUP
# ============================================================

*** Keywords ***
Open Empeo Registration
    [Documentation]    เปิด browser และไปหน้า Register
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Wait Until Page Contains Element
    ...    ${BTN_SUBMIT}    timeout=${DEFAULT_TIMEOUT}

Close Test Browser
    [Documentation]    ปิด browser หลัง test จบ
    Capture Page Screenshot
    Close All Browsers

Take Screenshot On Failure
    [Documentation]    ใช้ใน Test Teardown เพื่อถ่ายภาพเมื่อ test fail
    Run Keyword If Test Failed    Capture Page Screenshot
 
# ============================================================
# REGISTRATION FORM — Individual Field Actions
# ============================================================

Select Non Registered Company
    [Documentation]    คลิก Radio "อื่นๆ"
    Wait Until Element Is Visible    ${RADIO_NON_REGISTERED}    timeout=${DEFAULT_TIMEOUT}
    Click Element    ${RADIO_NON_REGISTERED}

Enter Company Name
    [Arguments]    ${company}=${COMPANY_NAME}
    [Documentation]    กรอกชื่อบริษัท / เลขภาษี
    Wait Until Element Is Visible    ${INPUT_COMPANY}    timeout=${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_COMPANY}
    Input Text    ${INPUT_COMPANY}    ${company}

Select Business Type
    [Arguments]    ${option_text}
    [Documentation]    เลือก option จาก Custom Dropdown ประเภทธุรกิจ
    Click Element    ${DROPDOWN_BUSINESS_TYPE_TRIGGER}
    ${option_xpath}=    Replace String
    ...    ${DROPDOWN_BUSINESS_TYPE_OPTION}    {VALUE}    ${option_text}
    Wait Until Element Is Visible    ${option_xpath}    timeout=${DEFAULT_TIMEOUT}
    Click Element    ${option_xpath}

Select User Count
    [Arguments]    ${option_text}
    [Documentation]    เลือก option จาก Custom Dropdown ผู้ใช้งาน
    Click Element    ${DROPDOWN_USER_COUNT_TRIGGER}
    ${option_xpath}=    Replace String
    ...    ${DROPDOWN_USER_COUNT_OPTION}    {VALUE}    ${option_text}
    Wait Until Element Is Visible    ${option_xpath}    timeout=${DEFAULT_TIMEOUT}
    Click Element    ${option_xpath}

Enter Email
    [Arguments]    ${email}=${EMAIL}
    [Documentation]    กรอก Email
    Wait Until Element Is Visible    ${INPUT_EMAIL}    timeout=${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_EMAIL}
    Input Text    ${INPUT_EMAIL}    ${email}

Enter First Name
    [Arguments]    ${name}=${FIRST_NAME}
    [Documentation]    กรอกชื่อจริง
    Wait Until Element Is Visible    ${INPUT_FIRSTNAME}    timeout=${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_FIRSTNAME}
    Input Text    ${INPUT_FIRSTNAME}    ${name}

Enter Last Name
    [Arguments]    ${name}=${LAST_NAME}
    [Documentation]    กรอกนามสกุล
    Wait Until Element Is Visible    ${INPUT_LASTNAME}    timeout=${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_LASTNAME}
    Input Text    ${INPUT_LASTNAME}    ${name}

Enter Phone
    [Arguments]    ${phone}=${PHONE}
    [Documentation]    กรอกเบอร์โทรศัพท์
    Wait Until Element Is Visible    ${INPUT_PHONE}    timeout=${DEFAULT_TIMEOUT}
    Clear Element Text    ${INPUT_PHONE}
    Input Text    ${INPUT_PHONE}    ${phone}

Accept Terms And Conditions
    [Documentation]    คลิก Checkbox ยอมรับเงื่อนไข
    Wait Until Element Is Visible    ${CHECKBOX_TERMS}    timeout=${DEFAULT_TIMEOUT}
    ${is_selected}=    Run Keyword And Return Status
    ...    Checkbox Should Be Selected    ${CHECKBOX_TERMS}
    Run Keyword If    not ${is_selected}    Click Element    ${CHECKBOX_TERMS}

# ============================================================
# PROMO CODE ACTIONS
# ============================================================

Open Promo Code Section
    [Documentation]    กดปุ่ม "ใช้ส่วนลด" เพื่อเปิดช่องกรอก Promo Code
    Wait Until Element Is Visible    ${BTN_SHOW_PROMO}    timeout=${DEFAULT_TIMEOUT}
    Click Element    ${BTN_SHOW_PROMO}
    Wait Until Element Is Visible    ${INPUT_PROMO}    timeout=${DEFAULT_TIMEOUT}

Enter And Apply Promo Code
    [Arguments]    ${promo}=${PROMO_CODE}
    [Documentation]    เปิด section, กรอก Promo Code และกด Apply
    Open Promo Code Section
    Input Text    ${INPUT_PROMO}    ${promo}
    Click Element    ${BTN_APPLY_PROMO}

Verify Promo Code Accepted
    [Documentation]    Assert ว่า Promo Code ถูกต้องและระบบแสดง success
    Wait Until Element Is Visible
    ...    ${MSG_PROMO_SUCCESS}    timeout=${DEFAULT_TIMEOUT}
    Element Should Be Visible    ${MSG_PROMO_SUCCESS}

Verify Promo Code Rejected
    [Documentation]    Assert ว่าระบบแสดง error สำหรับ Promo Code ที่ไม่ถูกต้อง
    Wait Until Element Is Visible
    ...    ${MSG_PROMO_ERROR}    timeout=${DEFAULT_TIMEOUT}
    Element Should Be Visible    ${MSG_PROMO_ERROR}

# ============================================================
# FULL FORM FILL — Composite Keywords
# ============================================================

Fill Registration Form
    [Arguments]
    ...    ${company}=${COMPANY_NAME}
    ...    ${business_type}=${EMPTY}
    ...    ${user_count}=${EMPTY}
    ...    ${email}=${EMAIL}
    ...    ${firstname}=${FIRST_NAME}
    ...    ${lastname}=${LAST_NAME}
    ...    ${phone}=${PHONE}
    ...    ${promo}=${EMPTY}
    ...    ${use_non_registered}=${TRUE}
    [Documentation]
    ...    กรอก Registration Form ทั้งหมดในขั้นตอนเดียว
    ...    - ใช้ค่า default จาก variables.robot
    ...    - ส่ง promo=${PROMO_CODE} ถ้าอยากใช้ promo
    ...    - ส่ง use_non_registered=${FALSE} ถ้าอยากใช้บริษัทจดทะเบียน

    # Radio button
    Run Keyword If    ${use_non_registered}    Select Non Registered Company

    # Company / Tax ID
    Enter Company Name    ${company}

    # Dropdowns (ถ้าส่งค่ามา)
    Run Keyword If    '${business_type}' != '${EMPTY}'
    ...    Select Business Type    ${business_type}
    Run Keyword If    '${user_count}' != '${EMPTY}'
    ...    Select User Count    ${user_count}

    # Personal info
    Enter Email       ${email}
    Enter First Name  ${firstname}
    Enter Last Name   ${lastname}
    Enter Phone       ${phone}

    # Promo Code (optional)
    Run Keyword If    '${promo}' != '${EMPTY}'
    ...    Enter And Apply Promo Code    ${promo}

    # Terms & Conditions
    Accept Terms And Conditions

Submit Registration Form
    [Documentation]    คลิกปุ่ม Submit และรอ response
    Wait Until Element Is Visible    ${BTN_SUBMIT}    timeout=${DEFAULT_TIMEOUT}
    Click Element    ${BTN_SUBMIT}

Submit And Expect OTP Screen
    [Documentation]    Submit form แล้ว assert ว่าไปถึงหน้า OTP
    Submit Registration Form
    Wait Until Element Is Visible
    ...    ${OTP_INPUT_0}    timeout=${OTP_WAIT_TIMEOUT}

Submit And Expect Validation Error
    [Documentation]    Submit form แล้ว assert ว่า error แสดงและหน้าไม่เปลี่ยน
    Submit Registration Form
    Wait Until Element Is Visible
    ...    ${MSG_FIELD_ERROR}    timeout=${DEFAULT_TIMEOUT}
    Location Should Be    ${BASE_URL}

# ============================================================
# OTP ACTIONS
# ============================================================

Enter OTP Code
    [Arguments]    ${otp}=${OTP}

    ${digits}=    Evaluate    list("${otp}")
    ${length}=    Get Length    ${digits}

    @{locators}=    Create List
    ...    ${OTP_INPUT_0}
    ...    ${OTP_INPUT_1}
    ...    ${OTP_INPUT_2}
    ...    ${OTP_INPUT_3}
    ...    ${OTP_INPUT_4}
    ...    ${OTP_INPUT_5}

    FOR    ${i}    IN RANGE    ${length}
        Wait Until Element Is Visible
        ...    ${locators}[${i}]
        ...    timeout=${DEFAULT_TIMEOUT}

        Input Text
        ...    ${locators}[${i}]
        ...    ${digits}[${i}]
    END

Confirm OTP
    [Documentation]    กด ปุ่มยืนยัน OTP
    Click Element    ${BTN_CONFIRM_OTP}

Enter And Confirm OTP
    [Arguments]    ${otp}=${OTP}
    [Documentation]    กรอก OTP และกดยืนยันในขั้นตอนเดียว
    Enter OTP Code    ${otp}
    Confirm OTP

Verify OTP Accepted
    [Documentation]    Assert ว่า OTP ถูกต้อง — หน้าเปลี่ยนหรือ success แสดง
    Wait Until Element Is Visible
    ...    ${PAGE_SUCCESS_INDICATOR}    timeout=90s

Verify OTP Rejected
    Wait Until Page Contains
    ...    OTP ไม่ถูกต้อง
    ...    timeout=10s

Resend OTP
    [Documentation]    กดปุ่ม Resend OTP

    Wait Until Element Is Visible
    ...    ${BTN_RESEND_OTP}
    ...    timeout=120s

    Click Element
    ...    ${BTN_RESEND_OTP}

Wait For OTP Countdown To Expire
    [Documentation]
    ...    รอจน countdown หมด (ใช้ใน TC-OTP-004 expired OTP)
    ...    *** ระวัง: keyword นี้ใช้เวลานาน ***
    Wait Until Element Is Enabled
    ...    ${BTN_RESEND_OTP}    timeout=180s

# ============================================================
# ASSERTION HELPERS
# ============================================================

Page Should Still Be On Registration
    [Documentation]    ยืนยันว่ายังอยู่หน้า Register (ไม่ redirect)
    Location Should Be    ${BASE_URL}
    Element Should Be Visible    ${BTN_SUBMIT}

Phone Error Should Be Visible
    [Documentation]    Assert error message สำหรับ phone field
    Wait Until Element Is Visible
    ...    ${MSG_ERROR_PHONE}    timeout=${DEFAULT_TIMEOUT}

Email Error Should Be Visible
    [Documentation]    Assert error message สำหรับ email field
    Wait Until Element Is Visible
    ...    ${MSG_ERROR_EMAIL}    timeout=${DEFAULT_TIMEOUT}

Field Error Should Be Visible
    [Documentation]    Assert ว่ามี error อย่างน้อย 1 field
    Wait Until Element Is Visible
    ...    ${MSG_FIELD_ERROR}    timeout=${DEFAULT_TIMEOUT}


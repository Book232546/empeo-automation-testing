*** Variables ***
# ============================================================
# REGISTRATION FORM — Step 1
# ============================================================

# Radio Button — ประเภทบริษัท
# บริษัทที่ไม่ได้จดทะเบียน (Non-registered company)
${RADIO_NON_REGISTERED}
...    xpath=//input[@type='radio' and @value='false']

# ชื่อบริษัท / เลขภาษี
${INITIAL_INPUT_COMPANY}
...    css=[data-testid="input_textfield_input_registration_tax_id"]
${INPUT_COMPANY}
...    css=[data-testid="input_textfield_input_register_company_name"]

# Dropdown — ประเภทธุรกิจ (Custom dropdown)
# 1. คลิก trigger เพื่อเปิด dropdown
${DROPDOWN_BUSINESS_TYPE_TRIGGER}
...    xpath=//div[contains(@class,'go5-dropdown-input-selection')][.//div[contains(text(),'ประเภทธุรกิจ')]]

${DROPDOWN_BUSINESS_TYPE_OPTION}
...    xpath=//*[normalize-space(.)='{VALUE}']

# Dropdown — ผู้ใช้งาน / จำนวนพนักงาน (Custom dropdown)
${DROPDOWN_USER_COUNT_TRIGGER}
...    xpath=//div[contains(@class,'go5-dropdown-input-selection')][.//div[contains(text(),'ผู้ใช้งาน')]]
${DROPDOWN_USER_COUNT_OPTION}
...    xpath=//*[normalize-space(.)='{VALUE}']

# Email
${INPUT_EMAIL}
...    css=[data-testid="input_textfield_input_registration_email"]

# ชื่อ / นามสกุล
${INPUT_FIRSTNAME}
...    css=[data-testid="input_textfield_input_register_first_name"]
${INPUT_LASTNAME}
...    css=[data-testid="input_textfield_input_register_last_name"]

# เบอร์โทรศัพท์
${INPUT_PHONE}
...    id=phone

# ============================================================
# PROMO CODE SECTION
# ============================================================

# ปุ่ม "ใช้ส่วนลด" — ต้องกดก่อนเพื่อเปิดช่องกรอก promo
${BTN_SHOW_PROMO}
...    css=span.btn-light-noborder.ms-2.go5-color-primary.got-coupon

# Input Promo Code (จะปรากฏหลังกด BTN_SHOW_PROMO)
${INPUT_PROMO}
...    css=[data-testid="input_text_registration_coupon_code"]

# ปุ่ม Apply Promo
${BTN_APPLY_PROMO}
...    css=p[data-testid="input_button_registration_btn_apply"]

# Feedback messages หลัง Apply
${MSG_PROMO_SUCCESS}
...    xpath=//*[contains(@class,'success') or contains(@class,'valid') or contains(@class,'green')]
${MSG_PROMO_ERROR}
...    xpath=//*[contains(@class,'error') or contains(@class,'invalid') or contains(@class,'red')][contains(text(),'code') or contains(text(),'โค้ด') or contains(text(),'ส่วนลด')]

# ============================================================
# TERMS & CONDITIONS
# ============================================================

# Checkbox ฉันยอมรับ
${CHECKBOX_TERMS}
...    css=[data-testid="input_checkbox_registration_checkbox"]

# ============================================================
# SUBMIT BUTTON
# ============================================================

${BTN_SUBMIT}
...    css=[data-testid="button_submit_registration_try_for_free"]

# ============================================================
# OTP SCREEN — Step 2
# ============================================================
# OTP แยก 6 ช่อง โดย id pattern คือ otp_{index}_{suffix}
# suffix จะเหมือนกันทุก field แต่ index เปลี่ยน (0–5)
# ใช้ CSS attribute contains เพื่อรองรับ suffix ที่อาจเปลี่ยน
${OTP_INPUT_0}      css=[id^="otp_0_"]
${OTP_INPUT_1}      css=[id^="otp_1_"]
${OTP_INPUT_2}      css=[id^="otp_2_"]
${OTP_INPUT_3}      css=[id^="otp_3_"]
${OTP_INPUT_4}      css=[id^="otp_4_"]
${OTP_INPUT_5}      css=[id^="otp_5_"]

# ปุ่มยืนยัน OTP
${BTN_CONFIRM_OTP}
...    css=[data-testid="button_button_registration_verify"]

# ปุ่ม Resend OTP
${BTN_RESEND_OTP}
...    css=[data-testid="button_button_registration_otp_resend"]

# Countdown timer (ใช้ assert ว่า timer แสดงอยู่)
${OTP_COUNTDOWN}
...    xpath=//span[contains(@class,'otp-resned-text-2')]

# Error messages บน OTP screen
${MSG_OTP_ERROR}
...    xpath=//*[contains(.,'OTP ไม่ถูกต้อง')] or contains(text(),'รหัส')

# ============================================================
# GENERAL ERROR / SUCCESS MESSAGES
# ============================================================

# Field validation errors (generic)
${MSG_FIELD_ERROR}
...    xpath=//*[contains(@class,'error') or contains(@class,'invalid') or @role='alert']

# Error เฉพาะ Phone
${MSG_ERROR_PHONE}
...    xpath=//*[contains(@class,'error')][contains(text(),'เบอร์') or contains(text(),'โทร') or contains(text(),'phone')]

# Error เฉพาะ Email
${MSG_ERROR_EMAIL}
...    xpath=//*[contains(@class,'error')][contains(text(),'email') or contains(text(),'Email') or contains(text(),'อีเมล')]

# Error กรณี Duplicate / Email ซ้ำ
${MSG_ERROR_DUPLICATE}
...    xpath=//*[contains(.,'โดเมนนี้มีบัญชีใช้งานแล้ว')]

# Success / หน้าถัดไปหลัง OTP สำเร็จ
${PAGE_SUCCESS_INDICATOR}
...    xpath=//div[contains(@class,'create-password-title')]

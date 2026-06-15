*** Variables ***
# ============================================================
# URL
# ============================================================
${BASE_URL}             https://portal.uat.gofive.co.th/Register/empeo
${BROWSER}              chrome

# ============================================================
# Fixed Test Data (จาก exam spec)
# ============================================================
${PHONE}                0967690708
${OTP}                  123456
${PROMO_CODE}           FREE15DAY

# ============================================================
# Form Test Data — Happy Path
# ============================================================
${COMPANY_NAME}         Test Company UAT4
${FIRST_NAME}           สมชาย
${LAST_NAME}            ใจดี
${EMAIL}                test011@gmail.com

# ============================================================
# Negative / Edge Case Test Data
# ============================================================
${PHONE_LETTERS}        abc123defg
${PHONE_SHORT}          0967
${PHONE_LONG}           09999999999999
${PHONE_INTL}           +1234567890
${EMAIL_INVALID}        invalid-email
${OTP_WRONG}            000000
${OTP_SHORT}            123
${OTP_LETTERS}          ABCDEF
${PROMO_INVALID}        INVALIDCODE
${PROMO_LOWER}          free15day
${PROMO_SPACE}          ${SPACE}FREE15DAY${SPACE}
${XSS_INPUT}            <script>alert(1)</script>
${SQL_INPUT}            '; DROP TABLE users;--
${LONG_INPUT}           ${EMPTY}

# ============================================================
# Timeout Settings
# ============================================================
${DEFAULT_TIMEOUT}      15s
${SHORT_TIMEOUT}        5s
${OTP_WAIT_TIMEOUT}     30s

# Empeo Automation Testing

Automation Testing สำหรับระบบสมัครสมาชิก Empeo ด้วย Robot Framework และ SeleniumLibrary

## Overview

โปรเจกต์นี้ถูกพัฒนาขึ้นเพื่อทดสอบฟังก์ชันการสมัครสมาชิกของระบบ Empeo แบบอัตโนมัติ ครอบคลุมทั้ง Happy Path, Validation, Negative Cases และ End-to-End Flow

### Tech Stack

* Robot Framework
* SeleniumLibrary
* Chrome Browser
* Python 3.10.0

---

## Test Coverage

| Suite    | Description                    |
| -------- | ------------------------------ |
| TC-REG   | Registration Form Validation   |
| TC-OTP   | OTP Verification               |
| TC-PROMO | Promo Code Validation          |
| TC-E2E   | End-to-End Registration Flow   |

---

## Project Structure

```text
empeo-automation/
├── resources/
│   ├── variables.robot
│   ├── locators.robot
│   └── keywords.robot
│
├── tests/
│   ├── 01_TC_REG_Registration.robot
│   ├── 02_TC_OTP_Verification.robot
│   ├── 03_TC_PROMO_Validation.robot
│   └── 04_TC_E2E.robot
│   
│
├── results/
│   ├── report.html
│   ├── log.html
│   └── output.xml
│
├── requirements.txt
└── README.md
```

---

## Installation

### 1. Clone Project

```bash
git clone <repository-url>
cd empeo-automation
```

### 2. Install Dependencies

```bash
pip install -r requirements.txt
```

### 3. Install ChromeDriver

วิธีที่ง่ายที่สุด

```bash
pip install webdrivermanager
webdrivermanager chrome
```

ตรวจสอบให้ ChromeDriver Version ตรงกับ Chrome Browser Version

---

## Test Data

ข้อมูลที่ใช้สำหรับ Automation

| Field      | Value      |
| ---------- | ---------- |
| Phone      | 0967690708 |
| OTP        | 123456     |
| Promo Code | FREE15DAY  |

### Dynamic Test Data

เพื่อป้องกันปัญหา Duplicate Registration

ระบบจะสร้างข้อมูลใหม่ทุกครั้ง เช่น

```text
Company Name:
AutoCompany_abcd1234

Email:
autotest_abcd1234@gmail.com
```

ตัวอย่างใน Test Case

```robot
${random}=    Generate Random String    8    [LOWER]
${company}=   Set Variable    AutoCompany_${random}
${email}=     Set Variable    autotest_${random}@gmail.com
```

---

## Run All Tests

```bash
robot --outputdir results tests/
```

---

## Run Specific Test Suite

### Registration

```bash
robot --outputdir results tests/01_TC_REG_Registration.robot
```

### OTP

```bash
robot --outputdir results tests/02_TC_OTP_Verification.robot
```

### Promo Code

```bash
robot --outputdir results tests/03_TC_PROMO_Validation.robot
```

### End-to-End

```bash
robot --outputdir results tests/04_TC_E2E.robot
```
---

## Run By Tag

### Critical Tests

```bash
robot --include Critical tests/
```

### Smoke Tests

```bash
robot --include Smoke tests/
```

### Happy Path Tests

```bash
robot --include HappyPath tests/
```

### Negative Tests

```bash
robot --include Negative tests/
```

### End-to-End Tests

```bash
robot --include E2E tests/
```

---

## Generate Reports

หลังจาก Run Test เสร็จ Robot Framework จะสร้างไฟล์

```text
results/
├── report.html
├── log.html
└── output.xml
```

เปิดดูผลลัพธ์ได้จาก

```bash
start results/report.html
```

หรือ

```bash
start results/log.html
```

---

## Test Suites Summary

### TC-REG

ตรวจสอบ Registration Form

* UI Smoke Test
* Required Field Validation
* Email Validation
* Phone Validation
* Duplicate Email
* Security Validation (XSS)

### TC-OTP

ตรวจสอบ OTP Flow

* Valid OTP
* Invalid OTP
* Short OTP
* Resend OTP
* OTP Field Validation
* Browser Navigation

### TC-PROMO

ตรวจสอบ Promo Code

* Valid Promo Code
* Invalid Promo Code
* Expired Promo Code
* Empty Promo Code
* Case Sensitivity
* Whitespace Handling

### TC-E2E

ตรวจสอบ Flow แบบ End-to-End

* Registration → OTP → Success
* Registration + Promo → OTP → Success

---

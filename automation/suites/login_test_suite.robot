*** Settings ***
Documentation    Test Suite สำหรับการทดสอบระบบล็อกอิน
Resource         ../keywords/login_keywords.robot
Suite Setup      เปิดเบราว์เซอร์และไปยังหน้าแรก
Suite Teardown   ปิดเบราว์เซอร์
Test Setup       ไปยังหน้าแรก
Test Teardown    ล้างข้อมูลฟอร์ม

*** Variables ***
${VALID_USERNAME}        owner
${VALID_PASSWORD}        owner123
${INVALID_USERNAME}      invalid_user
${INVALID_PASSWORD}      wrongpassword
${EMPTY_USERNAME}        ${EMPTY}
${EMPTY_PASSWORD}        ${EMPTY}
${SPECIAL_CHARS_USERNAME}    user@#$%
${SPECIAL_CHARS_PASSWORD}    pass@#$%
${LONG_USERNAME}             user_with_very_long_username_that_exceeds_normal_length
${LONG_PASSWORD}             password_with_very_long_password_that_exceeds_normal_length

*** Test Cases ***
TC01_ล็อกอินด้วยข้อมูลที่ถูกต้อง
    [Documentation]    ทดสอบการล็อกอินด้วยข้อมูลที่ถูกต้อง
    [Tags]    login    positive    critical
    ล็อกอินเข้าสู่ระบบ    ${VALID_USERNAME}    ${VALID_PASSWORD}
    ตรวจสอบการล็อกอินสำเร็จ

TC02_ล็อกอินด้วยชื่อผู้ใช้ผิด
    [Documentation]    ทดสอบการล็อกอินด้วยชื่อผู้ใช้ที่ไม่มีอยู่ในระบบ
    [Tags]    login    negative    medium
    กรอกข้อมูลล็อกอิน    ${INVALID_USERNAME}    ${VALID_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง

TC03_ล็อกอินด้วยรหัสผ่านผิด
    [Documentation]    ทดสอบการล็อกอินด้วยรหัสผ่านที่ผิด
    [Tags]    login    negative    medium
    กรอกข้อมูลล็อกอิน    ${VALID_USERNAME}    ${INVALID_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง

TC04_ล็อกอินด้วยชื่อผู้ใช้ว่าง
    [Documentation]    ทดสอบการล็อกอินโดยไม่กรอกชื่อผู้ใช้
    [Tags]    login    negative    low
    กรอกข้อมูลล็อกอิน    ${EMPTY_USERNAME}    ${VALID_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    กรุณากรอกชื่อผู้ใช้

TC05_ล็อกอินด้วยรหัสผ่านว่าง
    [Documentation]    ทดสอบการล็อกอินโดยไม่กรอกรหัสผ่าน
    [Tags]    login    negative    low
    กรอกข้อมูลล็อกอิน    ${VALID_USERNAME}    ${EMPTY_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    กรุณากรอกรหัสผ่าน

TC06_ล็อกอินด้วยข้อมูลว่างทั้งหมด
    [Documentation]    ทดสอบการล็อกอินโดยไม่กรอกข้อมูลใดๆ
    [Tags]    login    negative    low
    กรอกข้อมูลล็อกอิน    ${EMPTY_USERNAME}    ${EMPTY_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    กรุณากรอกข้อมูลให้ครบถ้วน

TC07_ล็อกอินด้วยข้อมูลพิเศษ
    [Documentation]    ทดสอบการล็อกอินด้วยอักขระพิเศษ
    [Tags]    login    negative    medium
    กรอกข้อมูลล็อกอิน    ${SPECIAL_CHARS_USERNAME}    ${SPECIAL_CHARS_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง

TC08_ล็อกอินด้วยข้อมูลยาวเกินไป
    [Documentation]    ทดสอบการล็อกอินด้วยข้อมูลที่ยาวเกินไป
    [Tags]    login    negative    low
    กรอกข้อมูลล็อกอิน    ${LONG_USERNAME}    ${LONG_PASSWORD}
    คลิกปุ่มล็อกอิน
    ตรวจสอบข้อความ Error    ชื่อผู้ใช้หรือรหัสผ่านไม่ถูกต้อง

*** Keywords ***
ไปยังหน้าแรก
    [Documentation]    ไปยังหน้าล็อกอิน
    Go To    ${BASE_URL}
    Wait Until Page Contains Element    id=username    ${TIMEOUT}

ล้างข้อมูลฟอร์ม
    [Documentation]    ล้างข้อมูลในฟอร์มล็อกอิน
    Clear Element Text    id=username
    Clear Element Text    id=password

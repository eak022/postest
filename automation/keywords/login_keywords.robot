*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Collections

*** Variables ***
${BROWSER}        chrome
${BASE_URL}       http://localhost:5173
${TIMEOUT}        10s
${DELAY}          0.5s
${LOGIN_USERNAME_ID}        username
${LOGIN_PASSWORD_ID}        password

*** Keywords ***
เปิดเบราว์เซอร์และไปยังหน้าแรก
    [Documentation]    เปิดเบราว์เซอร์และไปยังหน้าแรกของระบบ
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Set Selenium Timeout    ${TIMEOUT}
    Wait Until Page Contains Element    id=${LOGIN_USERNAME_ID}    ${TIMEOUT}

ปิดเบราว์เซอร์
    [Documentation]    ปิดเบราว์เซอร์
    Close All Browsers

กรอกข้อมูลล็อกอิน
    [Arguments]    ${username}    ${password}
    [Documentation]    กรอกข้อมูลชื่อผู้ใช้และรหัสผ่าน
    Wait Until Element Is Visible    id=${LOGIN_USERNAME_ID}    ${TIMEOUT}
    Input Text    id=${LOGIN_USERNAME_ID}    ${username}
    Wait Until Element Is Visible    id=${LOGIN_PASSWORD_ID}    ${TIMEOUT}
    Input Password    id=${LOGIN_PASSWORD_ID}    ${password}

คลิกปุ่มล็อกอิน
    [Documentation]    คลิกปุ่มล็อกอิน
    Wait Until Element Is Visible    xpath=//button[@type="submit"]    ${TIMEOUT}
    Click Button    xpath=//button[@type="submit"]

ตรวจสอบการล็อกอินสำเร็จ
    [Documentation]    ตรวจสอบว่าล็อกอินสำเร็จ
    Wait Until Page Contains Element    xpath=//div[contains(@class,"dashboard")]    ${TIMEOUT}
    Page Should Contain    แดชบอร์ด
    Page Should Contain Element    xpath=//div[contains(@class,"sidebar")]

ล็อกอินเข้าสู่ระบบ
    [Arguments]    ${username}    ${password}
    [Documentation]    ล็อกอินเข้าสู่ระบบด้วยข้อมูลที่กำหนด
    กรอกข้อมูลล็อกอิน    ${username}    ${password}
    คลิกปุ่มล็อกอิน
    ตรวจสอบการล็อกอินสำเร็จ

ตรวจสอบข้อความ Error
    [Arguments]    ${expected_error}
    [Documentation]    ตรวจสอบข้อความ Error ที่คาดหวัง
    Wait Until Page Contains    ${expected_error}    ${TIMEOUT}
    Page Should Contain    ${expected_error}

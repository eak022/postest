*** Settings ***
Documentation    Configuration สำหรับ Robot Framework
Library    SeleniumLibrary
Library    OperatingSystem
Library    Collections

*** Variables ***
# Browser Configuration
${BROWSER}                    chrome
${HEADLESS}                   False
${WINDOW_SIZE}                1920x1080

# URL Configuration
${BASE_URL}                   http://localhost:5173
${API_BASE_URL}              http://localhost:5000

# Timeout Configuration
${TIMEOUT}                    10s
${SHORT_TIMEOUT}             5s
${LONG_TIMEOUT}              20s
${DELAY}                      0.5s

# Test Data Paths
${TEST_DATA_DIR}             ../config
${SCREENSHOT_DIR}            ../reports/screenshots
${LOG_DIR}                   ../reports/logs

# Database Configuration
${DB_HOST}                   localhost
${DB_PORT}                   27017
${DB_NAME}                   posible_test

# Test User Credentials
${OWNER_EMAIL}               owner@posible.com
${OWNER_PASSWORD}            owner123
${STAFF_EMAIL}               staff@posible.com
${STAFF_PASSWORD}            staff123

# Product Test Data
${TEST_PRODUCT_NAME}         สินค้าทดสอบ
${TEST_PRODUCT_PRICE}        100
${TEST_CATEGORY}             เครื่องดื่ม
${TEST_DESCRIPTION}          สินค้าสำหรับทดสอบระบบ

# Order Test Data
${TEST_CUSTOMER_NAME}        ลูกค้าทดสอบ
${TEST_CUSTOMER_PHONE}       0898765432
${TEST_ORDER_ITEMS}          โค้ก,2,20.00;มันฝรั่งทอด,1,35.00

*** Keywords ***
Setup Test Environment
    [Documentation]    เตรียมสภาพแวดล้อมสำหรับการทดสอบ
    Set Selenium Speed    ${DELAY}
    Set Selenium Timeout    ${TIMEOUT}
    Create Directory    ${SCREENSHOT_DIR}
    Create Directory    ${LOG_DIR}

Teardown Test Environment
    [Documentation]    ทำความสะอาดหลังการทดสอบ
    Close All Browsers
    Remove Directory    ${SCREENSHOT_DIR}    recursive=True

Take Screenshot
    [Arguments]    ${filename}
    [Documentation]    ถ่าย Screenshot และบันทึก
    ${timestamp}=    Get Time    epoch
    ${screenshot_path}=    Set Variable    ${SCREENSHOT_DIR}/${filename}_${timestamp}.png
    Capture Page Screenshot    ${screenshot_path}
    [Return]    ${screenshot_path}

Wait For Page Load
    [Documentation]    รอให้หน้าเว็บโหลดเสร็จ
    Wait Until Page Contains Element    xpath=//body    ${TIMEOUT}
    Sleep    ${DELAY}

Verify Element Visible
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    [Documentation]    ตรวจสอบว่า element มองเห็นได้
    Wait Until Element Is Visible    ${locator}    ${timeout}
    Element Should Be Visible    ${locator}

Verify Element Not Visible
    [Arguments]    ${locator}    ${timeout}=${TIMEOUT}
    [Documentation]    ตรวจสอบว่า element ไม่มองเห็น
    Wait Until Element Is Not Visible    ${locator}    ${timeout}
    Element Should Not Be Visible    ${locator}

Verify Text Present
    [Arguments]    ${text}    ${timeout}=${TIMEOUT}
    [Documentation]    ตรวจสอบว่ามีข้อความที่ต้องการ
    Wait Until Page Contains    ${text}    ${timeout}
    Page Should Contain    ${text}

Verify Text Not Present
    [Arguments]    ${text}    ${timeout}=${TIMEOUT}
    [Documentation]    ตรวจสอบว่าไม่มีข้อความที่ต้องการ
    Wait Until Page Does Not Contain    ${text}    ${timeout}
    Page Should Not Contain    ${text}

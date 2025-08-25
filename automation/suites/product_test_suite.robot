*** Settings ***
Documentation    Test Suite สำหรับการทดสอบการจัดการสินค้า
Resource         ../keywords/login_keywords.robot
Resource         ../keywords/product_keywords.robot
Variables        ../variables/login_variables.robot
Variables        ../variables/product_variables.robot
Suite Setup      เปิดเบราว์เซอร์และไปยังหน้าแรก
Suite Teardown   ปิดเบราว์เซอร์
Test Setup       ล็อกอินและไปยังหน้าสินค้า
Test Teardown    กลับไปหน้าแรก

*** Test Cases ***
TC01_เพิ่มสินค้าใหม่
    [Documentation]    ทดสอบการเพิ่มสินค้าใหม่
    [Tags]    product    positive    high
    คลิกปุ่มเพิ่มสินค้าใหม่
    กรอกข้อมูลสินค้า    ${TEST_PRODUCT_NAME}    ${TEST_PRODUCT_PRICE}    ${TEST_CATEGORY}    ${TEST_DESCRIPTION}
    บันทึกสินค้า
    ตรวจสอบการบันทึกสินค้าสำเร็จ    ${TEST_PRODUCT_NAME}

TC02_ค้นหาสินค้า
    [Documentation]    ทดสอบการค้นหาสินค้า
    [Tags]    product    positive    medium
    ค้นหาสินค้า    ${TEST_PRODUCT_NAME}
    Page Should Contain    ${TEST_PRODUCT_NAME}

TC03_แก้ไขข้อมูลสินค้า
    [Documentation]    ทดสอบการแก้ไขข้อมูลสินค้า
    [Tags]    product    positive    high
    ค้นหาสินค้า    ${TEST_PRODUCT_NAME}
    เลือกสินค้าจากรายการ    ${TEST_PRODUCT_NAME}
    แก้ไขข้อมูลสินค้า    ${EDITED_NAME}    ${EDITED_PRICE}
    บันทึกสินค้า
    ตรวจสอบการบันทึกสินค้าสำเร็จ    ${EDITED_NAME}

TC04_ลบสินค้า
    [Documentation]    ทดสอบการลบสินค้า
    [Tags]    product    positive    high
    ค้นหาสินค้า    ${EDITED_NAME}
    เลือกสินค้าจากรายการ    ${EDITED_NAME}
    ลบสินค้า
    ตรวจสอบการลบสินค้าสำเร็จ    ${EDITED_NAME}

TC05_เพิ่มสินค้าโดยไม่กรอกข้อมูล
    [Documentation]    ทดสอบการเพิ่มสินค้าโดยไม่กรอกข้อมูล
    [Tags]    product    negative    medium
    คลิกปุ่มเพิ่มสินค้าใหม่
    บันทึกสินค้า
    ตรวจสอบข้อความ Error    กรุณากรอกข้อมูลให้ครบถ้วน

TC06_เพิ่มสินค้าด้วยราคาไม่ถูกต้อง
    [Documentation]    ทดสอบการเพิ่มสินค้าด้วยราคาที่ไม่ถูกต้อง
    [Tags]    product    negative    medium
    คลิกปุ่มเพิ่มสินค้าใหม่
    กรอกข้อมูลสินค้า    ${TEST_PRODUCT_NAME}    ${INVALID_PRICE}    ${TEST_CATEGORY}    ${TEST_DESCRIPTION}
    บันทึกสินค้า
    ตรวจสอบข้อความ Error    ราคาต้องมากกว่า 0

*** Keywords ***
ล็อกอินและไปยังหน้าสินค้า
    [Documentation]    ล็อกอินและไปยังหน้าจัดการสินค้า
    ล็อกอินเข้าสู่ระบบ    ${VALID_USERNAME}    ${VALID_PASSWORD}
    ไปยังหน้าจัดการสินค้า

กลับไปหน้าแรก
    [Documentation]    กลับไปหน้าแรก
    Go To    ${BASE_URL}

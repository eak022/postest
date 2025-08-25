*** Settings ***
Library    SeleniumLibrary
Library    OperatingSystem
Library    Collections

*** Variables ***
${TIMEOUT}        10s
${DELAY}          0.5s

*** Keywords ***
ไปยังหน้าจัดการสินค้า
    [Documentation]    ไปยังหน้าจัดการสินค้า
    Wait Until Element Is Visible    xpath=//a[contains(text(),"สินค้า")]    ${TIMEOUT}
    Click Link    xpath=//a[contains(text(),"สินค้า")]
    Wait Until Page Contains    จัดการสินค้า    ${TIMEOUT}

คลิกปุ่มเพิ่มสินค้าใหม่
    [Documentation]    คลิกปุ่มเพิ่มสินค้าใหม่
    Wait Until Element Is Visible    xpath=//button[contains(text(),"+ เพิ่มสินค้า")]    ${TIMEOUT}
    Click Button    xpath=//button[contains(text(),"+ เพิ่มสินค้า")]

กรอกข้อมูลสินค้า
    [Arguments]    ${name}    ${price}    ${category}    ${description}
    [Documentation]    กรอกข้อมูลสินค้าใหม่
    Wait Until Element Is Visible    id=product_name    ${TIMEOUT}
    Input Text    id=product_name    ${name}
    Wait Until Element Is Visible    id=product_price    ${TIMEOUT}
    Input Text    id=product_price    ${price}
    Wait Until Element Is Visible    id=product_category    ${TIMEOUT}
    Select From List By Label    id=product_category    ${category}
    Wait Until Element Is Visible    id=product_description    ${TIMEOUT}
    Input Text    id=product_description    ${description}

อัปโหลดรูปภาพสินค้า
    [Arguments]    ${image_path}
    [Documentation]    อัปโหลดรูปภาพสินค้า
    Wait Until Element Is Visible    id=product_image    ${TIMEOUT}
    Choose File    id=product_image    ${image_path}

บันทึกสินค้า
    [Documentation]    บันทึกข้อมูลสินค้า
    Wait Until Element Is Visible    id=save_product    ${TIMEOUT}
    Click Button    id=save_product

ตรวจสอบการบันทึกสินค้าสำเร็จ
    [Arguments]    ${product_name}
    [Documentation]    ตรวจสอบว่าบันทึกสินค้าสำเร็จ
    Wait Until Page Contains    บันทึกสินค้าสำเร็จ    ${TIMEOUT}
    Page Should Contain    ${product_name}

ค้นหาสินค้า
    [Arguments]    ${search_term}
    [Documentation]    ค้นหาสินค้าด้วยคำค้นหา
    Wait Until Element Is Visible    id=search_product    ${TIMEOUT}
    Input Text    id=search_product    ${search_term}
    Press Keys    id=search_product    ENTER

เลือกสินค้าจากรายการ
    [Arguments]    ${product_name}
    [Documentation]    เลือกสินค้าจากรายการ
    Wait Until Element Is Visible    xpath=//div[contains(text(),"${product_name}")]    ${TIMEOUT}
    Click Element    xpath=//div[contains(text(),"${product_name}")]

แก้ไขข้อมูลสินค้า
    [Arguments]    ${new_name}    ${new_price}
    [Documentation]    แก้ไขข้อมูลสินค้า
    Wait Until Element Is Visible    id=edit_product    ${TIMEOUT}
    Click Button    id=edit_product
    Wait Until Element Is Visible    id=product_name    ${TIMEOUT}
    Clear Element Text    id=product_name
    Input Text    id=product_name    ${new_name}
    Clear Element Text    id=product_price
    Input Text    id=product_price    ${new_price}

ลบสินค้า
    [Documentation]    ลบสินค้าที่เลือก
    Wait Until Element Is Visible    id=delete_product    ${TIMEOUT}
    Click Button    id=delete_product
    Wait Until Element Is Visible    id=confirm_delete    ${TIMEOUT}
    Click Button    id=confirm_delete

ตรวจสอบการลบสินค้าสำเร็จ
    [Arguments]    ${product_name}
    [Documentation]    ตรวจสอบว่าลบสินค้าสำเร็จ
    Wait Until Page Contains    ลบสินค้าสำเร็จ    ${TIMEOUT}
    Page Should Not Contain    ${product_name}

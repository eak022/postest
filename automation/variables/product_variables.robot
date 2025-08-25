*** Variables ***
# ========================================
# ข้อมูลสินค้าสำหรับการทดสอบ
# ========================================

# ข้อมูลสินค้าทดสอบ
${TEST_PRODUCT_NAME}         สินค้าทดสอบ
${TEST_PRODUCT_PRICE}        100
${TEST_CATEGORY}             เครื่องดื่ม
${TEST_DESCRIPTION}          สินค้าสำหรับทดสอบระบบ

# ข้อมูลสินค้าที่แก้ไขแล้ว
${EDITED_NAME}                สินค้าทดสอบที่แก้ไขแล้ว
${EDITED_PRICE}              150

# ข้อมูลสินค้าสำหรับ Negative Testing
${INVALID_PRICE}             -100
${EMPTY_NAME}                ${EMPTY}
${EMPTY_PRICE}               ${EMPTY}
${EMPTY_CATEGORY}            ${EMPTY}
${EMPTY_DESCRIPTION}         ${EMPTY}

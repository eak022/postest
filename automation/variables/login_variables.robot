*** Variables ***
# ========================================
# ข้อมูลล็อกอินสำหรับการทดสอบ
# ========================================

# ข้อมูลล็อกอินที่ถูกต้อง
${VALID_USERNAME}        owner
${VALID_PASSWORD}        owner123
${VALID_USERNAME_2}      staff
${VALID_PASSWORD_2}      staff123

# ข้อมูลล็อกอินที่ผิด
${INVALID_USERNAME}      invalid_user
${INVALID_PASSWORD}      wrongpassword
${INVALID_USERNAME_2}    test_user
${INVALID_PASSWORD_2}    test123

# ข้อมูลล็อกอินว่าง
${EMPTY_USERNAME}        ${EMPTY}
${EMPTY_PASSWORD}        ${EMPTY}

# ข้อมูลล็อกอินพิเศษ
${SPECIAL_CHARS_USERNAME}    user@#$%
${SPECIAL_CHARS_PASSWORD}    pass@#$%
${LONG_USERNAME}             user_with_very_long_username_that_exceeds_normal_length
${LONG_PASSWORD}             password_with_very_long_password_that_exceeds_normal_length

# ข้อมูลล็อกอินตาม Role
${OWNER_USERNAME}        owner
${OWNER_PASSWORD}        owner123
${STAFF_USERNAME}        staff
${STAFF_PASSWORD}        staff123
${ADMIN_USERNAME}        admin
${ADMIN_PASSWORD}        admin123

# ข้อมูลล็อกอินสำหรับ Performance Testing
${PERF_USERNAME_1}       perf_user_1
${PERF_PASSWORD_1}       perf_pass_1
${PERF_USERNAME_2}       perf_user_2
${PERF_PASSWORD_2}       perf_pass_2
${PERF_USERNAME_3}       perf_user_3
${PERF_PASSWORD_3}       perf_pass_3

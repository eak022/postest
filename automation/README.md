# 🤖 Robot Framework Automation สำหรับระบบ POSible

## 📋 **ภาพรวม**
Robot Framework Automation สำหรับทดสอบระบบ POSible ครอบคลุมฟีเจอร์หลักต่างๆ เช่น การล็อกอิน การจัดการสินค้า การสร้างคำสั่งซื้อ และการชำระเงิน

## 🚀 **การติดตั้ง**

### 1. **ติดตั้ง Python**
```bash
# ดาวน์โหลดและติดตั้ง Python จาก python.org
# ตรวจสอบการติดตั้ง
python --version
```

### 2. **ติดตั้ง Robot Framework และ Dependencies**
```bash
# ติดตั้ง Robot Framework
pip install robotframework

# ติดตั้ง Selenium Library
pip install robotframework-seleniumlibrary

# ติดตั้ง Dependencies อื่นๆ
pip install -r requirements.txt
```

### 3. **ติดตั้ง WebDriver**
```bash
# ติดตั้ง Chrome WebDriver
pip install webdriver-manager

# หรือดาวน์โหลด ChromeDriver จาก chromedriver.chromium.org
```

## 📁 **โครงสร้างโฟลเดอร์**
```
automation/
├── keywords/                 # Keywords Libraries
│   ├── login_keywords.robot
│   └── product_keywords.robot
├── suites/                   # Test Suites
│   ├── login_test_suite.robot
│   └── product_test_suite.robot
├── config/                   # Configuration Files
│   └── robot_config.robot
├── reports/                  # Test Reports (สร้างอัตโนมัติ)
├── requirements.txt          # Python Dependencies
├── run_tests.bat            # Windows Batch Script
└── README.md                # ไฟล์นี้
```

## 🎯 **การใช้งาน**

### 1. **รัน Test Suites ทั้งหมด**
```bash
# ใช้ Batch Script (Windows)
run_tests.bat

# หรือใช้ Command Line
robot --outputdir reports suites/
```

### 2. **รัน Test Suite เฉพาะ**
```bash
# รัน Login Test Suite
robot --outputdir reports suites/login_test_suite.robot

# รัน Product Test Suite
robot --outputdir reports suites/product_test_suite.robot
```

### 3. **รัน Test Cases เฉพาะ**
```bash
# รัน Test Case เฉพาะ
robot --outputdir reports --include "TC01*" suites/login_test_suite.robot
```

### 4. **รันด้วย Tags**
```bash
# รันเฉพาะ Positive Tests
robot --outputdir reports --include "positive" suites/

# รันเฉพาะ Critical Tests
robot --outputdir reports --include "critical" suites/
```

## 🔧 **การปรับแต่ง**

### 1. **เปลี่ยน Browser**
แก้ไขไฟล์ `config/robot_config.robot`:
```robot
${BROWSER}    firefox    # หรือ edge, safari
```

### 2. **เปลี่ยน URL**
```robot
${BASE_URL}    http://your-domain.com
```

### 3. **เปลี่ยน Timeout**
```robot
${TIMEOUT}    15s    # เพิ่มเวลา timeout
```

## 📊 **Test Reports**

หลังรัน Test เสร็จ จะได้ไฟล์ในโฟลเดอร์ `reports/`:
- **`report.html`** - รายงานสรุปผลการทดสอบ
- **`log.html`** - รายละเอียดการทดสอบ
- **`screenshots/`** - Screenshots เมื่อ Test Fail
- **`output.xml`** - ผลลัพธ์ในรูปแบบ XML

## 🐛 **การแก้ไขปัญหา**

### 1. **WebDriver Error**
```bash
# ติดตั้ง webdriver-manager
pip install webdriver-manager

# หรือดาวน์โหลด WebDriver เอง
```

### 2. **Element Not Found**
- ตรวจสอบ XPath ใน Keywords
- เพิ่ม Wait Time
- ตรวจสอบว่า Element อยู่ในหน้าเว็บ

### 3. **Browser Not Opening**
- ตรวจสอบการติดตั้ง Chrome
- ตรวจสอบ ChromeDriver version
- ลองใช้ Browser อื่น

## 📝 **การเพิ่ม Test Cases ใหม่**

### 1. **สร้าง Keywords ใหม่**
```robot
# ใน keywords/new_keywords.robot
*** Keywords ***
ทำการทดสอบใหม่
    [Arguments]    ${parameter}
    [Documentation]    คำอธิบายการทำงาน
    # เขียน Keywords ตรงนี้
```

### 2. **สร้าง Test Suite ใหม่**
```robot
# ใน suites/new_test_suite.robot
*** Settings ***
Library    ../keywords/new_keywords.robot

*** Test Cases ***
TC01_ทดสอบใหม่
    [Documentation]    ทดสอบฟีเจอร์ใหม่
    ทำการทดสอบใหม่    ค่าพารามิเตอร์
```

## 🔄 **การอัปเดต**

### 1. **อัปเดต Dependencies**
```bash
pip install --upgrade robotframework
pip install --upgrade robotframework-seleniumlibrary
```

### 2. **อัปเดต Keywords**
- แก้ไขไฟล์ Keywords เมื่อ UI เปลี่ยน
- อัปเดต XPath เมื่อ Element เปลี่ยน
- เพิ่ม Keywords ใหม่ตามความต้องการ

## 📞 **การสนับสนุน**

หากมีปัญหาหรือคำถาม:
1. ตรวจสอบ Log Files ใน `reports/`
2. ดู Screenshots เมื่อ Test Fail
3. ตรวจสอบ Configuration Files
4. อ่าน Robot Framework Documentation

## 🎉 **ข้อดีของ Robot Framework**

- ✅ **ง่ายต่อการเขียน** - ใช้ภาษาไทยได้
- ✅ **อ่านง่าย** - เข้าใจได้แม้ไม่ใช่ Programmer
- ✅ **ยืดหยุ่น** - รองรับ Libraries หลายตัว
- ✅ **รายงานสวย** - HTML Reports ที่ดูง่าย
- ✅ **Cross-platform** - ใช้งานได้ทั้ง Windows, Mac, Linux
- ✅ **Community ใหญ่** - มีคนใช้และช่วยเหลือมาก

---

**Happy Testing! 🚀**

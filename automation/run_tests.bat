@echo off
echo ========================================
echo    Robot Framework Test Runner
echo    สำหรับระบบ POSible
echo ========================================
echo.

REM ตรวจสอบ Python และ Robot Framework
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] ไม่พบ Python กรุณาติดตั้ง Python ก่อน
    pause
    exit /b 1
)

robot --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] ไม่พบ Robot Framework กรุณาติดตั้งด้วย: pip install robotframework
    pause
    exit /b 1
)

echo [INFO] เริ่มการทดสอบ...
echo.

REM สร้างโฟลเดอร์สำหรับ reports
if not exist "reports" mkdir reports
if not exist "reports\screenshots" mkdir reports\screenshots
if not exist "reports\logs" mkdir reports\logs

REM รัน Test Suites ทั้งหมด
echo [INFO] รัน Login Test Suite...
robot --outputdir reports --report reports\login_report.html --log reports\login_log.html suites\login_test_suite.robot

echo [INFO] รัน Product Test Suite...
robot --outputdir reports --report reports\product_report.html --log reports\product_log.html suites\product_test_suite.robot

echo.
echo ========================================
echo    การทดสอบเสร็จสิ้น
echo    ดูรายงานได้ที่: reports\ folder
echo ========================================
echo.

REM เปิดโฟลเดอร์ reports
explorer reports

pause

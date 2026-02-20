*** Settings ***
Library          SeleniumLibrary
Resource        ../keywords/RegisterPageKeywords.robot
Resource        ../keywords/HomePageKeywords.robot
Variables       ../resources/config/config.yaml
Variables       ../resources/testdata/testdata.yaml
Suite Setup        Open Browser    ${baseUrl}    chrome
Suite Teardown     Close Browser


*** Test Cases ***
As a user, I want to register success
    When user register to future skill platform with ${email} ${firstName} ${lastName} ${phoneNumber} ${newPassWord} ${confirmPassword}
    Then future skill should display otp page after rerister with message "ระบบได้ส่งรหัส OTP ไปยังเบอร์โทรศัพท์"
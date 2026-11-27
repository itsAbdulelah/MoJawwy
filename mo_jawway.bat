<# :
@echo off
title MoJawway
chcp 65001 >nul
powershell -NoProfile -ExecutionPolicy Bypass -Command "$scriptPath='%~f0'; $code=[System.IO.File]::ReadAllText($scriptPath, [System.Text.Encoding]::UTF8); Invoke-Expression $code"
exit /b
#>

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# فحص وتنزيل أدوات ADB تلقائياً
if (-not (Test-Path "adb.exe")) {
    $res = [System.Windows.Forms.MessageBox]::Show(
        "أدوات ADB غير موجودة. هل تريد تنزيلها تلقائياً الآن؟`n`nADB tools missing. Download automatically now?",
        "MoJawway",
        [System.Windows.Forms.MessageBoxButtons]::YesNo,
        [System.Windows.Forms.MessageBoxIcon]::Question
    )
    if ($res -eq [System.Windows.Forms.DialogResult]::Yes) {
        Invoke-WebRequest -Uri 'https://dl.google.com/android/repository/platform-tools-latest-windows.zip' -OutFile 'pt.zip'
        Expand-Archive pt.zip -DestinationPath . -Force
        Copy-Item 'platform-tools\adb.exe' .
        Copy-Item 'platform-tools\AdbWinApi.dll' .
        Copy-Item 'platform-tools\AdbWinUsbApi.dll' .
        Remove-Item pt.zip -Force
        Remove-Item 'platform-tools' -Recurse -Force
    }
}

# مصفوفة اللغات (بدون إيموجي)
$script:currentLang = "ar"
$script:langData = @{
    "ar" = @{
        "app_title"      = "MoJawway - أداة تعديل جهاز جوي تي في 2.0";
        "header_title"   = "MoJawway";
        "header_sub"     = "أداة تعديل وتسريع رسيفر Jawwy TV 2.0 (STC TV Box)";
        "lang_toggle"    = "English";
        "card_conn"      = "إعدادات الاتصال بالجهاز";
        "ip_label"       = "عنوان IP الرسيفر:";
        "btn_check"      = "فحص الاتصال";
        "btn_reconnect"  = "إعادة محاولة الاتصال";
        "st_disconnected"= "[ غير متصل ]";
        "st_connected"   = "[ متصل وجاهز ]";
        "st_unauthorized"= "[ بانتظار الإذن ]";
        "st_error"       = "[ تعذر الوصول ]";
        "btn_debloat"    = "تطبيق التعديل الكامل وتسريع الجهاز (Debloat)";
        "btn_restore"    = "استعادة تطبيقات جوي الرسمية (Rollback)";
        "btn_anim"       = "تسريع حركة النوافذ فقط (0.5x)";
        "btn_reboot"     = "إعادة تشغيل الرسيفر الآن";
        "log_title"      = "سجل العمليات المباشر:";
        "btn_clear_log"  = "مسح السجل";
        "msg_ip_empty"   = "يرجى كتابة عنوان IP صالح لجهاز جوي تي في أولاً!";
        "msg_debloat_ok" = "تمت جميع التعديلات بنجاح بواسطة MoJawway!`nالجهاز يقوم بإعادة التشغيل الآن.";
        "msg_restore_ok" = "تمت استعادة كافة خدمات وتطبيقات جوي الرسمية بنجاح!";
        "msg_anim_ok"    = "تم تسريع حركة النوافذ والأنيميشن إلى 0.5x!";
        "prompt_tv"      = "انظر لشاشة التلفزيون واضغط (السماح دائماً Always Allow).";
        "log_ready"      = "النظام جاهز. أدخل IP الرسيفر ثم اضغط فحص الاتصال."
    };
    "en" = @{
        "app_title"      = "MoJawway - Jawwy TV 2.0 Debloat & Optimization Tool";
        "header_title"   = "MoJawway";
        "header_sub"     = "Debloat & Optimize Jawwy TV 2.0 (STC TV Box)";
        "lang_toggle"    = "العربية";
        "card_conn"      = "Device Connection Settings";
        "ip_label"       = "Device IP Address:";
        "btn_check"      = "Check Connection";
        "btn_reconnect"  = "Reconnect Device";
        "st_disconnected"= "[ Disconnected ]";
        "st_connected"   = "[ Connected ]";
        "st_unauthorized"= "[ Unauthorized ]";
        "st_error"       = "[ Unreachable ]";
        "btn_debloat"    = "Full Debloat & Optimization (Recommended)";
        "btn_restore"    = "Restore Official Jawwy Apps (Rollback)";
        "btn_anim"       = "Speed Up Animations Only (0.5x)";
        "btn_reboot"     = "Reboot TV Box Now";
        "log_title"      = "Live Execution Log:";
        "btn_clear_log"  = "Clear Log";
        "msg_ip_empty"   = "Please enter a valid TV box IP address first!";
        "msg_debloat_ok" = "All optimizations applied successfully by MoJawway!`nDevice is rebooting now.";
        "msg_restore_ok" = "All official Jawwy apps and services restored successfully!";
        "msg_anim_ok"    = "UI animations speed boosted to 0.5x successfully!";
        "prompt_tv"      = "Check your TV screen and choose (Always Allow).";
        "log_ready"      = "System ready. Enter device IP and click Check Connection."
    }
}

# لوحة الألوان
$theme = @{
    "bg"         = [System.Drawing.Color]::FromArgb(20, 22, 28);
    "header"     = [System.Drawing.Color]::FromArgb(27, 30, 38);
    "card"       = [System.Drawing.Color]::FromArgb(32, 36, 46);
    "card_alt"   = [System.Drawing.Color]::FromArgb(38, 43, 55);
    "accent"     = [System.Drawing.Color]::FromArgb(0, 180, 136);
    "accent_btn" = [System.Drawing.Color]::FromArgb(0, 160, 120);
    "blue"       = [System.Drawing.Color]::FromArgb(45, 125, 240);
    "orange"     = [System.Drawing.Color]::FromArgb(235, 130, 35);
    "input_bg"   = [System.Drawing.Color]::FromArgb(44, 49, 63);
    "text"       = [System.Drawing.Color]::FromArgb(242, 245, 250);
    "text_muted" = [System.Drawing.Color]::FromArgb(155, 165, 180);
    "log_bg"     = [System.Drawing.Color]::FromArgb(14, 16, 20);
    "log_text"   = [System.Drawing.Color]::FromArgb(110, 230, 160)
}

# إنشاء النافذة الرئيسية
$mainForm = New-Object System.Windows.Forms.Form
$mainForm.Text = $script:langData[$script:currentLang]["app_title"]
$mainForm.Size = New-Object System.Drawing.Size(560, 710)
$mainForm.StartPosition = "CenterScreen"
$mainForm.FormBorderStyle = "FixedDialog"
$mainForm.MaximizeBox = $false
$mainForm.BackColor = $theme["bg"]
$mainForm.ForeColor = $theme["text"]
$mainForm.Font = New-Object System.Drawing.Font("Segoe UI", 9)

# شريط العنوان العلوي (Header)
$pnlHeader = New-Object System.Windows.Forms.Panel
$pnlHeader.Location = New-Object System.Drawing.Point(0, 0)
$pnlHeader.Size = New-Object System.Drawing.Size(560, 75)
$pnlHeader.BackColor = $theme["header"]
$mainForm.Controls.Add($pnlHeader)

$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = $script:langData[$script:currentLang]["header_title"]
$lblTitle.Font = New-Object System.Drawing.Font("Segoe UI", 16, [System.Drawing.FontStyle]::Bold)
$lblTitle.ForeColor = $theme["accent"]
$lblTitle.Location = New-Object System.Drawing.Point(20, 10)
$lblTitle.Size = New-Object System.Drawing.Size(380, 32)
$pnlHeader.Controls.Add($lblTitle)

$lblSub = New-Object System.Windows.Forms.Label
$lblSub.Text = $script:langData[$script:currentLang]["header_sub"]
$lblSub.Font = New-Object System.Drawing.Font("Segoe UI", 8.5)
$lblSub.ForeColor = $theme["text_muted"]
$lblSub.Location = New-Object System.Drawing.Point(22, 44)
$lblSub.Size = New-Object System.Drawing.Size(380, 22)
$pnlHeader.Controls.Add($lblSub)

# زر التبديل بين اللغات
$btnLang = New-Object System.Windows.Forms.Button
$btnLang.Text = $script:langData[$script:currentLang]["lang_toggle"]
$btnLang.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$btnLang.Size = New-Object System.Drawing.Size(100, 36)
$btnLang.Location = New-Object System.Drawing.Point(430, 18)
$btnLang.FlatStyle = "Flat"
$btnLang.FlatAppearance.BorderSize = 1
$btnLang.FlatAppearance.BorderColor = $theme["accent"]
$btnLang.BackColor = $theme["card"]
$btnLang.ForeColor = $theme["text"]
$btnLang.Cursor = [System.Windows.Forms.Cursors]::Hand
$pnlHeader.Controls.Add($btnLang)

# بطاقة الاتصال (Connection Card)
$cardConn = New-Object System.Windows.Forms.Panel
$cardConn.Location = New-Object System.Drawing.Point(18, 90)
$cardConn.Size = New-Object System.Drawing.Size(510, 115)
$cardConn.BackColor = $theme["card"]
$mainForm.Controls.Add($cardConn)

$lblIp = New-Object System.Windows.Forms.Label
$lblIp.Text = $script:langData[$script:currentLang]["ip_label"]
$lblIp.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$lblIp.Location = New-Object System.Drawing.Point(15, 14)
$lblIp.Size = New-Object System.Drawing.Size(160, 25)
$cardConn.Controls.Add($lblIp)

$txtIp = New-Object System.Windows.Forms.TextBox
$txtIp.Text = "192.168.1."
$txtIp.Font = New-Object System.Drawing.Font("Segoe UI", 11)
$txtIp.Location = New-Object System.Drawing.Point(180, 12)
$txtIp.Size = New-Object System.Drawing.Size(165, 27)
$txtIp.BackColor = $theme["input_bg"]
$txtIp.ForeColor = $theme["text"]
$txtIp.BorderStyle = "FixedSingle"
$cardConn.Controls.Add($txtIp)

$lblStatus = New-Object System.Windows.Forms.Label
$lblStatus.Text = $script:langData[$script:currentLang]["st_disconnected"]
$lblStatus.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$lblStatus.ForeColor = $theme["text_muted"]
$lblStatus.Location = New-Object System.Drawing.Point(355, 12)
$lblStatus.Size = New-Object System.Drawing.Size(145, 27)
$lblStatus.TextAlign = "MiddleCenter"
$cardConn.Controls.Add($lblStatus)

$btnCheck = New-Object System.Windows.Forms.Button
$btnCheck.Text = $script:langData[$script:currentLang]["btn_check"]
$btnCheck.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$btnCheck.Size = New-Object System.Drawing.Size(235, 38)
$btnCheck.Location = New-Object System.Drawing.Point(15, 60)
$btnCheck.FlatStyle = "Flat"
$btnCheck.FlatAppearance.BorderSize = 0
$btnCheck.BackColor = $theme["blue"]
$btnCheck.ForeColor = [System.Drawing.Color]::White
$btnCheck.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardConn.Controls.Add($btnCheck)

$btnRecon = New-Object System.Windows.Forms.Button
$btnRecon.Text = $script:langData[$script:currentLang]["btn_reconnect"]
$btnRecon.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$btnRecon.Size = New-Object System.Drawing.Size(235, 38)
$btnRecon.Location = New-Object System.Drawing.Point(260, 60)
$btnRecon.FlatStyle = "Flat"
$btnRecon.FlatAppearance.BorderSize = 0
$btnRecon.BackColor = $theme["card_alt"]
$btnRecon.ForeColor = $theme["text"]
$btnRecon.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardConn.Controls.Add($btnRecon)

# بطاقة الأوامر والعمليات (Actions Card)
$cardActions = New-Object System.Windows.Forms.Panel
$cardActions.Location = New-Object System.Drawing.Point(18, 220)
$cardActions.Size = New-Object System.Drawing.Size(510, 195)
$cardActions.BackColor = $theme["card"]
$mainForm.Controls.Add($cardActions)

# الزر الرئيسي الكبير (Debloat)
$btnDebloat = New-Object System.Windows.Forms.Button
$btnDebloat.Text = $script:langData[$script:currentLang]["btn_debloat"]
$btnDebloat.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$btnDebloat.Size = New-Object System.Drawing.Size(480, 48)
$btnDebloat.Location = New-Object System.Drawing.Point(15, 15)
$btnDebloat.FlatStyle = "Flat"
$btnDebloat.FlatAppearance.BorderSize = 0
$btnDebloat.BackColor = $theme["accent_btn"]
$btnDebloat.ForeColor = [System.Drawing.Color]::White
$btnDebloat.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardActions.Controls.Add($btnDebloat)

# زر الاستعادة
$btnRestore = New-Object System.Windows.Forms.Button
$btnRestore.Text = $script:langData[$script:currentLang]["btn_restore"]
$btnRestore.Font = New-Object System.Drawing.Font("Segoe UI", 9.5, [System.Drawing.FontStyle]::Bold)
$btnRestore.Size = New-Object System.Drawing.Size(480, 38)
$btnRestore.Location = New-Object System.Drawing.Point(15, 75)
$btnRestore.FlatStyle = "Flat"
$btnRestore.FlatAppearance.BorderSize = 0
$btnRestore.BackColor = $theme["orange"]
$btnRestore.ForeColor = [System.Drawing.Color]::White
$btnRestore.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardActions.Controls.Add($btnRestore)

# زر الأنيميشن
$btnAnim = New-Object System.Windows.Forms.Button
$btnAnim.Text = $script:langData[$script:currentLang]["btn_anim"]
$btnAnim.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$btnAnim.Size = New-Object System.Drawing.Size(235, 40)
$btnAnim.Location = New-Object System.Drawing.Point(15, 125)
$btnAnim.FlatStyle = "Flat"
$btnAnim.FlatAppearance.BorderSize = 0
$btnAnim.BackColor = $theme["card_alt"]
$btnAnim.ForeColor = $theme["text"]
$btnAnim.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardActions.Controls.Add($btnAnim)

# زر إعادة التشغيل
$btnReboot = New-Object System.Windows.Forms.Button
$btnReboot.Text = $script:langData[$script:currentLang]["btn_reboot"]
$btnReboot.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$btnReboot.Size = New-Object System.Drawing.Size(235, 40)
$btnReboot.Location = New-Object System.Drawing.Point(260, 125)
$btnReboot.FlatStyle = "Flat"
$btnReboot.FlatAppearance.BorderSize = 0
$btnReboot.BackColor = $theme["card_alt"]
$btnReboot.ForeColor = $theme["text"]
$btnReboot.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardActions.Controls.Add($btnReboot)

# بطاقة سجل العمليات (Log Panel)
$cardLog = New-Object System.Windows.Forms.Panel
$cardLog.Location = New-Object System.Drawing.Point(18, 430)
$cardLog.Size = New-Object System.Drawing.Size(510, 225)
$cardLog.BackColor = $theme["card"]
$mainForm.Controls.Add($cardLog)

$lblLogTitle = New-Object System.Windows.Forms.Label
$lblLogTitle.Text = $script:langData[$script:currentLang]["log_title"]
$lblLogTitle.Font = New-Object System.Drawing.Font("Segoe UI", 9, [System.Drawing.FontStyle]::Bold)
$lblLogTitle.Location = New-Object System.Drawing.Point(15, 8)
$lblLogTitle.Size = New-Object System.Drawing.Size(350, 20)
$lblLogTitle.ForeColor = $theme["text_muted"]
$cardLog.Controls.Add($lblLogTitle)

$btnClearLog = New-Object System.Windows.Forms.Button
$btnClearLog.Text = $script:langData[$script:currentLang]["btn_clear_log"]
$btnClearLog.Font = New-Object System.Drawing.Font("Segoe UI", 8)
$btnClearLog.Size = New-Object System.Drawing.Size(85, 22)
$btnClearLog.Location = New-Object System.Drawing.Point(410, 6)
$btnClearLog.FlatStyle = "Flat"
$btnClearLog.FlatAppearance.BorderSize = 0
$btnClearLog.BackColor = $theme["card_alt"]
$btnClearLog.ForeColor = $theme["text_muted"]
$btnClearLog.Cursor = [System.Windows.Forms.Cursors]::Hand
$cardLog.Controls.Add($btnClearLog)

$txtLog = New-Object System.Windows.Forms.TextBox
$txtLog.Multiline = $true
$txtLog.ScrollBars = "Vertical"
$txtLog.ReadOnly = $true
$txtLog.Font = New-Object System.Drawing.Font("Consolas", 9.5)
$txtLog.BackColor = $theme["log_bg"]
$txtLog.ForeColor = $theme["log_text"]
$txtLog.BorderStyle = "None"
$txtLog.Location = New-Object System.Drawing.Point(15, 32)
$txtLog.Size = New-Object System.Drawing.Size(480, 178)
$txtLog.Text = "[*] " + $script:langData[$script:currentLang]["log_ready"] + "`r`n"
$cardLog.Controls.Add($txtLog)

# دالة التدوين في السجل
function Add-Log($message) {
    $timestamp = (Get-Date).ToString("HH:mm:ss")
    $txtLog.AppendText("[$timestamp] $message`r`n")
    $mainForm.Refresh()
}

# دالة تبديل اللغة وتحديث الواجهة
function Switch-Language {
    $cur = $script:langData[$script:currentLang]
    $mainForm.Text = $cur["app_title"]
    $lblTitle.Text = $cur["header_title"]
    $lblSub.Text = $cur["header_sub"]
    $btnLang.Text = $cur["lang_toggle"]
    $lblIp.Text = $cur["ip_label"]
    $btnCheck.Text = $cur["btn_check"]
    $btnRecon.Text = $cur["btn_reconnect"]
    $btnDebloat.Text = $cur["btn_debloat"]
    $btnRestore.Text = $cur["btn_restore"]
    $btnAnim.Text = $cur["btn_anim"]
    $btnReboot.Text = $cur["btn_reboot"]
    $lblLogTitle.Text = $cur["log_title"]
    $btnClearLog.Text = $cur["btn_clear_log"]

    if ($script:currentLang -eq "ar") {
        $lblIp.TextAlign = "MiddleRight"
        $lblLogTitle.TextAlign = "MiddleRight"
    } else {
        $lblIp.TextAlign = "MiddleLeft"
        $lblLogTitle.TextAlign = "MiddleLeft"
    }
}

$btnLang.Add_Click({
    if ($script:currentLang -eq "ar") {
        $script:currentLang = "en"
    } else {
        $script:currentLang = "ar"
    }
    Switch-Language
    Add-Log "Switched language to: $($script:currentLang.ToUpper())"
})

$btnClearLog.Add_Click({ $txtLog.Clear() })

# دالة التحقق من الاتصال
function Test-AdbConnection {
    $ip = $txtIp.Text.Trim()
    $cur = $script:langData[$script:currentLang]
    if ($ip -eq "" -or $ip -eq "192.168.1.") {
        [System.Windows.Forms.MessageBox]::Show($cur["msg_ip_empty"], "MoJawway", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Warning)
        return $false
    }
    
    Add-Log "Connecting to $ip:5555 ..."
    $out = .\adb.exe connect "$($ip):5555" 2>&1 | Out-String
    Add-Log $out.Trim()
    
    $devs = .\adb.exe devices | Out-String
    if ($devs -match "$ip:5555\s+device") {
        $lblStatus.Text = $cur["st_connected"]
        $lblStatus.ForeColor = $theme["accent"]
        Add-Log "SUCCESS: Connection verified and authorized."
        return $true
    } elseif ($devs -match "$ip:5555\s+unauthorized") {
        $lblStatus.Text = $cur["st_unauthorized"]
        $lblStatus.ForeColor = $theme["orange"]
        Add-Log "WARNING: " + $cur["prompt_tv"]
        return $false
    } else {
        $lblStatus.Text = $cur["st_error"]
        $lblStatus.ForeColor = [System.Drawing.Color]::FromArgb(235, 75, 75)
        Add-Log "ERROR: Unable to communicate with device. Verify IP & Wi-Fi."
        return $false
    }
}

$btnCheck.Add_Click({ Test-AdbConnection })

$btnRecon.Add_Click({
    Add-Log "Restarting ADB Server and re-probing..."
    .\adb.exe kill-server | Out-Null
    .\adb.exe start-server | Out-Null
    Test-AdbConnection
})

# زر تطبيق التعديل الكامل
$btnDebloat.Add_Click({
    $cur = $script:langData[$script:currentLang]
    if (-not (Test-AdbConnection)) { return }
    
    Add-Log "== Starting Full Optimization via MoJawway =="
    Add-Log "[1/4] Disabling official Jawwy launcher and player..."
    .\adb.exe shell 'pm disable-user --user 0 com.intigral.jawwytv.launcher; pm disable-user --user 0 net.intigral.jawwytv.launcher; pm disable-user --user 0 com.intigral.jawwytv; pm disable-user --user 0 net.intigral.jawwytv; pm disable-user --user 0 com.intigral.padi' | Out-Null
    
    Add-Log "[2/4] Disabling TR-069, diagnostics and OTA updates..."
    .\adb.exe shell 'pm disable-user --user 0 com.sdt.android.tr069; pm disable-user --user 0 com.sdt.diagnose; pm disable-user --user 0 com.sdt.logtools; pm disable-user --user 0 com.sdt.intigral.deviceauthentication; pm disable-user --user 0 com.sdt.remotecontrolota; pm disable-user --user 0 com.sdt.rcuotaActivity; pm disable-user --user 0 android.autoinstalls.config.AMLIntigralSTBAndroid.device' | Out-Null
    
    Add-Log "[3/4] Neutralizing Irdeto AppWatch (Safe Mode via AppOps)..."
    .\adb.exe shell 'cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND ignore; cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND ignore' | Out-Null
    
    Add-Log "[4/4] Boosting UI Animation speeds (0.5x)..."
    .\adb.exe shell 'settings put global window_animation_scale 0.5; settings put global transition_animation_scale 0.5; settings put global animator_duration_scale 0.5' | Out-Null
    
    Add-Log "Rebooting device..."
    .\adb.exe reboot | Out-Null
    Add-Log "Optimization process completed successfully!"
    [System.Windows.Forms.MessageBox]::Show($cur["msg_debloat_ok"], "MoJawway", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
})

# زر الاستعادة
$btnRestore.Add_Click({
    $cur = $script:langData[$script:currentLang]
    if (-not (Test-AdbConnection)) { return }
    
    Add-Log "== Restoring Original System State =="
    .\adb.exe shell 'pm enable com.intigral.jawwytv.launcher; pm enable net.intigral.jawwytv.launcher; pm enable com.intigral.jawwytv; pm enable net.intigral.jawwytv; pm enable com.intigral.padi; pm enable com.sdt.android.tr069; pm enable com.sdt.diagnose; pm enable com.sdt.logtools; pm enable com.sdt.intigral.deviceauthentication; pm enable com.sdt.remotecontrolota; pm enable com.sdt.rcuotaActivity; pm enable android.autoinstalls.config.AMLIntigralSTBAndroid.device; cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND allow; cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND allow' | Out-Null
    
    Add-Log "Restoration done. Rebooting device..."
    .\adb.exe reboot | Out-Null
    [System.Windows.Forms.MessageBox]::Show($cur["msg_restore_ok"], "MoJawway", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
})

# زر الأنيميشن فقط
$btnAnim.Add_Click({
    $cur = $script:langData[$script:currentLang]
    if (-not (Test-AdbConnection)) { return }
    Add-Log "Setting animation scale to 0.5x..."
    .\adb.exe shell 'settings put global window_animation_scale 0.5; settings put global transition_animation_scale 0.5; settings put global animator_duration_scale 0.5' | Out-Null
    Add-Log "Animations updated!"
    [System.Windows.Forms.MessageBox]::Show($cur["msg_anim_ok"], "MoJawway", [System.Windows.Forms.MessageBoxButtons]::OK, [System.Windows.Forms.MessageBoxIcon]::Information)
})

# زر إعادة التشغيل
$btnReboot.Add_Click({
    if (-not (Test-AdbConnection)) { return }
    Add-Log "Rebooting device..."
    .\adb.exe reboot | Out-Null
})

# تهيئة أولية للنصوص
Switch-Language
$mainForm.ShowDialog() | Out-Null

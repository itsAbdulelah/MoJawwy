<div align="center">

# 🚀 MoJawwy

### أداة التحسين وإزالة التطبيقات غير المرغوب فيها لجهاز جوّي تي في 2.0  
**The Ultimate Debloat, Optimization & Management Suite for Jawwy TV 2.0 (STC TV Box)**

[![Platform](https://img.shields.io/badge/Platform-Android%20TV%2012-brightgreen?style=for-the-badge&logo=android)](https://github.com/itsAbdulelah/MoJawwy)
[![Device](https://img.shields.io/badge/Device-Jawwy%20TV%202.0%20%7C%20SDT-orange?style=for-the-badge&logo=google-tv)](https://github.com/itsAbdulelah/MoJawwy)
[![Architecture](https://img.shields.io/badge/Mode-Zero--Install%20GUI-blue?style=for-the-badge&logo=windows)](https://github.com/itsAbdulelah/MoJawwy)
[![License](https://img.shields.io/badge/License-MIT-purple?style=for-the-badge)](LICENSE)

<br/>

> **الوصف المختصر للمشروع:**  
> أداة محمولة خفيفة تعمل بنقرة زر واحدة (أو عبر برومبت ذكاء اصطناعي جاهز) لتحويل رسيفر جوّي تي في 2.0 إلى جهاز أندرويد خام وفائق السرعة، مع تحييد خدمات الرقابة Irdeto وخدمات TR-069 بأمان تام، والإقلاع المباشر على لانشر UrTV.

<br/>

**[🇸🇦 النسخة العربية](#-النسخة-العربية)** • **[🇬🇧 English Documentation](#-english-documentation)**

---

</div>

<a name="-النسخة-العربية"></a>
# 🇸🇦 النسخة العربية

## 📖 وصف المشروع
أداة **MoJawway** صُممت خصيصاً لأجهزة **Jawwy TV 2.0 (Android TV 12)** التابعة لشركة الاتصالات السعودية (STC). تهدف الأداة إلى تحويل الرسيفر المقيد بخدمات وواجهات المشغل الافتراضية إلى جهاز أندرويد تلفزيوني خام، سريع ونظيف تماماً، مع التخلص من خدمات المراقبة والتحديثات الإجبارية واستهلاك الموارد الزائد، **مع ضمان عدم الوقوع في مشاكل إعادة التشغيل المتكرر (Watchdog Reboot / Bootloop)**.

---

## 🌟 اللانشر المستحسن: UrTV Home
نوصي بشدة بتثبيت لانشر **[UrTV](https://github.com/tshi-dev/UrTV)** كاللانشر الأساسي للرسيفر:
- 🔗 **رابط المستودع والتحميل:** [https://github.com/tshi-dev/UrTV](https://github.com/tshi-dev/UrTV)
-  المميزات: واجهة عربية أنيقة وعصرية، خفيف وسريع جداً على شاشات الأندرويد، يدعم مواقيت الصلاة والطقس وخالٍ تماماً من الإعلانات.
- *(خيارات بديلة ممتازة: [Projectivy Launcher](https://github.com/spocky/mimir-launcher) أو [FLauncher](https://gitlab.com/etiennep/flauncher)).*

---

## ⚡ مقارنة سريعة: قبل وبعد استخدام MoJawway

| الميزة | قبل التعديل (الوضع الافتراضي) | بعد تشغيل MoJawway 🚀 |
| :--- | :--- | :--- |
| **واجهة الإقلاع** | إجبارية على واجهة جوّي والإعلانات | إقلاع فوري مباشر على لانشر UrTV |
| **سرعة واستجابة النظام** | بطء وثقل وتقطيع في التنقل | سلاسة تامة وسرعة استجابة مضاعفة (60fps) |
| **خدمات المراقبة والتشخيص** | تعمل بالخلفية وترسل بيانات الاستخدام | معطلة بالكامل (TR-069 & Telemetry Disabled) |
| **التحديثات الهوائية** | تحديثات إجبارية قد تغلق الثغرات | إيقاف التحديثات القسرية عن بُعد |
| **استهلاك الذاكرة (RAM)** | استنزاف عالي للموارد من مشغلات جوي | تحرير أكثر من 600MB من الذاكرة العشوائية |
| **حماية Irdeto AppWatch** | مراقبة مستمرة للأنشطة | تحييد آمن بالكامل دون التسبب بانهيار النظام |

---

## 🧭 مخطط سير العمل (Workflow)

```mermaid
flowchart LR
    A["تثبيت لانشر UrTV\n(اللانشر المستحسن)"] --> B["تفعيل USB Debugging\nعبر Activity Launcher"]
    B --> C["تشغيل أداة MoJawway\n(أو أمر الذكاء الاصطناعي)"]
    C --> D["تحييد Irdeto AppWatch\nعبر صلاحيات AppOps"]
    D --> E["تعطيل خدمات جوي\nوالمراقبة و TR-069"]
    E --> F["تسريع الأنيميشن (0.5x)\nوإعادة تشغيل الجهاز"]
    F --> G["جهاز خام سريع ومستقر ✅"]
```

---

## ⚠️ تنبيه أمني حاسم قبل البدء
> [!IMPORTANT]
> **يجب تثبيت لانشر بديل (مثل UrTV) على الرسيفر قبل تنفيذ التعديل!**
> إذا تم تعطيل واجهة جوي الرسمية بدون وجود لانشر بديل مثبت في النظام، سيعلق الجهاز على شاشة سوداء لعدم وجود واجهة للإقلاع.

---

## 🛠️ الخطوة 0: إظهار خيارات المطور وتفعيل تصحيح الأخطاء (USB Debugging)
في أجهزة **Jawwy TV 2.0**، يتم إخفاء قائمة «خيارات المطور» برمجياً ولا تظهر بالضغط على رقم الإصدار. لتجاوز هذا الحظر واستعراض القائمة:

### 1. تثبيت تطبيق Activity Launcher (مشغل النشاط):
اختر الطريقة الأسهل لك:
- **متجر Google Play:** ابحث عن التطبيق في المتجر، أو عبر [رابط متجر Google Play](https://play.google.com/store/apps/details?id=de.szalkowski.activitylauncher).
- **فلاش ميموري (USB):** حمّل ملف الـ APK وضعه في فلاشة وثبته عبر أي متصفح ملفات على التلفزيون.
- **تطبيق LocalSend:** ثبّت تطبيق LocalSend على هاتفك والرسيفر، وأرسل ملف الـ APK لاسلكياً عبر نفس شبكة الواي فاي وثبته مباشرة.

### 2. خطوات تفعيل USB Debugging:
1. افتح تطبيق **Activity Launcher** على التلفزيون.
2. في خانة البحث بالأعلى اكتب: `Development`
3. اختر النشاط التابع لقسم الإعدادات (Settings) باسم `Development` أو `DevelopmentSettingsDashboardActivity`.
4. ستفتح لك مباشرة صفحة **خيارات المطور (Developer Options)** المخفية.
5. قم بتفعيل الخيارات التالية:
   - **تصحيح أخطاء USB (USB Debugging)**.
   - **تصحيح أخطاء الشبكة اللاسلكية (Wireless / Network Debugging)** إن وُجد.
6. افتح إعدادات الشبكة بالرسيفر واحفظ عنوان الـ **IP** (مثال: `192.168.1.50`).

---

## 🤖 خيار التنفيذ عبر الذكاء الاصطناعي (AI Prompt Automation)
إذا كنت تستخدم أحد مساعدي الذكاء الاصطناعي المتصلين بالنظام أو الطرفية (مثل **Antigravity**، **Cursor**، **Claude Code**، أو أي أداة طرفية ذكية)، يمكنك نسخ هذا البرومبت الجاهز وسيقوم الذكاء الاصطناعي بتنفيذ التعديل بالكامل دون أي تدخل منك:

```text
لدي جهاز Android TV (Jawwy TV 2.0) على نفس الشبكة المحلية بعنوان IP: [ضع_الـIP_هنا].
أريدك أن تنفذ تعديل MoJawway بالكامل عبر ADB آلياً:
1. تأكد من توفر ADB على جهازي، وإذا لم يكن موجوداً قم بتنزيل أدوات platform-tools واستخدامها مؤقتاً.
2. اتصل بالجهاز عبر المنفذ 5555.
3. قم بتعطيل لانشر جوي والخدمات التابعة له:
   - com.intigral.jawwytv.launcher
   - net.intigral.jawwytv.launcher
   - com.intigral.jawwytv
   - net.intigral.jawwytv
   - com.intigral.padi
4. عطل خدمات المراقبة والتحديثات الإجبارية:
   - com.sdt.android.tr069
   - com.sdt.diagnose
   - com.sdt.logtools
   - com.sdt.intigral.deviceauthentication
   - com.sdt.remotecontrolota
   - com.sdt.rcuotaActivity
   - android.autoinstalls.config.AMLIntigralSTBAndroid.device
5. حيّد خدمة com.irdeto.appwatch بحظرها من الخلفية عبر appops (RUN_IN_BACKGROUND و RUN_ANY_IN_BACKGROUND إلى ignore) دون تعطيلها أو حذفها لتجنب الانهيار (Watchdog Reboot).
6. سرّع حركة النوافذ (window_animation_scale، transition_animation_scale، animator_duration_scale إلى 0.5).
7. أعد تشغيل الجهاز فور الانتهاء.
```

---

## 🖥️ طريقة استخدام أداة MoJawway بالواجهة الرسومية

1. حمّل ملف **`mo_jawway.bat`** من المستودع وضعه داخل مجلد على كمبيوترك.
2. اضغط مرتين (Double Click) على الملف لتشغيله.
3. تقوم الأداة تلقائياً بفحص أدوات **ADB** وتحميلها من خوادم Google الرسمية في حال عدم وجودها.
4. تفتح لك واجهة البرنامج العصرية:
   - اكتب عنوان IP الرسيفر في الخانة المخصصة.
   - اضغط زر **[ فحص الاتصال ]** (تأكد من شاشة التلفزيون واضغط **السماح دائماً Always Allow** عند ظهور المطالبة).
   - بعد أن تظهر حالة الاتصال باللون الأخضر `[ متصل وجاهز ]`، اضغط الزر الأخضر الرئيسي:  
     👉 **[ تطبيق التعديل الكامل وتسريع الجهاز (Debloat) ]**
5. ستنفذ الأداة كافة الأوامر تلقائياً ويُعاد تشغيل الرسيفر ليفتح فوراً على لانشر UrTV الجديد!

---

## 💡 السر التقني: كيف حلت MoJawway مشكلة Irdeto AppWatch؟
تطبيق `com.irdeto.appwatch` مصنف في النظام كخدمة مستمرة `PERSISTENT` تتبع معرّف النظام `UID 1000`:
* إذا تم حذفه (`pm uninstall`) أو تعطيله (`pm disable`)، يستشعر معالج النظام خللاً حرجاً في النواة ويقوم بعمل **إعادة تشغيل قسرية مستمرة (Watchdog Reboot Loop)**.
* إذا تم تجميده (`pm suspend`)، تظهر نوافذ منبثقة مزعجة للمستخدم عند كل عملية إقلاع.

**الحل الهندسي في MoJawway:**  
حظر نشاط التطبيق في الخلفية نهائياً عبر طبقة إدارة الصلاحيات `appops`:
```bash
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND ignore
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND ignore
```
هذا الأمر يجعل النظام يرى التطبيق موجوداً، بينما يُحرم برمجياً من أي نشاط خفي في الخلفية، مما يضمن استقرار الجهاز بنسبة 100%.

---

## 📋 تفاصيل الحزم والخدمات المعطلة

| الحزمة (Package Name) | الوظيفة | الإجراء المتبع |
| :--- | :--- | :--- |
| `com.intigral.jawwytv.launcher` | واجهة لانشر جوّي الرسمية | تعطيل كامل (`disable-user`) |
| `net.intigral.jawwytv.launcher` | مشغل لانشر جوّي الاحتياطي | تعطيل كامل (`disable-user`) |
| `com.intigral.jawwytv` | تطبيق ومشغل البث الافتراضي | تعطيل كامل (`disable-user`) |
| `net.intigral.jawwytv` | خدمات البث والمحتوى التابعة لجوّي | تعطيل كامل (`disable-user`) |
| `com.intigral.padi` | خدمة تسجيل الدخول واشتراكات جوّي | تعطيل كامل (`disable-user`) |
| `com.sdt.android.tr069` | بروتوكول الإدارة والتحكم عن بُعد | تعطيل كامل (`disable-user`) |
| `com.sdt.diagnose` | سجلات المراقبة والتشخيص | تعطيل كامل (`disable-user`) |
| `com.sdt.logtools` | أدوات تجميع سجلات الاستخدام | تعطيل كامل (`disable-user`) |
| `com.sdt.intigral.deviceauthentication` | التحقق الإجباري من هوية الجهاز | تعطيل كامل (`disable-user`) |
| `com.sdt.remotecontrolota` | التحديث الهوائي الإجباري للريموت | تعطيل كامل (`disable-user`) |
| `com.sdt.rcuotaActivity` | نشاط التحديث التلقائي للريموت | تعطيل كامل (`disable-user`) |
| `android.autoinstalls.config.AMLIntigralSTBAndroid.device` | التثبيت التلقائي للتطبيقات المفروضة | تعطيل كامل (`disable-user`) |
| `com.irdeto.appwatch` | نظام المراقبة والحماية من الطرف الثالث | تحييد عبر `appops ignore` |

---

## 🔄 استعادة الوضع الأصلي (Rollback)
إذا رغبت في أي وقت بالعودة لحالة الجهاز الأصلية، يمكنك الضغط على زر **[ استعادة تطبيقات جوي الرسمية ]** من داخل واجهة الأداة، أو يدوياً عبر أوامر ADB:
```bash
adb shell pm enable com.intigral.jawwytv.launcher
adb shell pm enable net.intigral.jawwytv.launcher
adb shell pm enable com.intigral.jawwytv
adb shell pm enable net.intigral.jawwytv
adb shell pm enable com.intigral.padi
adb shell pm enable com.sdt.android.tr069
adb shell pm enable com.sdt.diagnose
adb shell pm enable com.sdt.logtools
adb shell pm enable com.sdt.intigral.deviceauthentication
adb shell pm enable com.sdt.remotecontrolota
adb shell pm enable com.sdt.rcuotaActivity
adb shell pm enable android.autoinstalls.config.AMLIntigralSTBAndroid.device
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND allow
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND allow
adb reboot
```

---
---

<a name="-english-documentation"></a>
# 🇬🇧 English Documentation

## 📖 Project Description
**MoJawway** is a modern debloat and optimization toolkit crafted specifically for the **Jawwy TV 2.0 (STC TV Box)** powered by **Android TV 12**. It transforms the operator-restricted TV box into an agile, clean stock Android TV environment with zero bloatware, blocked remote tracking (TR-069), and guaranteed stability against kernel watchdog reboots.

---

## 🌟 Recommended Launcher: UrTV Home
We strongly recommend using **[UrTV](https://github.com/tshi-dev/UrTV)** as the primary launcher for your TV box:
- 🔗 **GitHub Repository & Releases:** [https://github.com/tshi-dev/UrTV](https://github.com/tshi-dev/UrTV)
- Features: Elegant Arabic UI support, prayer times, weather display, super lightweight, open source, and completely ad-free.
- *(Alternative solid choices: [Projectivy Launcher](https://github.com/spocky/mimir-launcher) or [FLauncher](https://gitlab.com/etiennep/flauncher)).*

---

## ⚡ Quick Comparison: Stock vs MoJawway

| Feature | Stock Firmware | With MoJawway 🚀 |
| :--- | :--- | :--- |
| **Boot Experience** | Locked to heavy Jawwy UI & ads | Direct instant boot to UrTV launcher |
| **System Responsiveness** | Noticeable lag, heavy UI animations | Ultra-smooth 60fps responsive navigation |
| **Diagnostics & Telemetry** | Active in background, collecting logs | Fully disabled (TR-069 & Telemetry) |
| **Forced OTA Updates** | Automatic background updates | Suppressed & disabled |
| **RAM Utilization** | Heavy background memory overhead | Frees over 600MB of RAM |
| **Irdeto AppWatch Handling**| Persistent surveillance layer | Safely neutralized via AppOps (zero crashes) |

---

## ⚠️ Critical Safety Warning
> [!IMPORTANT]
> **Always install an alternative launcher (such as UrTV) BEFORE applying the modifications!**
> Disabling the stock launcher without an existing third-party launcher will cause the system to boot into a blank black screen.

---

## 🛠️ Step 0: Unhide Developer Options & Enable USB Debugging
On **Jawwy TV 2.0**, Developer Options are hidden inside the carrier image and cannot be enabled through the traditional 7-clicks method. To access the hidden settings:

### 1. Install Activity Launcher:
- **Google Play Store:** Search for **Activity Launcher** on your TV, or visit [Google Play Store](https://play.google.com/store/apps/details?id=de.szalkowski.activitylauncher).
- **USB Flash Drive:** Download the APK on your PC, transfer to a USB flash drive, and install via any TV file manager.
- **LocalSend:** Install LocalSend on both your phone/PC and TV to transfer the APK over local Wi-Fi.

### 2. Enabling USB Debugging:
1. Open **Activity Launcher** on the TV.
2. In the search box, type: `Development`
3. Under the Settings category, select `Development` or `DevelopmentSettingsDashboardActivity`.
4. In the hidden Developer Options menu, turn on:
   - **USB Debugging**
   - **Wireless / Network Debugging** (if available)
5. Check your TV Network Settings and note down its local **IP address** (e.g., `192.168.1.50`).

---

## 🤖 AI Assistant Automation Option (AI Prompt)
If you are using an AI coding/terminal assistant (such as **Antigravity**, **Cursor**, or **Claude Code**), you can simply copy and paste this ready prompt:

```text
I have an Android TV box (Jawwy TV 2.0) on my local network at IP: [INSERT_IP_HERE].
Please execute the MoJawway debloating and optimization process via ADB automatically:
1. Verify if ADB is installed locally; if not, download platform-tools temporarily and use them.
2. Connect to the TV box at port 5555.
3. Disable Jawwy launcher and player packages:
   - com.intigral.jawwytv.launcher
   - net.intigral.jawwytv.launcher
   - com.intigral.jawwytv
   - net.intigral.jawwytv
   - com.intigral.padi
4. Disable telemetry, remote diagnostics, and OTA updates:
   - com.sdt.android.tr069
   - com.sdt.diagnose
   - com.sdt.logtools
   - com.sdt.intigral.deviceauthentication
   - com.sdt.remotecontrolota
   - com.sdt.rcuotaActivity
   - android.autoinstalls.config.AMLIntigralSTBAndroid.device
5. Neutralize com.irdeto.appwatch by ignoring background execution via appops (set RUN_IN_BACKGROUND and RUN_ANY_IN_BACKGROUND to ignore) without disabling/uninstalling it to prevent watchdog reboots.
6. Speed up UI animations (set window_animation_scale, transition_animation_scale, animator_duration_scale to 0.5).
7. Reboot the device upon completion.
```

---

## 🖥️ Running the MoJawway GUI Tool

1. Download **`mo_jawway.bat`** from this repository.
2. Double-click the file to launch.
3. The script automatically verifies and pulls the official Google platform-tools (ADB) if missing.
4. In the **MoJawway** interface:
   - Enter your TV box's local IP address.
   - Click **[ Check Connection ]** (Check your TV screen and select **Always Allow** on the authorization prompt).
   - Once connection indicates `[ Connected ]`, click:  
     👉 **[ Full Debloat & Optimization (Recommended) ]**
5. All tweaks will apply in seconds and the device will reboot into your clean, fast UrTV setup!

---

## 💡 The Technical Secret: Neutralizing Irdeto AppWatch
The package `com.irdeto.appwatch` is flagged as `PERSISTENT` and bound to `UID 1000`:
* Attempting `pm uninstall` or `pm disable` triggers a kernel watchdog panic and immediate **reboot loop**.
* Using `pm suspend` causes nagging system popups upon every boot.

**The MoJawway Fix:**  
We silence the application completely through the Android application operations layer (`appops`):
```bash
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND ignore
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND ignore
```
This denies any background runtime privileges while keeping the package registered, ensuring 100% system stability.

---

## 🔄 Rollback & Recovery
To restore the device back to factory state at any time, click **[ Restore Official Jawwy Apps ]** in the tool or execute the following ADB commands:
```bash
adb shell pm enable com.intigral.jawwytv.launcher
adb shell pm enable net.intigral.jawwytv.launcher
adb shell pm enable com.intigral.jawwytv
adb shell pm enable net.intigral.jawwytv
adb shell pm enable com.intigral.padi
adb shell pm enable com.sdt.android.tr069
adb shell pm enable com.sdt.diagnose
adb shell pm enable com.sdt.logtools
adb shell pm enable com.sdt.intigral.deviceauthentication
adb shell pm enable com.sdt.remotecontrolota
adb shell pm enable com.sdt.rcuotaActivity
adb shell pm enable android.autoinstalls.config.AMLIntigralSTBAndroid.device
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND allow
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND allow
adb reboot
```

---

## ⚖️ Disclaimer
*This project is an independent community tool for hardware performance optimization. All product names, trademarks, and registered trademarks (STC, Jawwy, Intigral, SDT, Irdeto) belong to their respective owners.*

---

## 📄 License
This project is released under the [MIT License](LICENSE).

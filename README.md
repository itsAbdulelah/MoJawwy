# MoJawway 🚀

[![GitHub License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/Platform-Android%20TV%2012-brightgreen.svg)]()
[![Device](https://img.shields.io/badge/Device-Jawwy%20TV%202.0%20%7C%20STC%20TV-orange.svg)]()
[![Tools](https://img.shields.io/badge/Tool-ADB%20GUI%20Tool-teal.svg)]()

> **[🇸🇦 اضغط هنا للنسخة العربية](#-النسخة-العربية)** | **[🇬🇧 Click here for English](#-english-version)**

---

<a name="-النسخة-العربية"></a>
# 🇸🇦 النسخة العربية

## 📌 نظرة عامة عن أداة MoJawway
أداة وسكربت متكامل لتعديل وتحسين أجهزة **Jawwy TV 2.0 (STC TV Box)** العاملة بنظام **Android TV 12**، لتحويل الرسيفر إلى جهاز أندرويد تلفزيوني خام، فائق السرعة وخالٍ تماماً من الواجهات الثقيلة والإعلانات والخدمات التجسسية والمراقبة عن بعد، مع الحفاظ على استقرار النظام الكامل 100% دون الوقوع في مشاكل إعادة التشغيل المتكرر (Bootloop / Watchdog Reboot).

### ✨ مميزات التعديل عبر MoJawway
- ✅ **إقلاع فوري على اللانشر البديل:** فتح الجهاز مباشرة على أي لانشر تختاره (URTV Home، Projectivy Launcher، FLauncher).
- ✅ **إيقاف المراقبة والتحديثات الإجبارية:** تعطيل خدمات TR-069 وسجلات التشخيص عن بعد والتحديثات التلقائية.
- ✅ **تحرير موارد المعالج والذاكرة (RAM):** تخفيف الحمل على النظام والتخلص من البطء والتقطيع.
- ✅ **تحييد خدمة الحماية Irdeto AppWatch:** حل تقني مبتكر يوقف نشاطها الخفي بالخلفية دون التسبب في انهيار النظام.
- ✅ **تسريع حركة النوافذ (Animations):** مضاعفة سرعة التنقل بين القوائم إلى ضعف السرعة الافتراضية.
- ✅ **واجهة رسومية ثنائية اللغة:** تطبيق Windows محمول ومستقل بنقرة زر دون الحاجة لتثبيت برامج مسبقة.

---

## ⚠️ تنبيه أمني حاسم قبل البدء
> **يجب تثبيت لانشر بديل على التلفزيون أولاً قبل تعطيل لانشر جوّي الرسمي!**
> إذا قمت بتعطيل اللانشر دون وجود لانشر بديل مثبت مسبقاً، فلن يجد النظام واجهة يقلع عليها وسيعلق الجهاز على شاشة سوداء.

---

## 🛠️ الخطوة 0: إظهار خيارات المطور وتفعيل تصحيح الأخطاء (USB Debugging)
في أجهزة **Jawwy TV 2.0**، قامت شركة الاتصالات بإخفاء خيار «خيارات المطور» من قائمة الإعدادات الرسمية، ولا يمكن إظهاره بالنقر المتكرر على رقم الإصدار. لتجاوز هذا الحظر:

### طرق تثبيت تطبيق مشغل النشاط (Activity Launcher):
1. **عبر متجر Google Play:** ابحث في متجر التطبيقات بالتلفزيون عن **Activity Launcher**، أو ثبته عبر [Google Play Store](https://play.google.com/store/apps/details?id=de.szalkowski.activitylauncher).
2. **عبر فلاشة USB:** حمّل ملف الـ APK على كمبيوترك ثم انقله إلى ذاكرة فلاشية وثبته على الرسيفر.
3. **عبر تطبيق LocalSend:** ثبّت تطبيق LocalSend على هاتفك والتلفزيون وأرسل ملف APK لاسلكياً عبر نفس شبكة الواي فاي وثبته مباشرة.

### خطوات التفعيل عبر Activity Launcher:
1. افتح تطبيق **Activity Launcher** على التلفزيون.
2. في خانة البحث بالأعلى اكتب: `Development`
3. اختر النشاط المسمى `Development` أو `DevelopmentSettingsDashboardActivity` التابع لقسم الإعدادات (Settings).
4. ستفتح لك صفحة **خيارات المطور (Developer Options)** المخفية.
5. قم بتفعيل الخيارات التالية:
   - **تصحيح أخطاء USB (USB Debugging)**.
   - **تصحيح أخطاء الشبكة (Wireless / Network Debugging)** إن وُجد.
6. افتح إعدادات الشبكة بالرسيفر واحفظ عنوان الـ **IP** الخاص بجهازك (مثال: `192.168.1.50`).

---

## 🚀 طريقة استخدام أداة MoJawway

1. حمّل ملف **`mo_jawway.bat`** من [قسم الإصدارات Releases](../../releases) أو انسخ المستودع.
2. ضع الملف في مجلد مستقل وشغّله بالضغط عليه مرتين (Double Click).
3. ستقوم الأداة تلقائياً بفحص وتنزيل حزمة ADB الرسمية من Google في حال عدم توفرها على كمبيوترك.
4. ستفتح لك واجهة **MoJawway** الرسومية:
   - أدخل عنوان الـ IP الخاص بالرسيفر.
   - اضغط على **[ فحص الاتصال ]** (تأكد من شاشة التلفزيون واضغط "السماح دائماً Always Allow" عند ظهور المطالبة لأول مرة).
   - بعد ظهور حالة الاتصال باللون الأخضر، اضغط على **[ تطبيق التعديل الكامل وتسريع الجهاز ]**.
5. ستقوم الأداة بتطبيق كافة الأوامر وإعادة تشغيل الرسيفر تلقائياً ليفتح مباشرة على واجهتك الجديدة!

---

## 💡 السر الفني: تحييد خدمة Irdeto AppWatch
تطبيق `com.irdeto.appwatch` محمي من قبل النظام بوسم `PERSISTENT` على معرف النظام `UID 1000`.
- إذا قمت بحذفه (`pm uninstall`) أو تعطيله (`pm disable`)، سيعتبر معالج النظام أن هناك انهياراً وسيقوم بعمل **إعادة تشغيل قسرية مستمرة (Watchdog Reboot Loop)**.
- **الحل الهندسي في MoJawway:** يتم تحييد صلاحيات التطبيق في الخلفية تماماً عبر أداة `appops` للنظام:
  ```bash
  adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND ignore
  adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND ignore
  ```
  هذا الإجراء يمنع التطبيق من العمل والرقابة نهائياً دون أن يشعر النظام بفقدانه.

---

## 🔄 استعادة الوضع الأصلي (Rollback)
يمكنك استعادة الجهاز لحالته الرسمية في أي وقت بالضغط على زر **[ استعادة تطبيقات جوي الرسمية ]** داخل الأداة، أو يدوياً عبر أوامر ADB:
```bash
# إعادة تفعيل اللانشر وتطبيقات المشغل
adb shell pm enable com.intigral.jawwytv.launcher
adb shell pm enable net.intigral.jawwytv.launcher
adb shell pm enable com.intigral.jawwytv
adb shell pm enable net.intigral.jawwytv
adb shell pm enable com.intigral.padi

# إعادة تفعيل خدمات النظام
adb shell pm enable com.sdt.android.tr069
adb shell pm enable com.sdt.diagnose
adb shell pm enable com.sdt.logtools
adb shell pm enable com.sdt.intigral.deviceauthentication
adb shell pm enable com.sdt.remotecontrolota
adb shell pm enable com.sdt.rcuotaActivity
adb shell pm enable android.autoinstalls.config.AMLIntigralSTBAndroid.device

# إعادة تفعيل صلاحيات Irdeto
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND allow
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND allow

# إعادة التشغيل
adb reboot
```

---
---

<a name="-english-version"></a>
# 🇬🇧 English Version

## 📌 Overview
**MoJawway** is an automated debloat and optimization suite designed specifically for the **Jawwy TV 2.0 (STC TV Box)** running **Android TV 12**. It transforms the operator-restricted box into a lightning-fast stock Android TV device with zero bloat, no forced background telemetry, and no watchdog bootloop crashes.

### ✨ Key Highlights
- ✅ **Instant Custom Launcher Boot:** Boots directly into your preferred TV launcher (URTV Home, Projectivy Launcher, FLauncher, etc.).
- ✅ **Telemetry & OTA Neutralization:** Disables TR-069 remote monitoring, tracking logs, and forced provider updates.
- ✅ **System Resource Optimization:** Frees CPU & RAM overhead for buttery-smooth 60fps UI navigation.
- ✅ **Safe Irdeto AppWatch Handling:** Neutralizes background surveillance without triggering kernel watchdog crashes.
- ✅ **Animation Speedup:** Tweaks window and transition animator scales to 0.5x.
- ✅ **Bilingual Native GUI:** Zero-install standalone Windows application with real-time ADB connection status.

---

## ⚠️ Critical Warning Before Starting
> **Always install an alternative launcher BEFORE disabling the default Jawwy launcher!**
> If you disable the official launcher without having another launcher installed, your device will boot into a black screen.

---

## 🛠️ Step 0: Unhide Developer Options & Enable USB Debugging
On **Jawwy TV 2.0**, developer options are intentionally concealed within the carrier firmware settings. To expose the hidden settings activity:

### Installing Activity Launcher:
1. **Via Google Play Store:** Search for **Activity Launcher** on your TV or install it via the [Play Store link](https://play.google.com/store/apps/details?id=de.szalkowski.activitylauncher).
2. **Via USB Drive:** Download the APK on your PC, copy it to a flash drive, and install it on your TV using any file manager.
3. **Via LocalSend:** Install LocalSend on both your phone/PC and TV to transfer and install the APK over Wi-Fi.

### Enabling Developer Mode:
1. Launch **Activity Launcher** on the TV.
2. In the search box at the top, type: `Development`
3. Tap on the Settings activity named `Development` or `DevelopmentSettingsDashboardActivity`.
4. In the hidden Developer Options menu, turn on:
   - **USB Debugging**
   - **Wireless / Network Debugging** (if present)
5. Head to your TV's Network Settings and write down its local **IP address** (e.g., `192.168.1.50`).

---

## 🚀 How to Use MoJawway

1. Download **`mo_jawway.bat`** from the [Releases](../../releases) tab or clone this repository.
2. Double-click **`mo_jawway.bat`** to run the tool.
3. The script will automatically verify and download official Google platform-tools (ADB) if not already present.
4. In the **MoJawway** GUI:
   - Enter your TV box's IP address.
   - Click **[ Check Connection ]** (Accept the prompt on your TV screen: select "Always Allow").
   - Once the status turns green, click **[ Full Debloat & Optimization ]**.
5. The tool will execute all steps in seconds and reboot your TV box into a clean, responsive state!

---

## 💡 Technical Deep Dive: Irdeto AppWatch
The package `com.irdeto.appwatch` is flagged as `PERSISTENT` on `UID 1000`.
- Uninstalling (`pm uninstall`) or disabling (`pm disable`) this package causes the Android runtime to trigger a kernel panic / **watchdog reboot loop**.
- **The MoJawway Solution:** We revoke background execution privileges at the permission management layer via `appops`:
  ```bash
  adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND ignore
  adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND ignore
  ```
  This silences all background monitoring activities while keeping the package technically present to prevent system watchdog panics.

---

## 🔄 Rollback & Recovery
To revert any changes and restore factory Jawwy services, click **[ Restore Official Jawwy Apps ]** in the tool or run:
```bash
# Re-enable launcher and player packages
adb shell pm enable com.intigral.jawwytv.launcher
adb shell pm enable net.intigral.jawwytv.launcher
adb shell pm enable com.intigral.jawwytv
adb shell pm enable net.intigral.jawwytv
adb shell pm enable com.intigral.padi

# Re-enable provider background services
adb shell pm enable com.sdt.android.tr069
adb shell pm enable com.sdt.diagnose
adb shell pm enable com.sdt.logtools
adb shell pm enable com.sdt.intigral.deviceauthentication
adb shell pm enable com.sdt.remotecontrolota
adb shell pm enable com.sdt.rcuotaActivity
adb shell pm enable android.autoinstalls.config.AMLIntigralSTBAndroid.device

# Re-enable Irdeto background permissions
adb shell cmd appops set com.irdeto.appwatch RUN_IN_BACKGROUND allow
adb shell cmd appops set com.irdeto.appwatch RUN_ANY_IN_BACKGROUND allow

# Reboot
adb reboot
```

---

## 📄 License
This project is open-source under the [MIT License](LICENSE).

---

## ⚖️ Disclaimer
*This tool is intended for personal hardware optimization. All trademarks, logos, and brand names belong to their respective owners (STC, Intigral, SDT, Irdeto). Use responsibly.*

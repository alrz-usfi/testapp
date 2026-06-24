# IOS Call Dialer MVP

پروژه اندروید MVP برای اپلیکیشن تماس با طراحی مینیمال شبیه iOS.

## ساخت APK بدون Android Studio

1. محتوای همین پروژه را مستقیم در ریشه GitHub Repository آپلود کنید.
2. در GitHub بروید به تب `Actions`.
3. Workflow با نام `Build Android APK` را اجرا کنید یا یک Push انجام دهید.
4. بعد از پایان Build، از بخش `Artifacts` فایل `ios-call-dialer-debug-apk` را دانلود کنید.
5. داخل فایل ZIP خروجی، APK قرار دارد.

## دستور Build در CI

```bash
./gradlew --no-daemon assembleDebug
```

## نکته مهم درباره Gradle Wrapper

این پروژه برای GitHub Actions آماده شده است. Workflow ابتدا Gradle 8.10.2 را در محیط GitHub Actions نصب می‌کند و سپس `./gradlew assembleDebug` را اجرا می‌کند.

## قابلیت‌های فعلی

- صفحه Keypad با دکمه‌های گرد و طراحی خلوت
- شماره‌گیری مستقیم
- انتخاب سیم‌کارت در دستگاه‌های چندسیم‌کارته، در حد APIهای رسمی اندروید
- پیشنهاد مخاطبین هنگام وارد کردن بخشی از شماره
- Bottom Navigation نمایشی شبیه رفرنس UI
- مدیریت Permissionهای `CALL_PHONE`، `READ_CONTACTS` و `READ_PHONE_STATE`
- ذخیره انتخاب آخرین سیم‌کارت به صورت محلی

## مسیر خروجی APK

```text
app/build/outputs/apk/debug/app-debug.apk
```

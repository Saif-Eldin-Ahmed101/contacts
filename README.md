# Route Contacts App (Flutter)

## تشغيل المشروع
1. أنشئ مشروع Flutter جديد أو انسخ مجلد `lib` وملف `pubspec.yaml` داخل مشروعك.
2. نفّذ الأمر:
   ```bash
   flutter pub get
   ```
3. (اختياري) لو معاك ملف Lottie JSON للـ Empty State حطه في:
   `assets/animations/empty_list.json`
   وفعّل سطر `Lottie.asset` جوه `lib/widgets/empty_state_widget.dart`.
4. شغّل التطبيق:
   ```bash
   flutter run
   ```

## المميزات المنفذة
- **Splash Screen**: شاشة بداية بخلفية داكنة ولوجو Route.
- **Empty State**: واجهة توضيحية في حالة عدم وجود جهات اتصال.
- **Add Contact Bottom Sheet**: اختيار صورة من المعرض (`image_picker`) + معاينة فورية للبيانات أثناء الكتابة + Validation للحقول.
- **Contacts Grid**: عرض الكروت في شبكة 2 عمود مع زر Delete لكل كارت.
- **Full List Limit**: إخفاء زر الإضافة `+` تلقائياً عند الوصول إلى 6 جهات اتصال.

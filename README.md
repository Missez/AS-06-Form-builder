# Flutter Form Builder Demo

แอปพลิเคชันตัวอย่างการใช้งาน Flutter Form Builder และ Form Builder Validators

<img width="471" height="710" alt="image" src="https://github.com/user-attachments/assets/2f452644-6c0d-4018-ac02-1a16ba470cd6" />
<img width="467" height="786" alt="image" src="https://github.com/user-attachments/assets/1b932117-c61b-43bf-898f-fd85a2cc7fc1" />
<img width="473" height="533" alt="image" src="https://github.com/user-attachments/assets/8c47a3b3-5499-403b-877f-16f6c35fca5a" />



## คุณสมบัติ

### 1. ฟอร์มที่ครอบคลุม
แอปพลิเคชันนี้แสดงตัวอย่างการใช้งานฟอร์มทั้งหมดของ Flutter Form Builder:

- **FormBuilderTextField** - ช่องกรอกข้อความ (ชื่อ, อีเมล, เบอร์โทร, รหัสผ่าน, ที่อยู่)
- **FormBuilderCheckbox** - ช่องติ๊กถูก (ยอมรับเงื่อนไข)
- **FormBuilderCheckboxGroup** - กลุ่มช่องติ๊กถูก (ความสนใจ, ทักษะ)
- **FormBuilderRadioGroup** - กลุ่มปุ่มเลือก (เพศ, สีที่ชอบ)
- **FormBuilderDropdown** - รายการแบบเลื่อนลง (ระดับการศึกษา)
- **FormBuilderDateTimePicker** - เลือกวันที่ (วันเกิด)
- **FormBuilderDateRangePicker** - เลือกช่วงวันที่ (วันที่เที่ยว)
- **FormBuilderSlider** - แถบเลื่อน (ระดับความพึงพอใจ)
- **FormBuilderRangeSlider** - แถบเลื่อนช่วง (เงินเดือน)
- **FormBuilderSwitch** - สวิตช์เปิด/ปิด (รับข่าวสาร)

### 2. การตรวจสอบความถูกต้อง (Validation)
ใช้ `form_builder_validators` เพื่อตรวจสอบข้อมูล:

- **Required** - ข้อมูลที่จำเป็นต้องกรอก
- **Email** - รูปแบบอีเมลที่ถูกต้อง
- **MinLength** - ความยาวขั้นต่ำ
- **Match** - รูปแบบที่ตรงกับ regex

### 3. การส่งข้อมูล
- เมื่อกดปุ่ม "ส่งข้อมูล" ระบบจะตรวจสอบความถูกต้อง
- หากข้อมูลถูกต้อง จะนำทางไปยังหน้าผลลัพธ์
- แสดงผลทั้ง key และ value ของข้อมูลที่กรอก

## การติดตั้ง

1. ติดตั้ง dependencies:
```bash
flutter pub get
```

2. รันแอปพลิเคชัน:
```bash
flutter run
```

## Dependencies

```yaml
dependencies:
  flutter_form_builder: ^10.1.0
  form_builder_validators: 11.2.0
  intl: ^0.20.2
  flutter_localizations:
    sdk: flutter
```

## การใช้งาน

1. **กรอกข้อมูลในฟอร์ม** - ทดลองกรอกข้อมูลในฟิลด์ต่างๆ
2. **ทดสอบ Validation** - ลองส่งฟอร์มโดยไม่กรอกข้อมูลที่จำเป็น
3. **ส่งข้อมูล** - กดปุ่ม "ส่งข้อมูล" เพื่อดูผลลัพธ์
4. **ดูผลลัพธ์** - หน้าผลลัพธ์จะแสดงข้อมูลทั้งหมดที่กรอก
5. **รีเซ็ตฟอร์ม** - กดปุ่ม "รีเซ็ตฟอร์ม" เพื่อล้างข้อมูล

## โครงสร้างโค้ด

- `main.dart` - ไฟล์หลักของแอปพลิเคชัน
- `FormBuilderHomePage` - หน้าหลักที่แสดงฟอร์ม
- `FormResultPage` - หน้าสำหรับแสดงผลลัพธ์ข้อมูล

## ตัวอย่างการใช้งาน FormBuilder

```dart
FormBuilderTextField(
  name: 'email',
  decoration: const InputDecoration(
    labelText: 'อีเมล *',
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.email),
  ),
  validator: FormBuilderValidators.compose([
    FormBuilderValidators.required(errorText: 'กรุณากรอกอีเมล'),
    FormBuilderValidators.email(errorText: 'กรุณากรอกอีเมลให้ถูกต้อง'),
  ]),
),
```

## ตัวอย่างการใช้งาน Validators

```dart
// ตรวจสอบข้อมูลที่จำเป็น
FormBuilderValidators.required(errorText: 'กรุณากรอกข้อมูล')

// ตรวจสอบรูปแบบอีเมล
FormBuilderValidators.email(errorText: 'กรุณากรอกอีเมลให้ถูกต้อง')

// ตรวจสอบความยาวขั้นต่ำ
FormBuilderValidators.minLength(6, errorText: 'ต้องมีอย่างน้อย 6 ตัวอักษร')

// ตรวจสอบรูปแบบ regex
FormBuilderValidators.match(RegExp(r'^[0-9]{10}$'), errorText: 'กรุณากรอกเบอร์โทร 10 หลัก')
```

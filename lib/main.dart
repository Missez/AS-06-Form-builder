import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:intl/intl.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter FormBuilder Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const FormBuilderHomePage(),
      localizationsDelegates: const [
        FormBuilderLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
        Locale('th', ''),
      ],
    );
  }
}

class FormBuilderHomePage extends StatefulWidget {
  const FormBuilderHomePage({super.key});

  @override
  State<FormBuilderHomePage> createState() => _FormBuilderHomePageState();
}

class _FormBuilderHomePageState extends State<FormBuilderHomePage> {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Form Builder Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FormBuilder(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const Text(
                  'ตัวอย่างฟอร์มทั้งหมดของ Flutter Form Builder',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // FormBuilderTextField with validation
                FormBuilderTextField(
                  name: 'full_name',
                  decoration: const InputDecoration(
                    labelText: 'ชื่อ-นามสกุล *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(errorText: 'กรุณากรอกชื่อ-นามสกุล'),
                    FormBuilderValidators.minLength(2, errorText: 'ชื่อต้องมีอย่างน้อย 2 ตัวอักษร'),
                  ]),
                ),
                const SizedBox(height: 16),

                // FormBuilderTextField for email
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
                const SizedBox(height: 16),

                // FormBuilderTextField for phone
                FormBuilderTextField(
                  name: 'phone',
                  decoration: const InputDecoration(
                    labelText: 'เบอร์โทรศัพท์',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.phone),
                  ),
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.match(
                      RegExp(r'^[0-9]{10}$'),
                      errorText: 'กรุณากรอกเบอร์โทรศัพท์ 10 หลัก',
                    ),
                  ]),
                ),
                const SizedBox(height: 16),

                // FormBuilderTextField for password
                FormBuilderTextField(
                  name: 'password',
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'รหัสผ่าน *',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.required(errorText: 'กรุณากรอกรหัสผ่าน'),
                    FormBuilderValidators.minLength(6, errorText: 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร'),
                  ]),
                ),
                const SizedBox(height: 16),

                // FormBuilderTextField for multiline
                FormBuilderTextField(
                  name: 'address',
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'ที่อยู่',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.home),
                  ),
                ),
                const SizedBox(height: 16),

                // FormBuilderCheckbox
                FormBuilderCheckbox(
                  name: 'agree_terms',
                  title: const Text('ฉันยอมรับเงื่อนไขการใช้งาน *'),
                  validator: FormBuilderValidators.required(
                    errorText: 'กรุณายอมรับเงื่อนไขการใช้งาน',
                  ),
                ),
                const SizedBox(height: 16),

                // FormBuilderCheckboxGroup
                FormBuilderCheckboxGroup<String>(
                  name: 'interests',
                  decoration: const InputDecoration(
                    labelText: 'ความสนใจ',
                    border: OutlineInputBorder(),
                  ),
                  options: const [
                    FormBuilderFieldOption(value: 'technology', child: Text('เทคโนโลยี')),
                    FormBuilderFieldOption(value: 'sports', child: Text('กีฬา')),
                    FormBuilderFieldOption(value: 'music', child: Text('ดนตรี')),
                    FormBuilderFieldOption(value: 'travel', child: Text('ท่องเที่ยว')),
                    FormBuilderFieldOption(value: 'cooking', child: Text('การทำอาหาร')),
                  ],
                ),
                const SizedBox(height: 16),

                // FormBuilderRadioGroup for favorite color
                FormBuilderRadioGroup<String>(
                  name: 'favorite_color',
                  decoration: const InputDecoration(
                    labelText: 'สีที่ชอบ',
                    border: OutlineInputBorder(),
                  ),
                  options: const [
                    FormBuilderFieldOption(value: 'red', child: Text('แดง')),
                    FormBuilderFieldOption(value: 'green', child: Text('เขียว')),
                    FormBuilderFieldOption(value: 'blue', child: Text('น้ำเงิน')),
                    FormBuilderFieldOption(value: 'yellow', child: Text('เหลือง')),
                  ],
                ),
                const SizedBox(height: 16),

                // FormBuilderDateRangePicker
                FormBuilderDateRangePicker(
                  name: 'vacation_dates',
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                  decoration: const InputDecoration(
                    labelText: 'วันที่ต้องการไปเที่ยว',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                ),
                const SizedBox(height: 16),

                // FormBuilderDateTimePicker
                FormBuilderDateTimePicker(
                  name: 'birth_date',
                  inputType: InputType.date,
                  decoration: const InputDecoration(
                    labelText: 'วันเกิด',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.cake),
                  ),
                  format: DateFormat('yyyy-MM-dd'),
                ),
                const SizedBox(height: 16),

                // FormBuilderDropdown
                FormBuilderDropdown<String>(
                  name: 'education_level',
                  decoration: const InputDecoration(
                    labelText: 'ระดับการศึกษา',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.school),
                  ),
                  items: [
                    'ประถมศึกษา',
                    'มัธยมศึกษาตอนต้น',
                    'มัธยมศึกษาตอนปลาย',
                    'ปริญญาตรี',
                    'ปริญญาโท',
                    'ปริญญาเอก',
                  ]
                      .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                      .toList(),
                ),
                const SizedBox(height: 16),

                // FormBuilderCheckboxGroup for skills
                FormBuilderCheckboxGroup<String>(
                  name: 'skills',
                  decoration: const InputDecoration(
                    labelText: 'ทักษะ',
                    border: OutlineInputBorder(),
                  ),
                  options: const [
                    FormBuilderFieldOption(value: 'flutter', child: Text('Flutter')),
                    FormBuilderFieldOption(value: 'dart', child: Text('Dart')),
                    FormBuilderFieldOption(value: 'firebase', child: Text('Firebase')),
                    FormBuilderFieldOption(value: 'api', child: Text('API')),
                  ],
                ),
                const SizedBox(height: 16),

                // FormBuilderRadioGroup
                FormBuilderRadioGroup<String>(
                  name: 'gender',
                  decoration: const InputDecoration(
                    labelText: 'เพศ',
                    border: OutlineInputBorder(),
                  ),
                  options: const [
                    FormBuilderFieldOption(value: 'male', child: Text('ชาย')),
                    FormBuilderFieldOption(value: 'female', child: Text('หญิง')),
                    FormBuilderFieldOption(value: 'other', child: Text('อื่นๆ')),
                  ],
                ),
                const SizedBox(height: 16),

                // FormBuilderRangeSlider
                FormBuilderRangeSlider(
                  name: 'salary_range',
                  min: 15000.0,
                  max: 100000.0,
                  initialValue: const RangeValues(25000, 50000),
                  divisions: 17,
                  decoration: const InputDecoration(
                    labelText: 'ช่วงเงินเดือนที่ต้องการ (บาท)',
                  ),
                ),
                const SizedBox(height: 16),

                // FormBuilderSlider
                FormBuilderSlider(
                  name: 'satisfaction_level',
                  min: 1.0,
                  max: 10.0,
                  initialValue: 5.0,
                  divisions: 9,
                  decoration: const InputDecoration(
                    labelText: 'ระดับความพึงพอใจ (1-10)',
                  ),
                ),
                const SizedBox(height: 16),

                // FormBuilderSwitch
                FormBuilderSwitch(
                  name: 'newsletter_subscription',
                  title: const Text('รับข่าวสารและโปรโมชั่น'),
                ),
                const SizedBox(height: 24),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState?.saveAndValidate() ?? false) {
                        final formData = _formKey.currentState!.value;
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FormResultPage(formData: formData),
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text(
                      'ส่งข้อมูล',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Reset Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () {
                      _formKey.currentState?.reset();
                    },
                    child: const Text(
                      'รีเซ็ตฟอร์ม',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FormResultPage extends StatelessWidget {
  final Map<String, dynamic> formData;

  const FormResultPage({super.key, required this.formData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ผลลัพธ์ข้อมูลฟอร์ม'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ข้อมูลที่คุณกรอก:',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: formData.length,
                itemBuilder: (context, index) {
                  final key = formData.keys.elementAt(index);
                  final value = formData[key];
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Key: $key',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Value: ${_formatValue(value)}',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'กลับไปหน้าฟอร์ม',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatValue(dynamic value) {
    if (value == null) return 'null';
    if (value is List) return value.join(', ');
    if (value is DateTime) return DateFormat('yyyy-MM-dd HH:mm').format(value);
    if (value is RangeValues) return '${value.start.toStringAsFixed(0)} - ${value.end.toStringAsFixed(0)}';
    return value.toString();
  }
}
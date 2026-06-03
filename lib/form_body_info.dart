import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'validators.dart';

class FormBodyInfoPage extends StatefulWidget {
  const FormBodyInfoPage({Key? key}) : super(key: key);

  @override
  State<FormBodyInfoPage> createState() => _FormBodyInfoPageState();
}

class _FormBodyInfoPageState extends State<FormBodyInfoPage> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  final _iamController =TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    _iamController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: const Text('Resister Calculation'),
      ),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const Text('แรงดันไฟฟ้าของแหล่งจ่าย (Vs)', textAlign: TextAlign.left),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _weightController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Default text',
                    hintText: 'Input your text',
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey, width: 32.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blueAccent, width: 1.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  validator: Validators.compose([
                    Validators.required('required number [0-9]'),
                    Validators.min(0, 'required number more than zero!')
                  ]),
                ),
                const SizedBox(height: 20),
                const Text('แรงดันไฟฟ้าที่อุปกรณ์ต้องการ (VL)', textAlign: TextAlign.left),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _heightController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Default text',
                    hintText: 'Input your text',
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey, width: 32.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blueAccent, width: 1.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  validator: Validators.compose([
                    Validators.required('required number [0-9]'),
                    Validators.min(0, 'required number more than zero!')
                  ]),
                ),
                const SizedBox(height: 20),
                const Text('กระแสที่อุปกรณ์ต้องการ (I) - แอมป์', textAlign: TextAlign.left),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _iamController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Default text',
                    hintText: 'Input your text',
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey, width: 32.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blueAccent, width: 1.0),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  validator: Validators.compose([
                    Validators.required('required number [0-9]'),
                    Validators.min(0, 'required number more than zero!')
                  ]),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Colors.green),
                        ),
                        child: const Text('คำนวณ'),
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            double weight = double.parse(_weightController.text);
                            double height = double.parse(_heightController.text);
                            double iami = double.parse(_iamController.text);
                            double r = (weight-height) / iami;
                            double watt = (iami*iami)*r;
                            String result = '';
                            String recommend = '';
                
                            showDialog(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13.0),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'ค่าความต้านทานที่ต้องการ เท่ากับ $recommend',
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        Text(
                                          '${r.toStringAsFixed(2)} โอห์ม กำลัง ${watt.toStringAsFixed(2)} วัตต์',
                                          style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 7),
                                        Text(
                                          result,
                                          style: const TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(height: 8),
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: const Text('ปิดหน้าต่าง'),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
                        ),
                        child: const Text('ปิด'),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

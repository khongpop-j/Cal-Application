import 'package:flutter/material.dart';
import 'package:application_cal/form_body_khongpop.dart';
import 'form_body_info.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learning Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Resistor for LED'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text(title),
      ),
      body: ListView(
        
        padding: const EdgeInsets.all(20),
        children: [

          const Padding(
              padding: EdgeInsets.all(16),
              child: Center(
                  child: Text(
                'Resistor Calculation',
                style: TextStyle(fontSize: 40),
              ))),
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Icon(
              Icons.calculate_sharp,
              size: 200,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
              elevation: 0, // Shadow scale
            ),
            child: const Text('เข้าสู่การคำนวณค่าตัวต้านทาน'),
            onPressed: () {
              // go to FormElementPage
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FormBodyInfoPage(),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              elevation: 0, // Shadow scale
            ),
            child: const Text('ข้อมูลเพิ่มเติม'),
            onPressed: () {
              // go to FormElementPage
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FormBodyKhongpopPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

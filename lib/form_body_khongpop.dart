import 'package:flutter/material.dart';

class FormBodyKhongpopPage extends StatefulWidget {
  const FormBodyKhongpopPage({Key? key}) : super(key: key);

  @override
  State<FormBodyKhongpopPage> createState() => _FormBodyKhongpopPageState();
}

class _FormBodyKhongpopPageState extends State<FormBodyKhongpopPage> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfilePage(),
    );
  }  
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        title: Text('Developer'),
        backgroundColor: Color.fromARGB(255, 107, 1, 100),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.purple, Colors.white],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                CircleAvatar(
                  radius: 95,
                  backgroundImage: AssetImage('images/jaytwo.jpg'), // ใส่ path ของรูปภาพ
                ),
                SizedBox(height: 16),
                buildInfoCard(Icons.numbers_rounded, 'รหัสนิสิต', '6521650751'),
                buildInfoCard(Icons.person, 'ชื่อ', 'ก้องภพ สัตบุษ'),
                buildInfoCard(Icons.phone, 'เบอร์โทรศัพท์', '082-908-1143'),
                buildInfoCard(Icons.email, 'Email', 'khongpop.s@ku.th'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildInfoCard(IconData icon, String title, String info) {
    return SizedBox(
      width: 300, // กำหนดความกว้างให้เท่ากัน
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                icon,
                color: Colors.blueAccent,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      info,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ListViewDemoScreen(),
    );
  }
}

class ListViewDemoScreen extends StatelessWidget {
  const ListViewDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> majors = [
      {
        "title": "Công nghệ phần mềm",
        "subtitle": "Phát triển các ứng dụng giải quyết các vấn đề thực tế",
      },
      {
        "title": "Hệ thống thông tin",
        "subtitle": "Phát triển các kỹ thuật xử lý thông tin trong tổ chức",
      },
      {
        "title": "Mạng máy tính",
        "subtitle": "Xử lý các vấn đề liên quan đến mạng máy tính",
      },
      {
        "title": "An toàn thông tin",
        "subtitle": "Thiết kế và đảm bảo an toàn cho hệ thống máy tính",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: const Icon(Icons.home, color: Colors.black87),
        title: const Text(
          'ListView Demo',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSectionHeader('Chọn loại đề tài'),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  _buildCircleButton(context, 'Đồ án'),
                  _buildCircleButton(context, 'KLKS'),
                  _buildCircleButton(context, 'Luận văn'),
                  _buildCircleButton(context, 'Khác'),
                ],
              ),
            ),
          ),
          _buildSectionHeader('Chọn chuyên ngành thực hiện'),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: majors.length,
              itemBuilder: (context, index) {
                return _buildListItem(
                  context,
                  title: majors[index]['title']!,
                  subtitle: majors[index]['subtitle']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showNotificationDialog(BuildContext context, String selectedItem) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFF3EDF7),
          title: const Text(
            'Thông báo',
            style: TextStyle(fontSize: 22),
          ),
          content: Text(
            'Bạn đã chọn $selectedItem',
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'OK',
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      color: Colors.blue,
      padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildCircleButton(BuildContext context, String text) {
    return GestureDetector(
      onTap: () {
        _showNotificationDialog(context, text);
      },
      child: Container(
        margin: const EdgeInsets.only(right: 16.0),
        width: 80,
        height: 80,
        decoration: const BoxDecoration(
          color: Colors.deepPurple,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(BuildContext context, {required String title, required String subtitle}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      decoration: BoxDecoration(
        color: const Color(0xFFE0DDD5),
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: Colors.black54, width: 1.0),
      ),
      child: ListTile(
        leading: const Icon(Icons.home, color: Colors.black54, size: 30),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.redAccent,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.black87),
        ),
        trailing: const Icon(Icons.arrow_forward, color: Colors.black54),
        onTap: () {
          _showNotificationDialog(context, title);
        },
      ),
    );
  }
}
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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ลิงก์รูป (เปลี่ยนเป็นรูปของคุณเองได้)
  static const String avatarUrl = "https://picsum.photos/seed/avatar/200";
  static const List<String> photos = [
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSUkFfgrHR2cRL9aFA7VcR2N1HVOcXdzX8zlmUIPy6yuy5b3GCsmxk3B14&s=10",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQJ_HNDSl8k9BMe-2xWbl2pOeMESY92CPhG4eFf3GuW8b40vi542SsSAxU&s=10",
    "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtQYDupdS8gvnU3rUuAEagaS0Ae3lxE9apapg3hsABwyVVYzi8h6au8__3&s=10 ",
  ];

  // ช่องตัวเลขสถิติ (โพสต์ / ผู้ติดตาม / กำลังติดตาม)
  Widget statItem(String number, String label) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // ไม่แสดงปุ่มย้อนกลับ
        centerTitle: false,
        title: const Text(
          'my_social_profile',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.menu),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ส่วนรูปโปรไฟล์ + สถิติ
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("222/Pasted 2569-11-23 at 11.08.22 AM.jpg"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        statItem("3", "โพสต์"),
                        statItem("1", "ผู้ติดตาม"),
                        statItem("1", "กำลังติดตาม"),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ชื่อ + คำอธิบาย
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Thanapatr kanyanuch",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "ขอตังหน่อย50\n40ก็ได้",
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // ปุ่ม ติดตาม / ข้อความ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("ติดตาม"),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text("ข้อความ"),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ไอคอนแท็บ
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.grid_on, size: 28),
                Icon(Icons.account_circle, size: 28, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 8),

            // ตารางรูปภาพ 3 คอลัมน์
            GridView.count(
              crossAxisCount: 3,
              crossAxisSpacing: 2,
              mainAxisSpacing: 2,
              shrinkWrap: true, // ให้สูงเท่าเนื้อหา
              physics: const NeverScrollableScrollPhysics(),
              children: photos
                  .map((url) => Image.network(url, fit: BoxFit.cover))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Data list untuk mengisi teks bulan yang berbeda-beda
    final List<String> listBulan = [
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober'
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Chat Item"),
        ),
        body: ListView.builder(
          itemCount: listBulan.length,
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemBuilder: (context, index) {
            // Mengirim data bulan ke widget ChatItem
            return ChatItem(
              bulan: listBulan[index],
              nama: "User ${index + 1}",
              profileImage: 'assets/images/Avatar.png',
            );
          },
        ),
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String bulan;
  final String nama;
  final String profileImage;

  // Konstruktor harus menerima parameter bulan, nama, dan profileImage
  const ChatItem({
    Key? key,
    required this.bulan,
    required this.nama,
    required this.profileImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LoginPage(nama: nama),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.lightBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.red, width: 2),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(profileImage),
            ),
            Padding(padding: const EdgeInsets.all(2)),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: const [
                      Icon(Icons.check, size: 18, color: Colors.black),
                      Text('Okee', style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ],
              ),
            ),
            Text(bulan),
          ],
        ),
      ),
    );
  }
}

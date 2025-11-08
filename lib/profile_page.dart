import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String namaUser;

  const ProfilePage({super.key, required this.namaUser});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text(
          "Profil Saya",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔹 Avatar
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/avatar.jpg'), // dummy
            ),
            const SizedBox(height: 20),

            // 🔹 Nama
            Text(
              namaUser,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.orange,
              ),
            ),

            // 🔹 NIM dan Email
            const SizedBox(height: 8),
            const Text(
              "NIM: 24670104",
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const Text(
              "Email: caarendra102@gmail.com",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            // 🔹 Info Tambahan (Row)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.orange, width: 1.5),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Prodi: Teknik Informatika",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange),
                  ),
                  Text(
                    "Semester: 3",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🔹 Tombol Kembali ke Dashboard
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // kembali ke dashboard
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "KEMBALI KE DASHBOARD",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'about.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Diri',
      // Mengubah tema warna untuk kesan yang lebih elegan
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFF7F9FC), // Latar belakang aplikasi abu-abu sangat muda
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  // Warna Baru yang Lebih Elegan
  static const Color primaryColor = Color(0xFF1E3A8A); // Biru tua/Navy
  static const Color secondaryColor = Color(0xFF3B82F6); // Biru sedang
  static const Color accentColor = Color(0xFF4ADE80); // Hijau aksen (opsional)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Mengganti AppBar dengan desain yang lebih bersih
      appBar: AppBar(
        title: const Text(
          "Profile",
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        backgroundColor: primaryColor, // Menggunakan warna solid yang elegan
        elevation: 0,
        toolbarHeight: 80, // Memberi sedikit tinggi tambahan
      ),
      
      // Body dengan Background yang lebih netral dan bersih
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Bagian Header (menggantikan gradien body sebelumnya)
            Container(
              height: 120, // Tinggi yang lebih proporsional
              decoration: const BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30), // Curve yang lebih lembut
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  )
                ],
              ),
            ),
            
            // Konten utama Profile
            Transform.translate(
              offset: const Offset(0, -70), // Mengangkat konten ke atas header
              child: Column(
                children: [
                  // Profile picture dengan shadow dan border yang ditingkatkan
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 3,
                          offset: const Offset(0, 8),
                        )
                      ],
                      border: Border.all(
                        color: Colors.white,
                        width: 5, // Border putih yang lebih tebal
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 80,
                      backgroundImage: AssetImage("images/delvingt.jpg"), // Pastikan path gambar benar
                    ),
                  ),

                  const SizedBox(height: 24),
                  
                  // Nama
                  const Text(
                    "Delvin Julian",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: primaryColor, // Warna teks yang kontras dan profesional
                      letterSpacing: 0.5,
                    ),
                  ),
                  
                  const SizedBox(height: 4),

                  // Informasi sekolah dalam container kartu yang bersih
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      child: Column(
                        children: [
                          const Text(
                            "SMK Wikrama Bogor",
                            style: TextStyle(
                              fontSize: 17,
                              color: primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Kelas XI PPLG",
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey[600],
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // Kutipan dengan desain minimalis
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: secondaryColor.withOpacity(0.1),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: secondaryColor.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Text(
                      "“Belajar teknologi, membangun masa depan.”",
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        color: primaryColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Tombol dengan warna aksen yang menonjol
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30.0),
                    child: SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: secondaryColor, // Warna biru yang menarik
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          elevation: 8,
                          shadowColor: secondaryColor.withOpacity(0.4),
                        ),
                        onPressed: () {
                          // Menggunakan transisi standar yang lebih umum dan halus
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DetailPage(),
                            ),
                          );
                        },
                        child: const Text(
                          "Lihat Detail",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
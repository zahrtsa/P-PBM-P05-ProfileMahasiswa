import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final nameCtrl = TextEditingController();
  final ttlCtrl = TextEditingController();
  final alamatCtrl = TextEditingController();
  final agamaCtrl = TextEditingController();
  final pendidikanCtrl = TextEditingController();
  final noHpCtrl = TextEditingController();
  final emailCtrl = TextEditingController();

  @override
  void dispose() {
    nameCtrl.dispose();
    ttlCtrl.dispose();
    alamatCtrl.dispose();
    agamaCtrl.dispose();
    pendidikanCtrl.dispose();
    noHpCtrl.dispose();
    emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color primaryBlue = Color(0xFF4A89FF);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),

      appBar: AppBar(
        title: const Text(
          "Edit Profile",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: primaryBlue,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // FIX SCROLL
      body: ScrollConfiguration(
        behavior: const ScrollBehavior().copyWith(overscroll: false),

        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),

          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          padding: const EdgeInsets.fromLTRB(20, 25, 20, 30),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // TITLE
              const Center(
                child: Column(
                  children: [
                    Text(
                      "Isi Data Diri Dibawah Ini",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryBlue,
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      "Pastikan data yang dimasukkan sudah benar",
                      style: TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // INPUT
              _buildTextField(
                nameCtrl,
                "Nama Lengkap",
                Icons.person_rounded,
                primaryBlue,
              ),

              _buildTextField(
                ttlCtrl,
                "Tempat/Tgl Lahir",
                Icons.cake_rounded,
                primaryBlue,
              ),

              _buildTextField(
                alamatCtrl,
                "Alamat Lengkap",
                Icons.home_rounded,
                primaryBlue,
              ),

              _buildTextField(
                agamaCtrl,
                "Agama",
                Symbols.book_ribbon,
                primaryBlue,
              ),

              _buildTextField(
                pendidikanCtrl,
                "Pendidikan Terakhir",
                Icons.school_rounded,
                primaryBlue,
              ),

              _buildTextField(
                noHpCtrl,
                "No. HP / WA",
                Icons.phone_android_rounded,
                primaryBlue,
              ),

              _buildTextField(
                emailCtrl,
                "Email Aktif",
                Icons.email_rounded,
                primaryBlue,
              ),

              const SizedBox(height: 15),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, {
                      'nama': nameCtrl.text,
                      'ttl': ttlCtrl.text,
                      'alamat': alamatCtrl.text,
                      'agama': agamaCtrl.text,
                      'pendidikan': pendidikanCtrl.text,
                      'nohp': noHpCtrl.text,
                      'email': emailCtrl.text,
                    });
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,

                    elevation: 2,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),

                  child: const Text(
                    "Simpan Perubahan",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController ctrl,
    String label,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: TextField(
        controller: ctrl,

        decoration: InputDecoration(
          labelText: label,

          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),

          prefixIcon: Icon(icon, color: color),

          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            vertical: 18,
            horizontal: 20,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: color, width: 1.5),
          ),
        ),
      ),
    );
  }
}

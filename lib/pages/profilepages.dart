import 'dart:io';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'editprofile.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // DATA DEFAULT
  String nama = "Zahra Tsabitah";
  String ttl = "Jakarta, 20 Agustus 2005";
  String gender = "Perempuan";
  String alamat = "Jl. Merdeka No. 123, Jakarta Selatan";
  String agama = "Islam";
  String pendidikan = "S1 Teknik Informatika";
  String nohp = "0812-3456-7890";
  String email = "zahrtsa4523145@univpancasila.ac.id";

  File? fotoFile;

  static const Color primaryBlue = Color(0xFF4A89FF);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(platform: TargetPlatform.android),

      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAFF),

        appBar: AppBar(
          title: const Text(
            "PROFIL MAHASISWA",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: primaryBlue,
          elevation: 0,
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.white),
        ),

        body: ScrollConfiguration(
          behavior: const ScrollBehavior().copyWith(overscroll: false),

          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.only(top: 20, bottom: 15),
                  decoration: const BoxDecoration(color: primaryBlue),

                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.white,
                          backgroundImage: fotoFile != null
                              ? FileImage(fotoFile!) as ImageProvider
                              : const AssetImage('assets/images/profile.jpg'),
                        ),
                      ),

                      const SizedBox(height: 15),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          nama,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        pendidikan,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),

                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                //
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Detail Informasi",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.blue.shade100),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildInfoTile(
                          Icons.cake_outlined,
                          "Tempat/Tgl Lahir",
                          ttl,
                        ),
                        _buildDivider(),
                        _buildInfoTile(
                          Icons.wc_rounded,
                          "Jenis Kelamin",
                          gender,
                        ),
                        _buildDivider(),
                        _buildInfoTile(Icons.home_outlined, "Alamat", alamat),
                        _buildDivider(),
                        _buildInfoTile(Symbols.book_ribbon, "Agama", agama),
                        _buildDivider(),
                        _buildInfoTile(
                          Icons.phone_android_outlined,
                          "No. HP/WA",
                          nohp,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                //button edit profile
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final res = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProfilePage(
                              nama: nama,
                              ttl: ttl,
                              gender: gender,
                              alamat: alamat,
                              agama: agama,
                              pendidikan: pendidikan,
                              nohp: nohp,
                              email: email,
                            ),
                          ),
                        );

                        if (res != null && mounted) {
                          setState(() {
                            nama = res['nama'] ?? nama;
                            ttl = res['ttl'] ?? ttl;
                            gender = res['gender'] ?? gender;
                            alamat = res['alamat'] ?? alamat;
                            agama = res['agama'] ?? agama;
                            pendidikan = res['pendidikan'] ?? pendidikan;
                            nohp = res['nohp'] ?? nohp;
                            email = res['email'] ?? email;

                            // update foto jika ada path baru
                            if (res['foto'] != null) {
                              fotoFile = File(res['foto'] as String);
                            }
                          });
                        }
                      },

                      icon: const Icon(Icons.edit_note_rounded),
                      label: const Text("Edit Data Profile"),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData iconData, String judul, String isi) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 0),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: Icon(iconData, color: primaryBlue, size: 20),
      ),
      title: Text(
        judul,
        style: const TextStyle(fontSize: 11, color: Colors.grey),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Text(
          isi,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.blue.shade50,
      indent: 70,
      endIndent: 20,
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilePage extends StatefulWidget {
  final String nama;
  final String ttl;
  final String gender;
  final String alamat;
  final String agama;
  final String pendidikan;
  final String nohp;
  final String email;

  const EditProfilePage({
    super.key,
    required this.nama,
    required this.ttl,
    required this.gender,
    required this.alamat,
    required this.agama,
    required this.pendidikan,
    required this.nohp,
    required this.email,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController nameCtrl;
  late TextEditingController ttlCtrl;
  late TextEditingController alamatCtrl;
  late TextEditingController agamaCtrl;
  late TextEditingController pendidikanCtrl;
  late TextEditingController noHpCtrl;
  late TextEditingController emailCtrl;

  // gender dropdown
  String? selectedGender;

  // image picker
  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  static const Color primaryBlue = Color(0xFF4A89FF);

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.nama);
    ttlCtrl = TextEditingController(text: widget.ttl);
    alamatCtrl = TextEditingController(text: widget.alamat);
    agamaCtrl = TextEditingController(text: widget.agama);
    pendidikanCtrl = TextEditingController(text: widget.pendidikan);
    noHpCtrl = TextEditingController(text: widget.nohp);
    emailCtrl = TextEditingController(text: widget.email);
    selectedGender = widget.gender;
  }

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

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // handle bar
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  "Pilih Foto",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: primaryBlue,
                  ),
                ),
              ),

              const Divider(height: 1),

              // KAMERA
              ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: primaryBlue,
                    size: 20,
                  ),
                ),
                title: const Text(
                  "Kamera",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  "Ambil foto langsung",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),

              // GALERI
              ListTile(
                leading: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF7C4DFF).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.photo_library_rounded,
                    color: Color(0xFF7C4DFF),
                    size: 20,
                  ),
                ),
                title: const Text(
                  "Galeri",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  "Pilih dari galeri foto",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),

              // HAPUS FOTO (hanya muncul jika sudah ada foto)
              if (_pickedImage != null) ...[
                const Divider(height: 1),
                ListTile(
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.delete_rounded,
                      color: Colors.red.shade400,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    "Hapus Foto",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.red.shade400,
                    ),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    setState(() => _pickedImage = null);
                  },
                ),
              ],

              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // ambil gambar dari kamera atau galeri
  Future<void> _pickImage(ImageSource source) async {
    final XFile? file = await _picker.pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: 1080,
    );
    if (file != null) {
      setState(() => _pickedImage = File(file.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(platform: TargetPlatform.android),
      child: Scaffold(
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

        body: ScrollConfiguration(
          behavior: const ScrollBehavior().copyWith(overscroll: false),
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 25, 20, 30),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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

                const SizedBox(height: 28),

                //upload foto
                _buildUploadFoto(),

                const SizedBox(height: 20),

                // input
                _buildTextField(nameCtrl, "Nama Lengkap", Icons.person_rounded),
                _buildTextField(
                  ttlCtrl,
                  "Tempat/Tgl Lahir",
                  Icons.cake_rounded,
                ),

                // gender dropdown
                _buildGenderDropdown(),

                _buildTextField(
                  alamatCtrl,
                  "Alamat Lengkap",
                  Icons.home_rounded,
                ),
                _buildTextField(agamaCtrl, "Agama", Symbols.book_ribbon),
                _buildTextField(
                  pendidikanCtrl,
                  "Pendidikan Terakhir",
                  Icons.school_rounded,
                ),
                _buildTextField(
                  noHpCtrl,
                  "No. HP / WA",
                  Icons.phone_android_rounded,
                ),
                _buildTextField(emailCtrl, "Email Aktif", Icons.email_rounded),

                const SizedBox(height: 15),

                //Save button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context, {
                        'nama': nameCtrl.text,
                        'ttl': ttlCtrl.text,
                        'gender': selectedGender,
                        'alamat': alamatCtrl.text,
                        'agama': agamaCtrl.text,
                        'pendidikan': pendidikanCtrl.text,
                        'nohp': noHpCtrl.text,
                        'email': emailCtrl.text,
                        'foto': _pickedImage?.path,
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
      ),
    );
  }

  Widget _buildUploadFoto() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // label atas
        const Row(
          children: [
            Icon(Icons.photo_camera_rounded, size: 16, color: primaryBlue),
            SizedBox(width: 6),
            Text(
              "Upload Foto",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: primaryBlue,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        // area upload foto
        GestureDetector(
          onTap: _showImageSourceSheet,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _pickedImage != null
                    ? primaryBlue
                    : primaryBlue.withValues(alpha: 0.4),
                width: _pickedImage != null ? 1.5 : 1,
              ),
            ),

            child: _pickedImage != null
                // sudah ada foto — tampilkan preview + tombol ganti
                ? Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.file(
                          _pickedImage!,
                          width: double.infinity,
                          height: 180,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(15),
                            ),
                            color: Colors.black.withValues(alpha: 0.45),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.edit_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "Ketuk untuk ganti foto",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                // belum ada foto — tampilkan placeholder
                : Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Column(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: primaryBlue.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.image_rounded,
                            size: 32,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Ketuk untuk pilih foto",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D3A5A),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Format: JPEG, JPG, PNG (Maks. 5MB)",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ),

        const SizedBox(height: 8),

        // info bawah
        Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              size: 13,
              color: Colors.grey.shade400,
            ),
            const SizedBox(width: 5),
            Text(
              "Silahkan upload foto barang yang anda miliki",
              style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
            ),
          ],
        ),
      ],
    );
  }

  // text field
  Widget _buildTextField(
    TextEditingController ctrl,
    String label,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: Icon(icon, color: primaryBlue),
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
            borderSide: const BorderSide(color: primaryBlue, width: 1.5),
          ),
        ),
      ),
    );
  }

  // gender dropdown
  Widget _buildGenderDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: DropdownButtonFormField2<String>(
        value: selectedGender,
        isExpanded: true,

        dropdownStyleData: DropdownStyleData(
          maxHeight: 110,
          offset: const Offset(0, -8),
          useRootNavigator: false,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),

        menuItemStyleData: const MenuItemStyleData(
          height: 48,
          padding: EdgeInsets.symmetric(horizontal: 16),
        ),

        buttonStyleData: const ButtonStyleData(
          padding: EdgeInsets.only(right: 8),
          height: 58,
        ),

        iconStyleData: const IconStyleData(
          icon: Icon(Icons.keyboard_arrow_down_rounded),
          iconSize: 24,
          iconEnabledColor: primaryBlue,
        ),

        decoration: InputDecoration(
          labelText: "Jenis Kelamin",
          labelStyle: const TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: const Icon(Icons.wc_rounded, color: primaryBlue),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 0,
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
            borderSide: const BorderSide(color: primaryBlue, width: 1.5),
          ),
        ),

        style: const TextStyle(
          color: Colors.black87,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),

        items: const [
          DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
          DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
        ],

        onChanged: (value) => setState(() => selectedGender = value),
      ),
    );
  }
}

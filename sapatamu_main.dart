import 'package:flutter/material.dart';
import 'package:projek_1/displayDataCRUD/sapatamu_model.dart';

void main() {
  runApp(const SapaTamuApp());
}

// Palet Warna Biru Pastel Elegan & Formal
class SapaTamuColors {
  static const Color bgSoftBlue = Color(0xFFF2F7FC); // Latar belakang biru pastel sangat lembut
  static const Color cardPastelBlue = Color(0xFFE6F0FA); // Biru pastel halus untuk AppBar & avatar
  static const Color headerNavy = Color(0xFF1E3A5F); // Biru navy formal untuk judul & tombol utama
  static const Color accentSlateBlue = Color(0xFF3B6998); // Biru aksen elegan
  static const Color borderPastel = Color(0xFFC7DDF0); // Garis batas tipis senada
  static const Color textMuted = Color(0xFF52677D); // Teks sekunder/label
}

// Halaman Utama
class SapaTamuApp extends StatelessWidget {
  const SapaTamuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SapaTamu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: SapaTamuColors.bgSoftBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SapaTamuColors.accentSlateBlue,
          primary: SapaTamuColors.headerNavy,
          surface: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const DataTamu(),
    );
  }
}

// Halaman Data Tamu
class DataTamu extends StatefulWidget {
  const DataTamu({super.key});

  @override
  State<DataTamu> createState() => _DataTamuState();
}

class _DataTamuState extends State<DataTamu> {
  final _formKey = GlobalKey<FormState>();

  // Menyimpan Data Tamu Sementara (Tanpa Database)
  final List<Tamu> daftarTamu = [];

  // Controller
  final TextEditingController ctrlNamaTamu = TextEditingController();
  final TextEditingController ctrlAsalInstansi = TextEditingController();
  final TextEditingController ctrlKeperluan = TextEditingController();
  final TextEditingController ctrlJamDatang = TextEditingController();

  @override
  void dispose() {
    ctrlNamaTamu.dispose();
    ctrlAsalInstansi.dispose();
    ctrlKeperluan.dispose();
    ctrlJamDatang.dispose();
    super.dispose();
  }

  // Fungsi membersihkan form
  void resetForm() {
    ctrlNamaTamu.clear();
    ctrlAsalInstansi.clear();
    ctrlKeperluan.clear();
    ctrlJamDatang.clear();
  }

  // Create dan Update
  void tampilForm(int? index) {
    resetForm();

    // Jika index ada, berarti UPDATE
    if (index != null) {
      final tamu = daftarTamu[index];
      ctrlNamaTamu.text = tamu.namaTamu;
      ctrlAsalInstansi.text = tamu.asalInstansi;
      ctrlKeperluan.text = tamu.keperluan;
      ctrlJamDatang.text = tamu.jamDatang;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: SapaTamuColors.cardPastelBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: SapaTamuColors.borderPastel),
          ),
          title: Text(
            index == null ? 'Tambah Data Tamu' : 'Edit Data Tamu',
            style: const TextStyle(
              color: SapaTamuColors.headerNavy,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: ctrlNamaTamu,
                    decoration: _inputDecoration(
                      label: 'Nama Tamu',
                      icon: Icons.person_outline,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tamu tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlAsalInstansi,
                    decoration: _inputDecoration(
                      label: 'Asal Kelas / Instansi',
                      icon: Icons.apartment_outlined,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Asal kelas/instansi tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlKeperluan,
                    maxLines: 2,
                    decoration: _inputDecoration(
                      label: 'Keperluan',
                      icon: Icons.assignment_outlined,
                      alignHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Keperluan tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: ctrlJamDatang,
                    decoration: _inputDecoration(
                      label: 'Jam Datang',
                      hint: 'Contoh: 08:30',
                      icon: Icons.schedule,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jam datang tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              style: TextButton.styleFrom(
                foregroundColor: SapaTamuColors.textMuted,
              ),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                // Validasi form
                if (!_formKey.currentState!.validate()) {
                  return;
                }
                setState(() {
                  final tamuBaru = Tamu(
                    namaTamu: ctrlNamaTamu.text.trim(),
                    asalInstansi: ctrlAsalInstansi.text.trim(),
                    keperluan: ctrlKeperluan.text.trim(),
                    jamDatang: ctrlJamDatang.text.trim(),
                  );
                  if (index == null) {
                    // Tambah Data (CREATE)
                    daftarTamu.add(tamuBaru);
                  } else {
                    // Ubah Data (UPDATE)
                    daftarTamu[index] = tamuBaru;
                  }
                });
                Navigator.pop(dialogContext);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: SapaTamuColors.headerNavy,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? hint,
    bool alignHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      alignLabelWithHint: alignHint,
      filled: true,
      fillColor: SapaTamuColors.bgSoftBlue,
      labelStyle: const TextStyle(color: SapaTamuColors.textMuted),
      prefixIcon: Icon(icon, color: SapaTamuColors.accentSlateBlue),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: SapaTamuColors.borderPastel),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: SapaTamuColors.accentSlateBlue,
          width: 1.5,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
    );
  }

  // Delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: SapaTamuColors.borderPastel),
          ),
          title: const Text(
            'Hapus Data',
            style: TextStyle(
              color: SapaTamuColors.headerNavy,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: const Text(
            'Apakah Anda yakin ingin menghapus data tamu ini?',
            style: TextStyle(color: SapaTamuColors.textMuted),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              style: TextButton.styleFrom(
                foregroundColor: SapaTamuColors.textMuted,
              ),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB33A3A),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                setState(() {
                  daftarTamu.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: SapaTamuColors.cardPastelBlue,
        foregroundColor: SapaTamuColors.headerNavy,
        elevation: 0,
        shape: const Border(
          bottom: BorderSide(color: SapaTamuColors.borderPastel),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: SapaTamuColors.borderPastel),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                size: 20,
                color: SapaTamuColors.accentSlateBlue,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'SapaTamu',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
      ),
      body: daftarTamu.isEmpty
          ? const Center(
              child: Text(
                'Belum ada data tamu',
                style: TextStyle(
                  color: SapaTamuColors.textMuted,
                  fontSize: 14,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(14),
              itemCount: daftarTamu.length,
              itemBuilder: (context, index) {
                final tamu = daftarTamu[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: SapaTamuColors.borderPastel),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: SapaTamuColors.cardPastelBlue,
                              foregroundColor: SapaTamuColors.headerNavy,
                              child: const Icon(Icons.person_outline),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                tamu.namaTamu,
                                style: const TextStyle(
                                  color: SapaTamuColors.headerNavy,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: const Icon(
                                Icons.edit_outlined,
                                color: SapaTamuColors.accentSlateBlue,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Color(0xFFB33A3A),
                              ),
                            ),
                          ],
                        ),
                        const Divider(
                          height: 18,
                          color: SapaTamuColors.borderPastel,
                        ),
                        _itemDetail('Asal', tamu.asalInstansi),
                        _itemDetail('Keperluan', tamu.keperluan),
                        _itemDetail('Jam Datang', tamu.jamDatang),
                      ],
                    ),
                  ),
                );
              },
            ),
      // Tombol Tambah Data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        backgroundColor: SapaTamuColors.headerNavy,
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        label: const Text(
          'Tambah Tamu',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        icon: const Icon(Icons.add),
      ),
    );
  }

  // Widget Menampilkan Detail Data Tamu
  Widget _itemDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 95,
            child: Text(
              '$label:',
              style: const TextStyle(
                color: SapaTamuColors.textMuted,
                fontWeight: FontWeight.w500,
                fontSize: 13.5,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: SapaTamuColors.headerNavy,
                fontSize: 13.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:projek_1/displayDataCRUD/siswa_model.dart';

void main() {
  runApp(const DataCRUD());
}
//Halaman Utama
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Siswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: DataSiswa(),
    );
  }
}

//Halaman Data Siswa
class DataSiswa extends StatefulWidget {
  const DataSiswa({super.key});

  @override
  State<DataSiswa> createState() => _DataSiswaState();
}

class _DataSiswaState extends State<DataSiswa> {
  final _formkey = GlobalKey<FormState>();

  //Menyimpan Data siswa Sementara
  final List<Siswa> daftarSiswa = [];

  // controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlKelas = TextEditingController();
  final TextEditingController ctrlJurusan = TextEditingController();
  final TextEditingController ctrlSekolah = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();

  @override
  void dispose() {
    //dispose controller
    ctrlNama.dispose();
    ctrlKelas.dispose();
    ctrlJurusan.dispose();
    ctrlSekolah.dispose();
    ctrlAlamat.dispose();
    super.dispose();
  }

  //fungsi membersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlKelas.clear();
    ctrlJurusan.clear();
    ctrlSekolah.clear();
    ctrlAlamat.clear();
  }

  //Create dan Update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada, berarti UPDATE
    if (index != null) {
      final siswa = daftarSiswa[index];
      ctrlNama.text = siswa.nama;
      ctrlKelas.text = siswa.kelas;
      ctrlJurusan.text = siswa.jurusan;
      ctrlSekolah.text = siswa.sekolah;
      ctrlAlamat.text = siswa.alamat;
    }
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(index == null ? 'Tambah Data Siswa' : 'Edit Data Siswa'),
          content: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: ctrlNama,
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlKelas,
                    decoration: InputDecoration(
                      labelText: 'kelas',
                      prefixIcon: Icon(Icons.class_),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kelas tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlJurusan,
                    decoration: InputDecoration(
                      labelText: 'jurusan',
                      prefixIcon: Icon(Icons.code),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jurusan tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlSekolah,
                    decoration: InputDecoration(
                      labelText: 'sekolah',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Sekolah tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlAlamat,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'alamat',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Alamat tidak boleh kosong';
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                //Validasi form
                if (!_formkey.currentState!.validate()) {
                  return;
                }
                setState(() {
                  final siswaBaru = Siswa(
                    nama: ctrlNama.text.trim(),
                    kelas: ctrlKelas.text.trim(),
                    jurusan: ctrlJurusan.text.trim(),
                    sekolah: ctrlSekolah.text.trim(),
                    alamat: ctrlAlamat.text.trim(),
                  );
                  if (index == null) {
                    //Tambah Data (CREATE)
                    daftarSiswa.add(siswaBaru);
                  } else {
                    //Ubah Data (UPDATE)
                    daftarSiswa[index] = siswaBaru;
                  }
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  //Delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda yakin ingin menghapus data ini?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarSiswa.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Siswa')),
      body: daftarSiswa.isEmpty
          ? Center(child: Text('Tidak ada data siswa'))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: daftarSiswa.length,
              itemBuilder: (context, index) {
                final siswa = daftarSiswa[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(child: Icon(Icons.person)),
                            SizedBox(width: 12),
                            Expanded(child: Text(siswa.nama)),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: Icon(Icons.edit, color: Colors.orange),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        Divider(),
                        _itemDetail('Kelas', siswa.kelas),
                        _itemDetail('Sekolah', siswa.sekolah),
                        _itemDetail('Alamat', siswa.alamat),
                      ],
                    ),
                  ),
                );
              },
            ),
      //Tombol Tambah Data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }

  //Widget Menampilkan Data Siswa
  Widget _itemDetail(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 75, child: Text('$label:')),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

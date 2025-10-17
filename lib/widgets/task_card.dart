import 'package:flutter/material.dart';                                // Import library Flutter utama

class TaskCard extends StatefulWidget {                                // Widget kartu tugas bertipe Stateful
  final String title;                                                  // Judul tugas
  final String category;                                               // Kategori tugas (Individu / Kelompok)
  final bool done;                                                     // Status tugas (sudah atau belum selesai)
  final ValueChanged<bool> onToggle;                                   // Callback saat checkbox diubah

  const TaskCard({
    super.key,
    required this.title,                                               // Parameter wajib untuk judul
    required this.category,                                            // Parameter wajib untuk kategori
    required this.done,                                                // Parameter wajib untuk status selesai
    required this.onToggle,                                            // Parameter wajib untuk callback perubahan
  });

  @override
  State<TaskCard> createState() => _TaskCardState();                    // Menghubungkan widget dengan state-nya
}

class _TaskCardState extends State<TaskCard> {                          // State untuk widget TaskCard
  late bool _done;                                                      // Variabel internal untuk menyimpan status checkbox

  @override
  void initState() {                                                    // Fungsi pertama kali dijalankan saat widget dibuat
    super.initState();
    _done = widget.done;                                                // Ambil nilai awal dari properti widget
  }

  @override
  Widget build(BuildContext context) {                                  // Fungsi membangun tampilan (UI)
    return Card(                                                        // Gunakan widget Card untuk tampilan tugas
      elevation: 4,                                                     // Memberikan efek bayangan
      margin: const EdgeInsets.symmetric(vertical: 8),                  // Jarak antar kartu di atas dan bawah
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)), // Membuat sudut kartu melengkung
      child: ListTile(                                                  // Widget bawaan untuk menampilkan daftar sederhana
        leading: CircleAvatar(                                          // Avatar lingkaran di sebelah kiri
          radius: 25,                                                   // Ukuran lingkaran
          backgroundColor: widget.category == "Individu"                // Warna berdasarkan kategori
              ? Colors.blue.shade400
              : Colors.purple.shade400,
          child: Icon(                                                  // Ikon di dalam lingkaran
            widget.category == "Individu" ? Icons.person : Icons.group, // Pilih ikon berdasarkan kategori
            color: Colors.white,                                        // Warna ikon putih
          ),
        ),
        title: Text(                                                    // Menampilkan judul tugas
          widget.title,                                                 // Judul dari parameter
          style: TextStyle(
            fontWeight: FontWeight.bold,                                // Huruf tebal
            decoration: _done ? TextDecoration.lineThrough : null,      // Coret teks jika tugas selesai
          ),
        ),
        subtitle: Text("Kategori: ${widget.category}"),                 // Menampilkan teks kategori di bawah judul
        trailing: Checkbox(                                             // Checkbox di sisi kanan kartu
          value: _done,                                                 // Nilai checkbox (true/false)
          activeColor: Colors.teal,                                     // Warna saat aktif
          onChanged: (v) {                                              // Saat checkbox diklik
            setState(() {                                               // Ubah tampilan kartu
              _done = v ?? false;                                       // Perbarui status tugas
            });
            widget.onToggle(_done);                                     // Panggil callback ke parent (Dashboard)
          },
        ),
      ),
    );
  }
}

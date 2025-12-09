import 'package:cloud_firestore/cloud_firestore.dart';

class DummyBeritaService {
  static Future<void> tambah10Berita() async {
    CollectionReference berita =
        FirebaseFirestore.instance.collection("berita");

    List<Map<String, dynamic>> data = [
      {
        "judul": "Pemerintah Umumkan Kebijakan Baru",
        "konten":
            "Pemerintah merilis kebijakan baru terkait peningkatan ekonomi nasional.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?w=800"
      },
      {
        "judul": "Teknologi AI Semakin Berkembang Pesat",
        "konten":
            "Penggunaan AI meningkat di berbagai sektor mulai dari kesehatan hingga pendidikan.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=800"
      },
      {
        "judul": "Cuaca Ekstrem Melanda Indonesia",
        "konten":
            "BMKG memperingatkan potensi hujan lebat di beberapa wilayah Indonesia.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1501556424050-d4816356b73e?w=800"
      },
      {
        "judul": "Indonesia Menang dalam Kompetisi Esports",
        "konten":
            "Tim Indonesia berhasil menjuarai turnamen internasional Esports.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1598550874175-4d4e4c5ad6b5?w=800"
      },
      {
        "judul": "Harga BBM Resmi Turun",
        "konten":
            "Pemerintah menurunkan harga BBM untuk mendukung pemulihan ekonomi nasional.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1581091870633-0d50dfc724d3?w=800"
      },
      {
        "judul": "Penemuan Obat Baru di Bidang Medis",
        "konten":
            "Peneliti menemukan obat baru yang diharapkan efektif untuk penyakit langka.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1580281657521-0286a56c53c1?w=800"
      },
      {
        "judul": "Sekolah Mulai Terapkan Kurikulum Digital",
        "konten":
            "Sekolah-sekolah mulai beralih ke kurikulum berbasis digital untuk mendukung pembelajaran modern.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1580894908361-967195033215?w=800"
      },
      {
        "judul": "Timnas Jalani Latihan Intensif",
        "konten":
            "Tim nasional mempersiapkan diri untuk pertandingan persahabatan mendatang.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1521412644187-c49fa049e84d?w=800"
      },
      {
        "judul": "Ekonomi Digital Terus Meningkat",
        "konten":
            "Pertumbuhan ekonomi digital di Indonesia terus menunjukkan tren positif.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1556742044-3c52d6e88c62?w=800"
      },
      {
        "judul": "Bandara Baru di Indonesia Resmi Dibuka",
        "konten":
            "Bandara baru mulai beroperasi dan diharapkan meningkatkan konektivitas antar daerah.",
        "penulis": "Admin",
        "tanggal": DateTime.now(),
        "imageUrl":
            "https://images.unsplash.com/photo-1506368083636-6defb67639a7?w=800"
      },
    ];

    for (var x in data) {
      await berita.add(x);
    }
  }
}

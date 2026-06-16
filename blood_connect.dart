import 'dart:collection';
import 'pengguna.dart';


class BloodConnect {
  // struktur data 3: List sebagai database utama user terdaftar
  List<Pengguna> databaseUser = [];
  
  // struktur data 4: Queue (Antrean FIFO) bawaan Dart untuk antrean permintaan
  Queue<Pengguna> antreanPermintaan = Queue<Pengguna>();

  void daftarUser(Pengguna p) {
    databaseUser.add(p);
  }

  // struktur data 5: Searching (Linear Search mencari user berdasarkan ID)
  Pengguna? cariUserBerdasarkanId(String id) {
    for (var p in databaseUser) {
      if (p.idUser.toLowerCase() == id.toLowerCase()) {
        return p;
      }
    }
    return null;
  }

  // struktur data 6: Sorting (Bubble Sort mengurutkan nama pengguna sesuai abjad A-Z)
  void urutkanUserBerdasarkanNama() {
    int n = databaseUser.length;
    for (int i = 0; i < n - 1; i++) {
      for (int j = 0; j < n - i - 1; j++) {
        if (databaseUser[j].nama.toLowerCase().compareTo(databaseUser[j + 1].nama.toLowerCase()) > 0) {
          // Tukar posisi data
          var temp = databaseUser[j];
          databaseUser[j] = databaseUser[j + 1];
          databaseUser[j + 1] = temp;
        }
      }
    }
  }

  // Fitur Queue: Penerima masuk antrean sistem
  void ajukanPermintaanDarah(String id) {
    var p = cariUserBerdasarkanId(id);
    if (p != null) {
      antreanPermintaan.addLast(p); // Enqueue ke belakang antrean
      print("SUKSES: Permintaan darah untuk ${p.nama} ($id) masuk antrean sistem.");
    } else {
      print("ERROR: ID Pengguna $id tidak ditemukan.");
    }
  }

  // Fitur Queue: Memproses antrean permintaan darah (FIFO)
  void penuhiPermintaanDarah() {
    if (antreanPermintaan.isEmpty) {
      print("INFO: Tidak ada antrean permintaan darah saat ini.");
      return;
    }
    var penerimaDiProses = antreanPermintaan.removeFirst(); // Dequeue dari depan antrean (FIFO)
    print("PROSES: Permintaan darah Golongan [${penerimaDiProses.golonganDarah}] untuk ${penerimaDiProses.nama} BERHASIL terpenuhi.");
    print(">> Sistem mencatat riwayat donor baru untuk pendonor terkait.");
  }

  void tampilkanSemuaUser() {
    if (databaseUser.isEmpty) {
      print("Belum ada pengguna terdaftar.");
      return;
    }
    for (var p in databaseUser) {
      p.tampilkanProfil();
    }
  }
}


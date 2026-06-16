import 'pengguna.dart';
import 'blood_connect.dart';
import 'kategori_pengguna.dart';

// main Function utama (Tombol Run Aplikasi)
void main() {
  var sistem = BloodConnect();

  print("=== SISTEM DIGITAL BLOODCONNECT DART READY ===");
  print("1. Proses Pendaftaran Pendonor dan Penerima Darah...");
  
  // Membuat Objek via Class Anak (Polymorphism & Inheritance)
  Pengguna user1 = Pendonor("USR-001", "Chandra", "O");
  Pengguna user2 = Penerima("USR-002", "Ahmad", "B");
  Pengguna user3 = Pendonor("USR-003", "Budi", "A");

  sistem.daftarUser(user1);
  sistem.daftarUser(user2);
  sistem.daftarUser(user3);
  
  // Mengisi data awal menggunakan Double Linked List
  user1.logDonor.tambahRiwayat("Donor Darah di Gedung PMI - 10 Jan 2026");
  user1.logDonor.tambahRiwayat("Donor Darah Sukarela Event Kampus - 15 April 2026");

  print("\n=== TAMPILAN DATABASE SEBELUM DIURUTKAN ===");
  sistem.tampilkanSemuaUser();

  print("\n=== DEMO SORTING (Mengurutkan Daftar Pengguna Berdasarkan Nama A-Z) ===");
  sistem.urutkanUserBerdasarkanNama();
  sistem.tampilkanSemuaUser();

  print("\n=== DEMO QUEUE (Proses Pengajuan Permintaan Darah Darurat) ===");
  sistem.ajukanPermintaanDarah("USR-002"); // Ahmad butuh darah

  print("\n--- Eksekusi Pencocokan & Pemenuhan Darah (Prinsip FIFO) ---");
  sistem.penuhiPermintaanDarah();

  print("\n=== KONDISI AKHIR RIWAYAT LOG SISTEM ===");
  sistem.tampilkanSemuaUser();
}
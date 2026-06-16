import 'riwayat_donor.dart';

// KONSEP PBO 1: Class Induk (Superclass) & Encapsulation
class Pengguna {
  // Atribut di-set PRIVATE menggunakan tanda _ (Encapsulation)
  final String _idUser;
  final String _nama;
  String _golonganDarah;
  final RiwayatDonor _logDonor; // Menghubungkan ke Double Linked List

  // KONSTRUKTOR UTAMA
  Pengguna(this._idUser, this._nama, this._golonganDarah) : _logDonor = RiwayatDonor();

  // METHOD GETTER & SETTER (Jalur resmi enkapsulasi)
  String get idUser => _idUser;
  String get nama => _nama;
  String get golonganDarah => _golonganDarah;
  set golonganDarah(String golDarah) => _golonganDarah = golDarah;
  RiwayatDonor get logDonor => _logDonor;

  // Method Induk yang akan di-override (Polymorphism)
  void peranSistem() {
    print("Pengguna terdaftar di dalam sistem BloodConnect.");
  }

  void tampilkanProfil() {
    print("[$_idUser] Nama: $_nama | Golongan Darah: $_golonganDarah");
    peranSistem(); // Memanggil method polymorphism
    print(" Catatan Aktivitas Donor (Double Linked List):");
    _logDonor.tampilkanRiwayat();
    print("------------------------------------------------");
  }
}
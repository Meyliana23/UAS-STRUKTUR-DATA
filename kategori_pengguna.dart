import 'pengguna.dart';

// konsep pbo 2 & 3: Inheritance & Polymorphism

// Subclass 1: Pendonor Darah mewarisi sifat Pengguna
class Pendonor extends Pengguna {
  Pendonor(String idUser, String nama, String golonganDarah) 
      : super(idUser, nama, golonganDarah); // Memanggil konstruktor induk

  // Polymorphism: Overriding fungsi milik induk
  @override
  void peranSistem() {
    print(" PERAN: Sedia mendonorkan darah secara sukarela untuk membantu sesama.");
  }
}

// Subclass 2: Penerima Darah mewarisi sifat Pengguna
class Penerima extends Pengguna {
  Penerima(String idUser, String nama, String golonganDarah) 
      : super(idUser, nama, golonganDarah); // Memanggil konstruktor induk

  // Polymorphism: Overriding fungsi milik induk
  @override
  void peranSistem() {
    print(" PERAN: Membutuhkan suplai darah segera (Kondisi Darurat/Medis).");
  }
}
// struktur data 1: Komponen Node untuk Double Linked List
class NodeRiwayatDonor {
  String tanggalDanLokasi;
  NodeRiwayatDonor? prev; // Pointer ke node sebelumnya
  NodeRiwayatDonor? next; // Pointer ke node setelahnya

  // konstruktor 
  NodeRiwayatDonor(this.tanggalDanLokasi);
}
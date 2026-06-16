import 'node_riwayat_donor.dart';

// STRUKTUR DATA 2: Implementasi Double Linked List
class RiwayatDonor {
  NodeRiwayatDonor? head;
  NodeRiwayatDonor? tail;

  void tambahRiwayat(String data) {
    var newNode = NodeRiwayatDonor(data);
    if (head == null) {
      head = newNode;
      tail = newNode;
    } else {
      tail!.next = newNode;
      newNode.prev = tail;
      tail = newNode;
    }
  }

  void tampilkanRiwayat() {
    if (head == null) {
      print("   (Belum pernah melakukan donor darah sebelumnya)");
      return;
    }
    NodeRiwayatDonor? current = head;
    int no = 1;
    while (current != null) {
      print("   $no. ${current.tanggalDanLokasi}");
      current = current.next;
      no++;
    }
  }
}
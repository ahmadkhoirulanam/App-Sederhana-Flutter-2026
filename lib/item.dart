// Model data "Item" (barang).
// Class ini mewakili satu baris data di tabel 'items' pada database.
class Item {
  final int? id; // id unik dari database (null saat item baru belum disimpan)
  final String name; // nama barang
  final int quantity; // jumlah barang

  // Constructor: id boleh kosong, name dan quantity wajib diisi.
  Item({this.id, required this.name, required this.quantity});

  // Mengubah objek Item menjadi Map agar bisa disimpan ke database.
  // Key pada Map harus sama dengan nama kolom di tabel.
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'quantity': quantity,
  };

  // Membuat objek Item dari Map hasil query database.
  factory Item.fromMap(Map<String, dynamic> map) =>
      Item(id: map['id'], name: map['name'], quantity: map['quantity']);
}

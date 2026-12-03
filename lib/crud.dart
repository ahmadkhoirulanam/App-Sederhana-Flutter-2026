import 'package:empety/database_helper.dart';
import 'package:empety/item.dart';
import 'package:flutter/material.dart';

// Halaman CRUD: menambah, menampilkan, mengubah, dan menghapus data barang.
// Memakai StatefulWidget karena tampilannya berubah saat data berubah.
class CRUD extends StatefulWidget {
  const CRUD({super.key});

  @override
  State<CRUD> createState() => _CRUDState();
}

class _CRUDState extends State<CRUD> {
  // Controller untuk membaca/mengisi teks pada TextField.
  final nameController = TextEditingController();
  final quantityController = TextEditingController();

  List<Item> items = []; // daftar barang yang ditampilkan di layar
  Item? editing; // null = mode tambah, berisi item = mode edit

  // initState dijalankan sekali saat halaman pertama kali dibuka.
  @override
  void initState() {
    super.initState();
    loadItems(); // langsung ambil data dari database
  }

  // Mengambil semua data dari database lalu memperbarui tampilan.
  Future<void> loadItems() async {
    final data = await DatabaseHelper.instance.readAll();
    setState(() => items = data); // setState membuat layar digambar ulang
  }

  // Menyimpan data dari form.
  // Jika sedang mode tambah -> create, jika mode edit -> update.
  Future<void> save() async {
    final name = nameController.text.trim();
    final quantity = int.tryParse(quantityController.text) ?? 0; // bukan angka -> 0
    if (name.isEmpty) return; // nama wajib diisi

    // id diambil dari item yang sedang diedit (null jika item baru).
    final item = Item(id: editing?.id, name: name, quantity: quantity);
    if (editing == null) {
      await DatabaseHelper.instance.create(item);
    } else {
      await DatabaseHelper.instance.update(item);
    }

    // Kosongkan form dan kembali ke mode tambah.
    nameController.clear();
    quantityController.clear();
    editing = null;
    loadItems(); // muat ulang daftar agar data terbaru tampil
  }

  // Dipanggil saat ikon edit ditekan: isi form dengan data item tersebut.
  void edit(Item item) {
    setState(() => editing = item); // tombol berubah menjadi "Update"
    nameController.text = item.name;
    quantityController.text = item.quantity.toString();
  }

  // Menghapus item berdasarkan id, lalu muat ulang daftar.
  Future<void> delete(int id) async {
    await DatabaseHelper.instance.delete(id);
    loadItems();
  }

  // Bagian tampilan (UI).
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Barang')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input nama barang
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nama'),
            ),
            // Input jumlah barang (keyboard angka)
            TextField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Jumlah'),
            ),
            const SizedBox(height: 12),
            // Tombol simpan: teksnya menyesuaikan mode tambah/edit
            ElevatedButton(
              onPressed: save,
              child: Text(editing == null ? 'Tambah' : 'Update'),
            ),
            // Daftar barang; Expanded agar list mengisi sisa layar
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, i) {
                  final item = items[i];
                  return ListTile(
                    title: Text(item.name),
                    subtitle: Text('Jumlah: ${item.quantity}'),
                    // Tombol edit dan hapus di sisi kanan
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () => edit(item),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => delete(item.id!),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

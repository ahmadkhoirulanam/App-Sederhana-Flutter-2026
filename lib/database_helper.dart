import 'package:empety/item.dart';
import 'package:path/path.dart'; // untuk menggabungkan path folder + nama file
import 'package:sqflite/sqflite.dart'; // package database SQLite

// Class pembantu untuk semua operasi database (Create, Read, Update, Delete).
class DatabaseHelper {
  // Singleton: hanya ada satu objek DatabaseHelper di seluruh aplikasi,
  // dipanggil lewat DatabaseHelper.instance.
  static final instance = DatabaseHelper._();
  DatabaseHelper._(); // constructor private agar tidak bisa dibuat dari luar

  Database? _db; // menyimpan koneksi database yang sudah dibuka

  // Mengambil koneksi database.
  // Jika belum pernah dibuka (_db masih null), database dibuka/dibuat dulu.
  Future<Database> get db async {
    return _db ??= await openDatabase(
      // Lokasi file database: <folder database HP>/items.db
      join(await getDatabasesPath(), 'items.db'),
      version: 1,
      // onCreate hanya dijalankan sekali, saat file database pertama kali dibuat.
      // Di sini kita membuat tabel 'items'.
      onCreate: (db, version) => db.execute(
        'CREATE TABLE items (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, quantity INTEGER)',
      ),
    );
  }

  // READ: mengambil semua data dari tabel items, lalu diubah menjadi List<Item>.
  Future<List<Item>> readAll() async {
    final rows = await (await db).query('items');
    return rows.map(Item.fromMap).toList();
  }

  // CREATE: menambahkan item baru ke tabel.
  Future<void> create(Item item) async =>
      (await db).insert('items', item.toMap());

  // UPDATE: mengubah data item berdasarkan id-nya.
  Future<void> update(Item item) async => (await db).update(
    'items',
    item.toMap(),
    where: 'id = ?', // tanda ? diganti dengan nilai di whereArgs
    whereArgs: [item.id],
  );

  // DELETE: menghapus item berdasarkan id.
  Future<void> delete(int id) async =>
      (await db).delete('items', where: 'id = ?', whereArgs: [id]);
}

// Muhammed Burak Tatar - 041181274
// Week 8 Lab - Shopping List with Floor Database

import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'database/shopping_item.dart';
import 'database/shopping_dao.dart';

void main() {
  // Veritabani acilmadan once Flutter'in hazir olmasi gerekiyor
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Shopping List',
      home: ShoppingListPage(),
    );
  }
}

class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key});

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  // Iki TextField icin controller'lar (Week 6'dan aynen kaliyor)
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  // ESKI: List<String> _items ve List<String> _quantities
  // YENI: tek bir ShoppingItem listesi - veriler veritabanindan gelir
  List<ShoppingItem> _items = [];

  // Veritabani islemlerini yapacak DAO nesnesi
  ShoppingDao? _shoppingDao;

  @override
  void initState() {
    super.initState();
    _initDatabase();
  }

  // Veritabanini acar ve kayitli verileri yukler (2. madde)
  Future<void> _initDatabase() async {
    final database =
    await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    _shoppingDao = database.shoppingDao;
    await _refreshItems();
  }

  // Veritabanindaki butun satirlari cekip ekrani gunceller
  Future<void> _refreshItems() async {
    final result = await _shoppingDao!.findAllItems();
    setState(() {
      _items = result;
    });
  }

  // "add" butonu: nesneyi veritabanina yazar (1. madde)
  Future<void> _addItem() async {
    if (_itemController.text.isNotEmpty &&
        _quantityController.text.isNotEmpty) {
      final item = ShoppingItem(
        name: _itemController.text,
        quantity: _quantityController.text,
      );

      await _shoppingDao?.insertItem(item);

      // TextField'lari temizle
      _itemController.clear();
      _quantityController.clear();

      // Listeyi veritabanindan tekrar oku
      await _refreshItems();
    }
  }

  // Long press onayindan sonra veritabanindan siler (3. madde)
  Future<void> _deleteItem(ShoppingItem item) async {
    await _shoppingDao?.deleteItem(item);
    await _refreshItems();
  }

  // Silme onayi soran AlertDialog (Week 6'daki dialog, sadece icerigi degisti)
  void _confirmDelete(ShoppingItem item) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Item'),
          content: Text('Do you want to delete "${item.name}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('No'),
            ),
            TextButton(
              onPressed: () {
                _deleteItem(item);
                Navigator.pop(context);
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _itemController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List'),
      ),
      // Veritabani acilana kadar yuklenme cemberi goster
      body: _shoppingDao == null
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      hintText: 'Type the item here',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 90,
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Quantity',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _items.isEmpty
                ? const Center(child: Text('There are no items in the list'))
                : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return GestureDetector(
                  onLongPress: () => _confirmDelete(item),
                  child: ListTile(
                    title: Text(
                      '${index + 1}: ${item.name}   quantity: ${item.quantity}',
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
 

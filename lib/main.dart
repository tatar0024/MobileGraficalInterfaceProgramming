// Muhammed Burak Tatar - 041181274
// Week 9 Lab - Responsive Layout / Master-Detail pattern

import 'package:flutter/material.dart';
import 'database/app_database.dart';
import 'database/shopping_item.dart';
import 'database/shopping_dao.dart';

void main() {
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
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  List<ShoppingItem> _items = [];
  ShoppingDao? _shoppingDao;

  // WEEK 9 - YENI: kullanicinin sectigi item. null ise detay sayfasi gosterilmez.
  ShoppingItem? _selectedItem;

  @override
  void initState() {
    super.initState();
    _initDatabase();
  }

  Future<void> _initDatabase() async {
    final database =
    await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    _shoppingDao = database.shoppingDao;
    await _refreshItems();
  }

  Future<void> _refreshItems() async {
    final result = await _shoppingDao!.findAllItems();
    setState(() {
      _items = result;
    });
  }

  Future<void> _addItem() async {
    if (_itemController.text.isNotEmpty &&
        _quantityController.text.isNotEmpty) {
      final item = ShoppingItem(
        name: _itemController.text,
        quantity: _quantityController.text,
      );

      await _shoppingDao?.insertItem(item);

      _itemController.clear();
      _quantityController.clear();

      await _refreshItems();
    }
  }

  // WEEK 9 - 3. madde: hem veritabanindan hem listeden siler,
  // sonra detay sayfasini kapatir.
  Future<void> _deleteSelectedItem() async {
    if (_selectedItem == null) return;

    await _shoppingDao?.deleteItem(_selectedItem!);

    setState(() {
      _selectedItem = null; // silinen itemin detayi artik gosterilmesin
    });

    await _refreshItems();
  }

  @override
  void dispose() {
    _itemController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  // =========================================================================
  // WEEK 9 - ANA MANTIK: ekran boyutuna gore hangi sayfanin gosterilecegine
  // karar verir.
  // =========================================================================
  Widget reactiveLayout(BuildContext bc) {
    var size = MediaQuery.of(context).size; // ekranin boyutunu al
    var height = size.height;
    var width = size.width;

    if ((width > height) && (width > 720)) {
      // Tablet / masaustu / yatay mod -> ikisi yan yana
      return Row(
        children: [
          Expanded(flex: 1, child: listPage(bc)),
          Expanded(flex: 3, child: detailsPage(bc)),
        ],
      );
    } else {
      // Telefon / dikey mod -> tek seferde tek sayfa
      if (_selectedItem == null) {
        return listPage(bc);
      } else {
        return detailsPage(bc);
      }
    }
  }

  // =========================================================================
  // WEEK 9 - Detay sayfasi: isim, quantity, database id + Delete ve Close
  // =========================================================================
  Widget detailsPage(BuildContext context) {
    if (_selectedItem == null) {
      // Hicbir sey secilmemis (sadece yatay modda gorunur)
      return const Center(
        child: Text('Select an item from the list to see the details'),
      );
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Item name: ${_selectedItem!.name}',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 8),
          Text(
            'Quantity: ${_selectedItem!.quantity}',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 8),
          Text(
            'Database id: ${_selectedItem!.id}',
            style: const TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 3. madde
              ElevatedButton(
                onPressed: _deleteSelectedItem,
                child: const Text('Delete'),
              ),
              const SizedBox(width: 16),
              // 4. madde: sadece secimi temizler, veritabanina dokunmaz
              OutlinedButton(
                onPressed: () {
                  setState(() {
                    _selectedItem = null;
                  });
                },
                child: const Text('Close'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // Liste sayfasi - Week 8'den geliyor, tek fark: onLongPress yerine onTap
  // =========================================================================
  Widget listPage(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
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
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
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
              return ListTile(
                title: Text(
                  '${index + 1}: ${item.name}   quantity: ${item.quantity}',
                ),
                // WEEK 9 - 1. madde: long press yerine tap
                onTap: () {
                  setState(() {
                    _selectedItem = item;
                  });
                },
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List'),
      ),
      body: _shoppingDao == null
          ? const Center(child: CircularProgressIndicator())
          : reactiveLayout(context),
    );
  }
}
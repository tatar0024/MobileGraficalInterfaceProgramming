// Muhammed Burak Tatar - 041181274
// Week 8 Lab - Shopping List with Floor database persistence

import 'package:flutter/material.dart';
import 'database.dart';
import 'shopping_item.dart';
import 'shopping_item_dao.dart';

void main() {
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
  // Controllers for the two TextFields
  final TextEditingController _itemController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();

  // List holding the shopping items shown on screen
  final List<ShoppingItem> _items = [];

  // DAO used to talk to the database
  late ShoppingItemDao _dao;

  @override
  void initState() {
    super.initState();
    // Open the database and load previously saved items on startup
    _loadDatabase();
  }

  // Builds the database connection and loads all saved items into the list
  Future<void> _loadDatabase() async {
    final database =
    await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    _dao = database.shoppingItemDao;

    // Load everything that was saved before
    final savedItems = await _dao.getAllItems();
    setState(() {
      _items.addAll(savedItems);
    });
  }

  // Adds the typed item to the list AND inserts it into the database
  void _addItem() {
    if (_itemController.text.isNotEmpty && _quantityController.text.isNotEmpty) {
      // Create the item with a unique id
      final newItem = ShoppingItem(
        ShoppingItem.ID++,
        _itemController.text,
        _quantityController.text,
      );

      // Insert into the database using the DAO
      _dao.insertItem(newItem);

      setState(() {
        _items.add(newItem);
      });

      // Clear the TextFields after adding
      _itemController.clear();
      _quantityController.clear();
    }
  }

  // Shows a dialog asking if the user wants to delete the item
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Item'),
          content: Text('Do you want to delete "${_items[index].name}"?'),
          actions: [
            // "No" button: just close the dialog, nothing changes
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('No'),
            ),
            // "Yes" button: remove the item from the list AND the database
            TextButton(
              onPressed: () {
                // Delete from the database using the DAO
                _dao.deleteItem(_items[index]);

                setState(() {
                  _items.removeAt(index);
                });
                Navigator.of(context).pop();
              },
              child: const Text('Yes'),
            ),
          ],
        );
      },
    );
  }

  // Builds the list section: a message if empty, otherwise a ListView
  Widget ListPage() {
    if (_items.isEmpty) {
      // Show a message when there are no items
      return const Center(
        child: Text('There are no items in the list'),
      );
    }

    return ListView.builder(
      itemCount: _items.length,
      itemBuilder: (BuildContext context, int index) {
        return GestureDetector(
          // Long-press brings up the delete confirmation dialog
          onLongPress: () {
            _confirmDelete(index);
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Row number and item name on the left
                Text('${index + 1}: ${_items[index].name}'),
                // Quantity on the right
                Text('Quantity: ${_items[index].quantity}'),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping List'),
      ),
      body: Column(
        children: [
          // Input row: item name, quantity, and Add button
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                // TextField for the item name
                Expanded(
                  child: TextField(
                    controller: _itemController,
                    decoration: const InputDecoration(
                      hintText: 'Item name',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // TextField for the quantity
                Expanded(
                  child: TextField(
                    controller: _quantityController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: 'Quantity',
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Add button
                ElevatedButton(
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          // The list takes up the remaining space
          Expanded(
            child: ListPage(),
          ),
        ],
      ),
    );
  }
}
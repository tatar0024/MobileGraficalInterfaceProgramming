// Muhammed Burak Tatar - 041181274
// Week 6 Lab - Shopping List (ListView)

import 'package:flutter/material.dart';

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

  // Lists holding the item names and their quantities
  final List<String> _items = [];
  final List<String> _quantities = [];

  // Adds the typed item and quantity to the list, then clears the TextFields
  void _addItem() {
    if (_itemController.text.isNotEmpty && _quantityController.text.isNotEmpty) {
      setState(() {
        _items.add(_itemController.text);
        _quantities.add(_quantityController.text);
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
          content: Text('Do you want to delete "${_items[index]}"?'),
          actions: [
            // "No" button: just close the dialog, nothing changes
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('No'),
            ),
            // "Yes" button: remove the item and close the dialog
            TextButton(
              onPressed: () {
                setState(() {
                  _items.removeAt(index);
                  _quantities.removeAt(index);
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
                Text('${index + 1}: ${_items[index]}'),
                // Quantity on the right
                Text('Quantity: ${_quantities[index]}'),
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
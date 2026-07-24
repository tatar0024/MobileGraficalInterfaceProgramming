// Muhammed Burak Tatar - 041181274
// Week 8 Lab - DAO with insert, delete and query functions

import 'package:floor/floor.dart';
import 'shopping_item.dart';

@dao
abstract class ShoppingItemDao {
  // Returns all saved items so the list can be reloaded on startup
  @Query('SELECT * FROM shopping_item')
  Future<List<ShoppingItem>> getAllItems();

  // Inserts a new item into the database
  @insert
  Future<void> insertItem(ShoppingItem item);

  // Deletes an item from the database
  @delete
  Future<void> deleteItem(ShoppingItem item);
}
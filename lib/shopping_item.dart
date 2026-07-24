// Muhammed Burak Tatar - 041181274
// Week 8 Lab - ShoppingItem entity for the Floor database

import 'package:floor/floor.dart';

@entity
class ShoppingItem {
  // Static counter used to generate unique ids for new items
  static int ID = 1;

  @primaryKey
  final int id;

  final String name;
  final String quantity;

  ShoppingItem(this.id, this.name, this.quantity) {
    // Keep the static counter ahead of the largest id loaded from the database
    if (id >= ID) {
      ID = id + 1;
    }
  }
}
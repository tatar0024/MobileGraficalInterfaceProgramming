// Muhammed Burak Tatar - 041181274
// Week 8 Lab - Entity class (veritabanindaki bir satiri temsil eder)

import 'package:floor/floor.dart';

@entity
class ShoppingItem {
  // Primary key otomatik artan olsun diye autoGenerate: true
  // null olabilir cunku yeni nesne olustururken id'yi biz vermiyoruz
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final String name;
  final String quantity;

  ShoppingItem({this.id, required this.name, required this.quantity});
}


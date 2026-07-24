// Muhammed Burak Tatar - 041181274
// Week 8 Lab - DAO (Data Access Object): veritabani islemlerini tanimlar

import 'package:floor/floor.dart';
import 'shopping_item.dart';

@dao
abstract class ShoppingDao {
  // Tablodaki butun satirlari getirir.
  // DIKKAT: tablo adi class adiyla ayni -> ShoppingItem
  @Query('SELECT * FROM ShoppingItem')
  Future<List<ShoppingItem>> findAllItems();

  // Yeni bir satir ekler
  @insert
  Future<void> insertItem(ShoppingItem item);

  // Primary key'e (id) gore satiri siler
  @delete
  Future<void> deleteItem(ShoppingItem item);
}
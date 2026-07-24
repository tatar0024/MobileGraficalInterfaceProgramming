// Muhammed Burak Tatar - 041181274
// Week 8 Lab - Database class

import 'dart:async';
import 'package:floor/floor.dart';
// Asagidaki import kullanilmiyor gibi gorunur ama build_runner'in
// urettigi dosya buna ihtiyac duyar - SILME.
import 'package:sqflite/sqflite.dart' as sqflite;

import 'shopping_dao.dart';
import 'shopping_item.dart';

// Bu satir kirmizi yanacak, normal.
// "dart run build_runner build" komutunu calistirinca
// app_database.g.dart dosyasi olusacak ve hata gidecek.
part 'app_database.g.dart';

@Database(version: 1, entities: [ShoppingItem])
abstract class AppDatabase extends FloorDatabase {
  ShoppingDao get shoppingDao;
}
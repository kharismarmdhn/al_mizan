import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/catatan.dart';

class ApiService {
  // Nama Database Lokal
  static const String _dbKey = 'db_transaksi_final_fix';

  //AMBIL DATA
  Future<List<Catatan>> getCatatan() async {
    await Future.delayed(const Duration(milliseconds: 300)); //loading
    final prefs = await SharedPreferences.getInstance();
    List<String>? dataList = prefs.getStringList(_dbKey);

    if (dataList == null || dataList.isEmpty) {
      return []; 
    }

    return dataList.map((item) => Catatan.fromJson(jsonDecode(item))).toList();
  }

  //SIMPAN DATA
  Future<bool> addCatatan(Catatan catatan) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      List<String> list = prefs.getStringList(_dbKey) ?? [];
      
      // Tambah data baru
      list.add(jsonEncode(catatan.toJson()));
      
      // Simpan
      await prefs.setStringList(_dbKey, list);
      return true;
    } catch (e) {
      return false;
    }
  }
}
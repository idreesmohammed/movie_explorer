import 'dart:convert';
import 'package:movie_explorer/src/model/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageRepo {
  static final StorageRepo _instance = StorageRepo._internal();
  factory StorageRepo() => _instance;
  StorageRepo._internal();
  static const String _favKey = "fav";
  static const String _userKey = "user";

  static Future setFavorites({required List<MovieModel> movies}) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList = movies
        .map((e) => jsonEncode(e.toJson()))
        .toList();
    await prefs.setStringList(_favKey, jsonList);
  }

  static Future<List<MovieModel>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_favKey);
    if (jsonList != null) {
      return jsonList.map((e) => MovieModel.fromJson(jsonDecode(e))).toList();
    }
    return [];
  }

  static clearFavouriteMovies() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_favKey);
    await prefs.remove(_userKey);
  }

  static Future setUser(String user) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_userKey, user);
  }

  static Future<String?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final String? user = prefs.getString(_userKey);
    return user;
  }
}

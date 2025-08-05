// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:movie_explorer/core/storage_repo.dart';
import 'package:movie_explorer/src/model/movie_model.dart';
import 'package:movie_explorer/src/service/tmbd_service.dart';

class TmdbProviderViewModel extends ChangeNotifier {
  TmdbProviderViewModel() {
    loadFav();
  }
  final TMDBService _service = TMDBService();
  List<MovieModel> movieList = [];
  List<MovieModel> filteredMovies = [];
  String searchQuery = '';
  bool isLoading = false;
  List<MovieModel> favourites = [];
  List<MovieModel> searchedMovies = [];
  int currentIndex = 0;

  fetchMovies() async {
    isLoading = true;
    notifyListeners();
    try {
      movieList = await _service.fetchPopularMovies();
      filteredMovies = movieList;
    } catch (e) {
      throw Exception(e);
    }
    isLoading = false;
    notifyListeners();
  }

  filterMovieBasedOnUserSearch(String input) {
    searchQuery = input;
    filteredMovies = movieList
        .where(
          (movie) => movie.title.toLowerCase().contains(input.toLowerCase()),
        )
        .toList();
    notifyListeners();
  }

  addToFavourites(MovieModel movieData, BuildContext context) async {
    bool isAlreadyAdded = favourites.any((e) => e.id == movieData.id);
    if (!isAlreadyAdded) {
      favourites.add(movieData);
      await StorageRepo.setFavorites(movies: favourites);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Color(0xff6f4cc0),
          content: Row(
            children: [
              Text(
                movieData.title,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xffF5C518),
                ),
              ),
              Expanded(
                child: Text(
                  " is added to favorites",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      );
    }
    notifyListeners();
  }

  removeFromFavourite(int id, BuildContext context) async {
    favourites.removeWhere((e) => e.id == id);
    await StorageRepo.setFavorites(movies: favourites);
    notifyListeners();
  }

  searchMovie({required String movieName}) async {
    isLoading = true;
    notifyListeners();
    try {
      final res = await _service.searchMovie(movieName: movieName);
      searchedMovies = res;
    } catch (e) {
      searchedMovies = [];
      throw Exception(e);
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadFav() async {
    favourites = await StorageRepo.getFavorites();
    notifyListeners();
  }

  Future<void> clearFavourites() async {
    favourites.clear();
    await StorageRepo.clearFavouriteMovies();
    notifyListeners();
  }

  toggleIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }

  navigateToFavourites() {
    currentIndex = 2;
    notifyListeners();
  }
}

import 'package:intl/intl.dart';

class GlobalConstants {
  static const String favourited = "Favorited ✨";
  static const String addToFav = "Add to favourites";
  static const String unmarkFav = "Unmark Favorite";
  static String getImage(String image) =>
      'https://image.tmdb.org/t/p/w500$image';
  static const String plot = "Plot";
  static const String releaseDate = "Release Date:";
  static const String imgNotFound = 'assets/img_not_found.png';
  static const String welcomeBack = "Welcome Back!";
  static const String search = "Search";
  static const String fav = "Favourites";
  static const String movies = "MOVIES";
  static const String fav2 = "FAV";
  static const String favListIsEmpty = "Favourite list is empty!";
  static const String noResFound = "No Results Found!";
  static const String inavlid = 'INVALID';
  static const String searchForMovieHere = "Search For Movie here...";
  static const String searchYourFavMoivie = "Search your\nfavourite\nmovie!";
  static const String login = 'Login';
  static const String pleaseSignInToContinue = "Please sign in to continue";
  static const String pleaseEnterUserName = "Please enter your user name";
  static const String pleaseEnterPass = "Please enter your password";
  static const String aboveFieldsAreEmpty = "Above fields are empty!";
  static const String addedToFavMsg = " is added to favorites";
  static String formatDate(DateTime dt) => DateFormat('MMM d, yyyy').format(dt);
  static const Map<int, String> genreMap = {
    28: 'Action',
    12: 'Adventure',
    16: 'Animation',
    35: 'Comedy',
    80: 'Crime',
    99: 'Documentary',
    18: 'Drama',
    10751: 'Family',
    14: 'Fantasy',
    36: 'History',
    27: 'Horror',
    10402: 'Music',
    9648: 'Mystery',
    10749: 'Romance',
    878: 'Science Fiction',
    10770: 'TV Movie',
    53: 'Thriller',
    10752: 'War',
    37: 'Western',
  };
}

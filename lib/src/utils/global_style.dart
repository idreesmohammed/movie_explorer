import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';

class GlobalStyle {
  static TextStyle countStyle = TextStyle(
    color: GlobalTheming.black,
    fontSize: 9,
    fontWeight: FontWeight.bold,
  );
  static TextStyle voteAvg = TextStyle(
    color: GlobalTheming.imdbTheme,
    fontWeight: FontWeight.w600,
  );
  static TextStyle markUnmarkFav = TextStyle(
    color: GlobalTheming.white,
    fontSize: 15,
    fontWeight: FontWeight.bold,
  );
  static TextStyle snackBarConfigStyle = TextStyle(
    fontWeight: FontWeight.bold,
    color: GlobalTheming.imdbTheme,
  );
  static TextStyle addedToFavTextStyle = TextStyle(fontWeight: FontWeight.bold);
  static TextStyle ratingStyle = TextStyle(
    fontWeight: FontWeight.bold,
    color: GlobalTheming.white,
  );
  static TextStyle plotStyle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.bold,
    color: GlobalTheming.white,
  );
  static TextStyle genre = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: GlobalTheming.white,
  );
  static TextStyle releaseDateStyle = TextStyle(
    color: GlobalTheming.white,
    fontSize: 20,
  );
  static TextStyle releaseDateValueStyle = TextStyle(
    color: GlobalTheming.imdbTheme,
    fontSize: 20,
  );
  static TextStyle movieNameStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: GlobalTheming.white,
  );
  static TextStyle noResFoundStyle = TextStyle(color: GlobalTheming.white);
  static TextStyle searchYourFavMoviStyle = TextStyle(
    fontSize: 30,
    color: GlobalTheming.imdbTheme,
  );
  static TextStyle addToFavTextStyle = TextStyle(fontSize: 12);
  static TextStyle movieTitleStyle = TextStyle(
    color: GlobalTheming.white,
    fontSize: 20,
  );
  static TextStyle movieReleaseDateStyle = TextStyle(
    color: GlobalTheming.imdbTheme,
    fontSize: 18,
  );
  static TextStyle loginStyle = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w600,
    color: GlobalTheming.white,
  );
  static TextStyle signInPromptStyle = TextStyle(
    fontSize: 25,
    fontWeight: FontWeight.w300,
    color: GlobalTheming.white,
  );
  static TextStyle formFieldHintStyle = TextStyle(
    color: GlobalTheming.white,
    fontSize: 16,
  );
}

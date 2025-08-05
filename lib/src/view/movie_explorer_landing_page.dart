import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view/custom_widgets/badge_icon_widget.dart';
import 'package:movie_explorer/src/view/movie_favourites_page.dart';
import 'package:movie_explorer/src/view/movie_screen.dart';
import 'package:movie_explorer/src/view/movie_search_screen.dart';
import 'package:movie_explorer/src/view/user_login_view.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class MoviewExplorerLandingPage extends StatefulWidget {
  const MoviewExplorerLandingPage({super.key});

  @override
  State<MoviewExplorerLandingPage> createState() =>
      _MoviewExplorerLandingPageState();
}

class _MoviewExplorerLandingPageState extends State<MoviewExplorerLandingPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => Provider.of<TmdbProviderViewModel>(
        context,
        listen: false,
      ).fetchMovies(),
    );
  }

  final List<Widget> _screens = [
    MovieScreen(),
    MovieSearchScreen(),
    MovieFavouritesPage(),
  ];
  @override
  Widget build(BuildContext context) {
    final tmdbDataProvider = context.watch<TmdbProviderViewModel>();
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: tmdbDataProvider.currentIndex == 0
              ? Text(
                  GlobalConstants.welcomeBack,
                  style: GlobalStyle.ratingStyle,
                )
              : tmdbDataProvider.currentIndex == 1
              ? Text(GlobalConstants.search, style: GlobalStyle.ratingStyle)
              : Text(GlobalConstants.fav, style: GlobalStyle.ratingStyle),
          actions: [
            InkWell(
              onTap: () => tmdbDataProvider.navigateToFavourites(),
              child: BadgeIconWidget(count: tmdbDataProvider.favourites.length),
            ),
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => UserLoginView()),
                );
                tmdbDataProvider.clearFavourites();
              },
              icon: Icon(Icons.logout, color: GlobalTheming.white, size: 25),
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: GlobalTheming.cardBorderTheme,
          currentIndex: tmdbDataProvider.currentIndex,
          selectedItemColor: GlobalTheming.imdbTheme,
          unselectedItemColor: GlobalTheming.grey,
          onTap: (index) => tmdbDataProvider.toggleIndex(index),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.movie),
              label: GlobalConstants.movies,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: GlobalConstants.search.toUpperCase(),
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: GlobalConstants.fav2,
            ),
          ],
        ),
        body: _screens[tmdbDataProvider.currentIndex],
      ),
    );
  }
}

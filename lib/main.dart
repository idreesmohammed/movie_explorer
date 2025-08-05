import 'package:flutter/material.dart';
import 'package:movie_explorer/core/storage_repo.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view/movie_explorer_landing_page.dart';
import 'package:movie_explorer/src/view/user_login_view.dart';
import 'package:movie_explorer/src/view_model/login_provider_view_model.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MovieExplorer());
}

class MovieExplorer extends StatelessWidget {
  const MovieExplorer({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TmdbProviderViewModel()),
        ChangeNotifierProvider(create: (context) => LoginProviderViewModel()),
      ],
      child: MaterialApp(
        home: ActualMovieExplorer(),
        theme: ThemeData(
          scaffoldBackgroundColor: GlobalTheming.bgTheme,
          appBarTheme: AppBarTheme(backgroundColor: GlobalTheming.bgTheme),
        ),
      ),
    );
  }
}

class ActualMovieExplorer extends StatelessWidget {
  const ActualMovieExplorer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: StorageRepo.getUser(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return MoviewExplorerLandingPage();
          } else {
            return UserLoginView();
          }
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:movie_explorer/core/storage_repo.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/view/custom_widgets/build_movie_card.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class MovieFavouritesPage extends StatefulWidget {
  const MovieFavouritesPage({super.key});

  @override
  State<MovieFavouritesPage> createState() => _MovieFavouritesPageState();
}

class _MovieFavouritesPageState extends State<MovieFavouritesPage> {
  @override
  void initState() {
    super.initState();
    StorageRepo.getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    final tmdbDataProvider = context.watch<TmdbProviderViewModel>();
    return Scaffold(
      body: tmdbDataProvider.favourites.isEmpty
          ? Center(
              child: Text(
                GlobalConstants.favListIsEmpty,
                style: GlobalStyle.plotStyle,
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisSpacing: 15,
                mainAxisSpacing: 20,
                childAspectRatio: 0.55,
                crossAxisCount: 2,
              ),
              itemCount: tmdbDataProvider.favourites.length,
              itemBuilder: (context, i) {
                final movieList = tmdbDataProvider.favourites[i];
                return BuildMovieCard(movieList: movieList, isFavPage: true);
              },
            ),
    );
  }
}

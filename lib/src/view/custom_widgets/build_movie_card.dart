import 'package:flutter/material.dart';
import 'package:movie_explorer/src/model/movie_model.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class BuildMovieCard extends StatelessWidget {
  const BuildMovieCard({
    super.key,
    required this.movieList,
    this.isFavPage = false,
  });
  final MovieModel movieList;
  final bool isFavPage;

  @override
  Widget build(BuildContext context) {
    final tmdbDataProvider = context.watch<TmdbProviderViewModel>();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: GlobalTheming.cardBorderTheme),
      ),
      child: Column(
        spacing: 4,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                image: DecorationImage(
                  image: NetworkImage(
                    GlobalConstants.getImage(movieList.posterPath),
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              spacing: 5,
              children: [
                Text(
                  "${(movieList.voteAverage * 10).round()}%",
                  style: GlobalStyle.voteAvg,
                ),
                Spacer(),
                Icon(Icons.thumb_up_sharp, color: GlobalTheming.imdbTheme),
                Text(
                  movieList.voteCount.toString(),
                  style: GlobalStyle.voteAvg,
                ),
              ],
            ),
          ),
          InkWell(
            onTap: () {
              if (!isFavPage) {
                tmdbDataProvider.addToFavourites(movieList, context);
              } else {
                tmdbDataProvider.removeFromFavourite(movieList.id, context);
              }
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              height: 30,
              decoration: BoxDecoration(
                color:
                    tmdbDataProvider.favourites.any((e) => e.id == movieList.id)
                    ? GlobalTheming.imdbTheme
                    : GlobalTheming.searchBoxTheme,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (!isFavPage)
                    Text(
                      tmdbDataProvider.favourites.any(
                            (e) => e.id == movieList.id,
                          )
                          ? GlobalConstants.favourited
                          : GlobalConstants.addToFav,
                      style: GlobalStyle.markUnmarkFav,
                    )
                  else
                    Text(
                      GlobalConstants.unmarkFav,
                      style: GlobalStyle.markUnmarkFav,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

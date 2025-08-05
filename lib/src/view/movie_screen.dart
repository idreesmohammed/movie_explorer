import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/view/custom_widgets/build_movie_card.dart';
import 'package:movie_explorer/src/view/movie_description_page.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class MovieScreen extends StatefulWidget {
  const MovieScreen({super.key});

  @override
  State<MovieScreen> createState() => _MovieScreenState();
}

class _MovieScreenState extends State<MovieScreen> {
  @override
  Widget build(BuildContext context) {
    final tmdbDataProvider = context.watch<TmdbProviderViewModel>();
    return tmdbDataProvider.isLoading
        ? Center(child: CircularProgressIndicator())
        : Column(
            spacing: 10,
            children: [
              tmdbDataProvider.filteredMovies.isEmpty &&
                      !tmdbDataProvider.isLoading
                  ? Center(
                      child: Text(
                        GlobalConstants.noResFound,
                        style: GlobalStyle.noResFoundStyle,
                      ),
                    )
                  : Expanded(
                      child: GridView.builder(
                        padding: EdgeInsets.all(8),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 20,
                          childAspectRatio: 0.55,
                          crossAxisCount: 2,
                        ),
                        itemCount: tmdbDataProvider.filteredMovies.length,
                        itemBuilder: (context, i) {
                          final movieList = tmdbDataProvider.filteredMovies[i];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => MovieDescriptionPage(
                                    image: GlobalConstants.getImage(
                                      movieList.posterPath,
                                    ),
                                    movieDescription: movieList.overview,
                                    movieName: movieList.title,
                                    genre: movieList.genreIds[0],
                                    rating: (movieList.voteAverage * 10)
                                        .round()
                                        .toString(),
                                    releaseDate: movieList.releaseDate,
                                    itemCount:
                                        tmdbDataProvider.favourites.length,
                                  ),
                                ),
                              );
                            },
                            child: BuildMovieCard(movieList: movieList),
                          );
                        },
                      ),
                    ),
            ],
          );
  }
}

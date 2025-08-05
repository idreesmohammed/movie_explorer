import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view/movie_description_page.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class MovieSearchScreen extends StatefulWidget {
  const MovieSearchScreen({super.key});

  @override
  State<MovieSearchScreen> createState() => _MovieSearchScreenState();
}

class _MovieSearchScreenState extends State<MovieSearchScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TmdbProviderViewModel>();
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 10),
              width: MediaQuery.sizeOf(context).width * 0.8,
              decoration: BoxDecoration(
                color: GlobalTheming.searchBoxTheme,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: TextField(
                  style: GlobalStyle.markUnmarkFav,
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(left: 10, top: 10),
                    border: InputBorder.none,
                    suffixIcon: Icon(
                      Icons.search,
                      color: GlobalTheming.white,
                      size: 30,
                    ),
                    hint: Text(
                      GlobalConstants.searchForMovieHere,
                      style: GlobalStyle.markUnmarkFav,
                    ),
                  ),
                  onChanged: (val) => provider.searchMovie(movieName: val),
                ),
              ),
            ),
          ),

          if (provider.isLoading)
            CircularProgressIndicator()
          else if (provider.searchedMovies.isEmpty)
            Text(
              textAlign: TextAlign.center,
              GlobalConstants.searchYourFavMoivie,
              style: GlobalStyle.searchYourFavMoviStyle,
            )
          else
            Expanded(
              child: ListView.separated(
                separatorBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(color: GlobalTheming.white, thickness: 1),
                  );
                },
                itemCount: provider.searchedMovies.length,
                itemBuilder: (context, index) {
                  final movie = provider.searchedMovies[index];
                  return ListTile(
                    trailing: ElevatedButton(
                      onPressed: () {
                        provider.addToFavourites(movie, context);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        textStyle: GlobalStyle.addToFavTextStyle,
                      ),
                      child: provider.favourites.any((e) => e.id == movie.id)
                          ? Icon(Icons.check, color: GlobalTheming.imdbTheme)
                          : Icon(Icons.add, color: GlobalTheming.black),
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MovieDescriptionPage(
                          image: movie.posterPath.isNotEmpty
                              ? GlobalConstants.getImage(movie.posterPath)
                              : '',
                          movieDescription: movie.overview,
                          movieName: movie.title,
                          genre: movie.genreIds[0],
                          rating: (movie.voteAverage * 10).round().toString(),
                          releaseDate: movie.releaseDate,
                          itemCount: provider.favourites.length,
                          isDefectImage: movie.posterPath.isNotEmpty
                              ? false
                              : true,
                        ),
                      ),
                    ),
                    leading: Image.network(
                      GlobalConstants.getImage(movie.posterPath),
                      width: 50,
                      errorBuilder: (context, error, stackTrace) =>
                          Image.asset(GlobalConstants.imgNotFound, width: 50),
                    ),
                    title: Text(
                      movie.title,
                      style: GlobalStyle.movieTitleStyle,
                    ),
                    subtitle: Text(
                      formatYear(DateTime.tryParse(movie.releaseDate)),
                      style: GlobalStyle.movieReleaseDateStyle,
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  String formatYear(DateTime? date) {
    return date?.year.toString() ?? GlobalConstants.inavlid;
  }
}

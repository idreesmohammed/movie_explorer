import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:movie_explorer/src/model/movie_model.dart';

import '../../../mocks/mock_tmdb_service_test.dart';

void main() {
  group('TMDBService', () {
    late MockTmdbServiceTest service;

    test('fetchPopularMovies returns list of movies', () async {
      // Mocking a valid response
      final mockClient = MockClient((request) async {
        return http.Response(
          jsonEncode({
            "results": [
              {
                "id": 1,
                "title": "Batman",
                "original_title": "Batman",
                "overview": "Some overview",
                "poster_path": "/path.jpg",
                "backdrop_path": "/back.jpg",
                "release_date": "2022-01-01",
                "vote_average": 8.5,
                "vote_count": 1000,
                "popularity": 99.0,
                "adult": false,
                "video": false,
                "original_language": "en",
                "genre_ids": [28, 12],
              },
            ],
          }),
          200,
        );
      });

      service = MockTmdbServiceTest(client: mockClient); // see below
      final movies = await service.fetchPopularMovies();
      expect(movies, isA<List<MovieModel>>());
      expect(movies.first.title, 'Batman');
    });

    test('searchMovie returns list of searched movies', () async {
      final mockClient = MockClient((request) async {
        return http.Response(
          jsonEncode({
            "results": [
              {
                "id": 2,
                "title": "Superman",
                "original_title": "Superman",
                "overview": "Some overview",
                "poster_path": "/path.jpg",
                "backdrop_path": "/back.jpg",
                "release_date": "2021-01-01",
                "vote_average": 7.5,
                "vote_count": 500,
                "popularity": 85.0,
                "adult": false,
                "video": false,
                "original_language": "en",
                "genre_ids": [28, 14],
              },
            ],
          }),
          200,
        );
      });

      service = MockTmdbServiceTest(client: mockClient);
      final movies = await service.searchMovie(movieName: 'Superman');
      expect(movies.length, 1);
      expect(movies.first.title, 'Superman');
    });
  });
}

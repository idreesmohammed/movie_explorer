import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:movie_explorer/src/model/movie_model.dart';

class MockTmdbServiceTest {
  final http.Client client;

  MockTmdbServiceTest({http.Client? client}) : client = client ?? http.Client();

  final String _apiKey = 'f5529dff4d662841a811d3d627f2839f';
  final String _baseUrl = 'https://api.themoviedb.org/3';

  Future<List<MovieModel>> fetchPopularMovies() async {
    final response = await client.get(
      Uri.parse('$_baseUrl/movie/popular?api_key=$_apiKey'),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return (data['results'] as List)
          .map((movieJson) => MovieModel.fromJson(movieJson))
          .toList();
    } else {
      throw Exception('Failed to load movies');
    }
  }

  Future<List<MovieModel>> searchMovie({required String movieName}) async {
    final response = await client.get(
      Uri.parse('$_baseUrl/search/movie?api_key=$_apiKey&query=$movieName'),
    );
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((movie) => MovieModel.fromJson(movie)).toList();
    } else {
      throw Exception('Failed to load search results');
    }
  }
}

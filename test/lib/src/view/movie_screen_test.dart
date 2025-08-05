// ignore_for_file: overridden_fields

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movie_explorer/src/view/movie_screen.dart';
import 'package:movie_explorer/src/model/movie_model.dart';
import 'package:movie_explorer/src/view_model/tmdb_provider_view_model.dart';
import 'package:provider/provider.dart';

class MockTmdbProviderViewModel extends TmdbProviderViewModel {
  @override
  bool isLoading = false;
  @override
  List<MovieModel> filteredMovies = [];
  @override
  List<MovieModel> favourites = [];
}

void main() {
  testWidgets('Shows loading indicator when loading', (
    WidgetTester tester,
  ) async {
    final mockProvider = MockTmdbProviderViewModel()..isLoading = true;
    await tester.pumpWidget(
      ChangeNotifierProvider<TmdbProviderViewModel>.value(
        value: mockProvider,
        child: MaterialApp(home: MovieScreen()),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('Shows no results text when filteredMovies is empty', (
    WidgetTester tester,
  ) async {
    final mockProvider = MockTmdbProviderViewModel()
      ..isLoading = false
      ..filteredMovies = [];
    await tester.pumpWidget(
      ChangeNotifierProvider<TmdbProviderViewModel>.value(
        value: mockProvider,
        child: MaterialApp(home: MovieScreen()),
      ),
    );
    expect(find.textContaining('No Results'), findsOneWidget);
  });
}

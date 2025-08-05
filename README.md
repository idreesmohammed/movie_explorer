# Movie_Explorer

Movie Explorer is a Flutter application that allows users to search for movies, view details, and manage their favourites. The app features user authentication and persistent storage using `shared_preferences`.

## Features

- **User Login:** Simple login screen for user authentication.
- **Movie Search:** Search for movies using TMDB API.
- **Movie Details:** View detailed information about selected movies.
- **Favourites:** Add movies to your favourites and persist them locally.
- **Responsive UI:** Built with Flutter and Material Design.

## Project Structure

```
lib/
  main.dart
  core/
    storage_repo.dart
  src/
    model/
      movie_model.dart
    service/
      tmbd_service.dart
    utils/
      global_constants.dart
      global_theming.dart
    view/
      movie_explorer_landing_page.dart
      movie_search_screen.dart
      movie_screen.dart
      movie_description_page.dart
      user_login_view.dart
      custom_widgets/
        build_movie_card.dart
        badge_icon_widget.dart
    view_model/
      tmdb_provider_view_model.dart
      login_provider_view_model.dart
assets/
  ...
```

## Getting Started

1. **Install dependencies:**
   ```sh
   flutter pub get
   ```

2. **Run the app:**
   ```sh
   flutter run
   ```

## Key Files

- [lib/main.dart](lib/main.dart): App entry point and provider setup.
- [lib/core/storage_repo.dart](lib/core/storage_repo.dart): Local storage for favourites and user data.
- [lib/src/view/user_login_view.dart](lib/src/view/user_login_view.dart): Login screen.
- [lib/src/view/movie_search_screen.dart](lib/src/view/movie_search_screen.dart): Search movies.
- [lib/src/view/movie_screen.dart](lib/src/view/movie_screen.dart): Popular movies.
- [lib/src/view/movie_description_page.dart](lib/src/view/movie_description_page.dart): Movie details.

## Dependencies

- [provider](https://pub.dev/packages/provider)
- [shared_preferences](https://pub.dev/packages/shared_preferences)
- [flutter](https://flutter.dev/)
- [http](https://pub.dev/packages/http)
- [intl](https://pub.dev/packages/intl) 



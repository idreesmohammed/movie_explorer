import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';

class CustomSnackbar {
  static void showAddedToFavorites(
    BuildContext context, {
    String title = '',
    required isLoginPage,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: GlobalTheming.snackBarBg,
        content: Row(
          children: [
            if (isLoginPage)
              Text(
                GlobalConstants.aboveFieldsAreEmpty,
                overflow: TextOverflow.ellipsis,
                style: GlobalStyle.snackBarConfigStyle,
              )
            else ...[
              Text(
                title,
                overflow: TextOverflow.ellipsis,
                style: GlobalStyle.snackBarConfigStyle,
              ),
              Expanded(
                child: Text(
                  GlobalConstants.addedToFavMsg,
                  overflow: TextOverflow.ellipsis,
                  style: GlobalStyle.addedToFavTextStyle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

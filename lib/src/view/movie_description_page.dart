import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_constants.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';
import 'package:movie_explorer/src/view/custom_widgets/badge_icon_widget.dart';

class MovieDescriptionPage extends StatelessWidget {
  const MovieDescriptionPage({
    super.key,
    required this.image,
    required this.movieDescription,
    required this.movieName,
    required this.genre,
    required this.rating,
    required this.releaseDate,
    required this.itemCount,
    this.isDefectImage = false,
  });
  final String movieName;
  final String movieDescription;
  final String image;
  final int genre;
  final String rating;
  final String releaseDate;
  final int itemCount;
  final bool isDefectImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(Icons.arrow_back, color: GlobalTheming.white),
        ),
        actions: [
          BadgeIconWidget(count: itemCount),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.5,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: isDefectImage
                        ? AssetImage(GlobalConstants.imgNotFound)
                        : NetworkImage(image),
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: MediaQuery.sizeOf(context).width * 0.075,
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                  height: 110,
                  width: MediaQuery.sizeOf(context).width * 0.85,
                  decoration: BoxDecoration(
                    color: GlobalTheming.opacityTheme,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          movieName,
                          style: GlobalStyle.movieNameStyle,
                        ),
                      ),
                      Row(
                        spacing: 20,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: GlobalTheming.genreTheme,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                GlobalConstants.genreMap.containsKey(genre)
                                    ? GlobalConstants.genreMap[genre]!
                                    : '',
                                style: GlobalStyle.genre,
                              ),
                            ),
                          ),
                          Container(
                            width: 70,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              color: GlobalTheming.imdbTheme,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Text(
                                    (int.parse(rating) / 10).toStringAsFixed(1),
                                    style: GlobalStyle.ratingStyle,
                                  ),

                                  Icon(Icons.star, color: GlobalTheming.white),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text(GlobalConstants.plot, style: GlobalStyle.plotStyle),
          ),
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: Text(
              movieDescription,
              style: GlobalStyle.snackBarConfigStyle,
              overflow: TextOverflow.ellipsis,
              maxLines: 8,
            ),
          ),
          SizedBox(height: 10),
          Row(
            spacing: 5,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                GlobalConstants.releaseDate,
                style: GlobalStyle.releaseDateStyle,
              ),
              Text(
                formatDate(releaseDate),
                style: GlobalStyle.releaseDateValueStyle,
              ),
            ],
          ),
        ],
      ),
    );
  }

  String formatDate(String date) {
    final dt = DateTime.tryParse(date);
    if (dt == null) {
      return GlobalConstants.inavlid;
    }
    return GlobalConstants.formatDate(dt);
  }
}

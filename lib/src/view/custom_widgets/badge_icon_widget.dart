import 'package:flutter/material.dart';
import 'package:movie_explorer/src/utils/global_style.dart';
import 'package:movie_explorer/src/utils/global_theming.dart';

class BadgeIconWidget extends StatelessWidget {
  final int count;
  const BadgeIconWidget({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(
          Icons.favorite,
          size: 33,
          color: count == 0 ? GlobalTheming.white : GlobalTheming.red,
        ),
        if (count > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: GlobalTheming.white,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: BoxConstraints(minWidth: 20, minHeight: 10),
              child: Text(
                '$count',
                style: GlobalStyle.countStyle,
                textAlign: TextAlign.center,
              ),
            ),
          ),
      ],
    );
  }
}

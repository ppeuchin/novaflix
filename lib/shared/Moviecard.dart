import 'package:flutter/material.dart';

// reusable widget for movie cards
class Moviecard extends StatelessWidget {
  final dynamic movie;

  const Moviecard({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(10),
      child: Container(
        height: 100,
        width: 100,
        padding: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: movie.color,
          image: DecorationImage(
            image: AssetImage(movie.path),
            fit: BoxFit.cover
          )
        ),
        // child: Column(
        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //   children: [
        //     Padding(
        //       padding: const EdgeInsets.only(top: 30),
        //       child: Text(movie.name),
        //     ),
        //     Padding(
        //       padding: const EdgeInsets.only(bottom: 10),
        //       child: Text(movie.owner),
        //     )
        //   ],
        // ),
      ),
    );
  }
}
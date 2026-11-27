import 'package:flutter/material.dart';
import 'package:library_app/Provider/movie_provider_getalll.dart';
import 'package:library_app/Widget/movies_custom.dart';

import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 14, 105),
        centerTitle: true,
        title: Text(
          "Movies",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Consumer<MovieProviderGetalll>(
        builder: (context, value, child) {
          final data = value.movieModel?.movies;
          if (data == null) {
            value.GetAll();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.separated(
              itemBuilder: (context, index) =>
                  MoviesCustom(movie: data[index], isclick: true),
              separatorBuilder: (context, index) => SizedBox(height: 10),
              itemCount: data.length,
            );
          }
        },
      ),
    );
  }
}

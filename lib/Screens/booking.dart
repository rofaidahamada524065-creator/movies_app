import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:movies_app/Models/movie_model.dart';
import 'package:movies_app/Provider/crad_provider.dart';
import 'package:movies_app/Provider/movie_provider_getalll.dart';
import 'package:movies_app/Screens/add.dart';
import 'package:movies_app/Screens/update.dart';
import 'package:movies_app/Widget/movies_custom.dart';

import 'package:provider/provider.dart';

class Booking extends StatelessWidget {
  final Movies movies;

  const new({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final object = context.read<MovieProviderGetalll>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 14, 105),
        centerTitle: true,
        title: Text(
          "${movies.name}",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),
          MoviesCustom(movie: movies, isclick: false),
          SizedBox(height: 10),
          Center(
            child: Text(
              "Select Your Seats",
              style: TextStyle(fontWeight: .bold, fontSize: 18),
            ),
          ),

          Consumer<MovieProviderGetalll>(
            builder: (context, value, child) {
              final data = value.movieModel?.movies;
              if (data == null) {
                object.GetAll();
                return Center(child: CircularProgressIndicator());
              }
              final movie = data.firstWhere((item) => item.id == movies.id);
              final seats = movie.seats;
              return Expanded(
                child: GridView.builder(
                  itemCount: seats.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final seat = seats[index];
                    return GestureDetector(
                      onTap: () {
                        if (seat.status == "Available") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Add(movie: movie, seat: seat),
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  Update(movie: movie, seat: seat),
                            ),
                          );
                        }
                      },
                      child: SafeArea(
                        child: Container(
                          decoration: BoxDecoration(
                            color: seat.status == "Available"
                                ? Colors.amberAccent
                                : Colors.red,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              seat.seatNumber,
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

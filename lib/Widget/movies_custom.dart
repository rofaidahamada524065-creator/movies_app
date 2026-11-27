import 'package:flutter/material.dart';
import 'package:library_app/Models/movie_model.dart';
import 'package:library_app/Screens/booking.dart';

class MoviesCustom extends StatelessWidget {
  final Movies movie;
  bool isclick = true;

  new({super.key, required this.movie, required this.isclick});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (isclick == true) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Booking(movies: movie)),
          );
        }
      },
      child: Card(
        elevation: 10,
        child: Row(
          children: [
            Container(
              width: 100,
              height: 100,
              child: Image.network(
                movie.poster,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.broken_image, size: 60),
              ),
            ),
            Column(
              crossAxisAlignment: .start,
              mainAxisAlignment: .start,
              children: [
                Text(movie.name, style: TextStyle(fontWeight: .bold)),
                SizedBox(height: 11),
                Row(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    Icon(
                      Icons.event,
                      size: 20,
                      color: isclick ? Colors.black : Colors.brown,
                    ),
                    Text(movie.showDate),
                  ],
                ),
                Row(
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    Icon(
                      Icons.schedule,
                      size: 20,
                      color: isclick ? Colors.black : Colors.brown,
                    ),
                    Text(movie.showTime),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

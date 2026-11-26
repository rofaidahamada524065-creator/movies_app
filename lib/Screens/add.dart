import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:movies_app/Models/movie_model.dart';
import 'package:movies_app/Provider/crad_provider.dart';
import 'package:movies_app/Provider/movie_provider_getalll.dart';
import 'package:provider/provider.dart';

class Add extends StatelessWidget {
  final Movies movie;
  final Seats seat;
  TextEditingController contro = TextEditingController();

  new({super.key, required this.movie, required this.seat});

  @override
  Widget build(BuildContext context) {
    final object = context.read<CradProvider>();
    final objects = context.read<MovieProviderGetalll>();
    String newtext = "";
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 7, 14, 105),
        centerTitle: true,
        title: Text(
          "Booking Details ",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
      ),
      body: Column(
        children: [
          Card(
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
                        Icon(Icons.event, size: 20, color: Colors.black),
                        Text(movie.showDate),
                      ],
                    ),
                    Row(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .start,
                      children: [
                        Icon(Icons.schedule, size: 20, color: Colors.black),
                        Text(movie.showTime),
                      ],
                    ),
                    Row(
                      children: [
                        Text("Seat: "),
                        Text(
                          seat.seatNumber,
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: .bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 50),
          Column(
            crossAxisAlignment: .start,

            children: [
              Text("Enter Your Name", style: TextStyle(fontWeight: .bold)),

              SizedBox(height: 10),
              TextField(
                onChanged: (value) {
                  newtext = value;
                },

                controller: contro,
                decoration: InputDecoration(
                  labelText: "Customer Name",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
          SizedBox(height: 250),
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    objects.GetAll();
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Row(
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.delete, color: Colors.red),
                        Center(child: Text("Cancel")),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              SizedBox(height: 10),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  onPressed: () {
                    object.AddBooking(
                      customername: newtext,
                      movieId: movie.id,
                      seatId: seat.seatId,
                    );

                    objects.GetAll();
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Row(
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .center,
                      children: [
                        Icon(Icons.edit, color: Colors.white),
                        Center(
                          child: Text(
                            "Confitm",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

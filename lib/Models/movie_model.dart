class MovieModel {
  final String message;
  final bool status;
  final List<Movies> movies;

  new({required this.message, required this.status, required this.movies});
  factory MovieModel.fromjson(Map json) {
    final temp = json["data"]
        .map<Movies>(
          (item) => Movies(
            id: item["id"],
            name: item["name"],
            poster: item["poster"],
            showDate: item["showDate"],
            showTime: item["showTime"],
            seats: item["seats"]
                .map<Seats>(
                  (seat) => Seats(
                    seatId: seat["seatId"],
                    bookingId: seat["bookingId"] ?? -1,
                    seatNumber: seat["seatNumber"],
                    status: seat["status"],
                    customerName: seat["customerName"] ?? "",
                  ),
                )
                .toList(),
          ),
        )
        .toList();
    return MovieModel(
      message: json["message"],
      status: json["status"],
      movies: temp,
    );
  }
}

class Movies {
  final int id;
  final String name;
  final String poster;
  final String showDate;
  final String showTime;
  final List<Seats> seats;

  new({
    required this.id,
    required this.name,
    required this.poster,
    required this.showDate,
    required this.showTime,
    required this.seats,
  });
}

class Seats {
  final int seatId;
  final int ?bookingId;
  final String seatNumber;
  final String status;
  final String ?customerName;

  new({
    required this.seatId,
     this.bookingId,
    required this.seatNumber,
    required this.status,
     this.customerName,
  });
}

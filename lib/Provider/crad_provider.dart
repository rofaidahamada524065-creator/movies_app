import 'package:flutter/foundation.dart';
import 'package:library_app/Models/movie_model.dart';
import 'package:library_app/Services/crad_services.dart';

class CradProvider extends ChangeNotifier {
  MovieModel? movieModel;
  Future<void> AddBooking({
    required int movieId,
    required int seatId,
    required String customername,
  }) async {
    await CradServices.PostRequest(
      movieId: movieId,
      seatId: seatId,
      customername: customername,
    );
    notifyListeners();
  }

  Future<void> UpdateBooking({
    required int bookingId,
    required String customername,
  }) async {
    await CradServices.PutRequest(
      bookingId: bookingId,
      customername: customername,
    );
    notifyListeners();
  }

  Future<void> DleateeBooking({required int bookingId}) async {
    await CradServices.DeleteRequest(bookingId: bookingId);
    notifyListeners();
  }
}

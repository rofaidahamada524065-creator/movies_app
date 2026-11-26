import 'package:dio/dio.dart';

class CradServices {
  static Dio dio = Dio();
  static Future<void> PostRequest({
    required int movieId,
    required int seatId,
    required String customername,
  }) async {
    try {
      await dio.post(
        "https://apimovie.runasp.net/api/Bookings",
        data: {
          "movieId": movieId,
          "seatId": seatId,
          "CustomerName": customername,
        },
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }

  static Future<void> PutRequest({
    required int bookingId,
    required String customername,
  }) async {
    try {
      await dio.put(
        "https://apimovie.runasp.net/api/Bookings/$bookingId",
        data: {"customerName": customername},
      );
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }

  static Future<void> DeleteRequest({required int bookingId}) async {
    try {
      print(bookingId);
      Response response = await dio.delete(
        "https://apimovie.runasp.net/api/Bookings/$bookingId",
      );
      print(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }
}

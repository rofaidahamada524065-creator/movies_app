import 'package:dio/dio.dart';
import 'package:library_app/Models/movie_model.dart';


class MovieServicesGetall {
  static Dio dio = Dio();
  static Future<MovieModel> GetAllRequest() async {
    try {
      Response response = await dio.get(
        "https://apimovie.runasp.net/api/Movies",
      );
      return MovieModel.fromjson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (other) {
      throw Exception("Error : ${other.toString()}");
    }
  }


  
}

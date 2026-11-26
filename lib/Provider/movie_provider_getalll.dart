import 'package:flutter/foundation.dart';
import 'package:movies_app/Models/movie_model.dart';
import 'package:movies_app/Services/movie_services_getall.dart';

class MovieProviderGetalll extends ChangeNotifier {
  MovieModel? movieModel;
  Future<void> GetAll() async {
    movieModel = await MovieServicesGetall.GetAllRequest();
    notifyListeners();
  }
}

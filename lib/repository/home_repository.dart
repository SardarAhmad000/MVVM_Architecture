import 'package:mvvm/model/movie_model.dart';

import '../data/network/BaseApiServices.dart';
import '../data/network/NetworkApiService.dart';
import '../res/app_url.dart';

class HomeRepository{

  BaseApiServices apiServices =NetworkApiService();

  Future<MovieListModel> fetchMoviesList() async{

    try{
      dynamic response = await apiServices.getGetApiResponse(AppUrl.movieListEndPoint);
      return response = MovieListModel.fromJson(response);

    } catch(e){
      throw e;
    }
  }

}
import 'package:flutter/cupertino.dart';
import 'package:mvvm/data/response/api_response.dart';
import 'package:mvvm/model/movie_model.dart';
import 'package:mvvm/repository/home_repository.dart';

class HomeViewViewModel with ChangeNotifier{
  final _myrepo = HomeRepository();

  ApiResponse<MovieListModel> moviesList = ApiResponse.loading();

  setMovieList(ApiResponse<MovieListModel> response){
    moviesList = response;
    notifyListeners();
  }

  Future<void> fetchMoviesListApi() async{
    
    setMovieList(ApiResponse.loading());

    _myrepo.fetchMoviesList().then((value){
      setMovieList(ApiResponse.completed(value));

    }).onError((error, stackTrace){
      setMovieList(ApiResponse.error(error.toString()));
    });
  }


}
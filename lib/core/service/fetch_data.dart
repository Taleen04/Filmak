import 'dart:developer';

import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:movies_app/core/resources/api_constants.dart';
import 'package:movies_app/core/service/http_service.dart';
import 'package:movies_app/features/home/data/models/movie_list_model.dart';

class FetchData {
    ValueNotifier<List<MovieList>> movieList = ValueNotifier([]);
  // List<MovieList> movieList = [];
  Future<void> fetchData() async {
    HttpService httpService = HttpService();
    dartz.Either<String, Map<String, dynamic>> movieListResponse =
        await httpService.getData(ApiConstants.movieDetailsEndPoint);

    movieListResponse.fold(
      (l) {
        log("Problem : $Error");
        return [];
      },
      (json) {
        MovieListModel movieListModel = MovieListModel.fromJson(json);
        
       movieList.value=movieListModel.results;
        var movieListResult = movieListModel.results;
        return movieListResult;
        // for (var movie in movieListResult) {
        //   log("poster_path: ${movie.posterPath}, Adult: ${movie.adult}");
        // }
      },
    );
  }
}

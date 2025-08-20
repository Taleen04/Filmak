import 'dart:developer';

import 'package:dartz/dartz.dart' as dartz;
import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/core/resources/api_constants.dart';
import 'package:movies_app/core/service/http_service.dart';
import 'package:movies_app/features/home/data/models/movie_list_model.dart';
import 'package:movies_app/features/home/data/models/movie_videos.dart';


class MovieDetailView extends StatefulWidget {
  const MovieDetailView({super.key, required this.movies});

  final MovieList movies;

  @override
  State<MovieDetailView> createState() => _MovieDetailViewState();
}

class _MovieDetailViewState extends State<MovieDetailView> {
  //final List<MovieVideos> videoList=[];
Future<void> fetchData() async {
    HttpService httpService = HttpService();//singelton
    final videoEndpoint =
    ApiConstants.movieVideosEndPoint.replaceFirst("{movie_id}", widget.movies.id.toString());
    
    dartz.Either<String, Map<String, dynamic>> movieListResponse =
        await httpService.getData(videoEndpoint);
        

    movieListResponse.fold(
      (l) {
        log("Problem: $l");
        return [];
      },
      (json) async {
        MovieVideosModel movieVideosModel = MovieVideosModel.fromJson(json);
        var videos = movieVideosModel.movieVideosResults;

        // if (videos.isNotEmpty) {
        //   String videoKey = videos.first.key;
        //   String youtubeUrl = 'https://www.youtube.com/watch?v=$videoKey';

        //   if (await canLaunchUrl(Uri.parse(youtubeUrl))) {
        //     await launchUrl(Uri.parse(youtubeUrl));
        //   } else {
        //     log("Could not launch video");
        //   }
        // }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
   
    final posterUrl = 'https://image.tmdb.org/t/p/w500${widget.movies.posterPath}';

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 500,
              width: 500,
              child: Stack(
                children: <Widget>[
                  SizedBox(
                    height: 500,
                    width: 500,
                    child: Image.network(posterUrl),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withAlpha(0),
                          Colors.black12,
                          Color.fromARGB(255, 31, 31, 48),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color:AppColors.lightGreenColor
        ),
        child: IconButton(onPressed: ()async {
         await fetchData();
        }, icon: Icon(Icons.play_arrow,size: 50,color: AppColors.whiteColor,)),
      ),
                  ),
                ],
              ),
            ),
            Text(
              widget.movies.title,
              style: TextStyle(
                color: AppColors.whiteColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Text(
              "${widget.movies.releaseDate} ● ${widget.movies.originalLanguage}",
              style: TextStyle(
                color: AppColors.greyColor,
                fontSize: 20,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                widget.movies.overview,
                style: TextStyle(
                  color:AppColors.greyColor,
                  fontSize: 15,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    height: 150,
                    width: 120,

                    decoration: BoxDecoration(
                      color: AppColors.lightGreenColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          "popularity",
                          style: TextStyle(
                            color:AppColors.whiteColor,
                            fontSize: 19,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          widget.movies.popularity.toString(),
                          style: TextStyle(
                            color:AppColors.greyColor,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 150,
                    width: 120,

                    decoration: BoxDecoration(
                      color:AppColors.lightPinkColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        Text(
                          widget.movies.voteAverage.toString(),
                          style: TextStyle(
                            color:AppColors.whiteColor,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "${widget.movies.voteCount} Ratings",
                          style: TextStyle(
                            color: AppColors.greyColor,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

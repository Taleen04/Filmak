import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_colors.dart';
import 'package:movies_app/core/service/fetch_data.dart';
import 'package:movies_app/core/widgets/background_positions_fill_pages.dart';
import 'package:movies_app/features/home/persentation/views/widgets/movie_list.dart';

class MovieView extends StatefulWidget {
  const MovieView({super.key});

  @override
  State<MovieView> createState() => _MovieViewState();
}

class _MovieViewState extends State<MovieView> {
  // List<MovieCertifications> movieCertificatio = [];
  // List<MovieList> movieList = [];
  final fetchData = FetchData();

  @override
  void initState() {
    super.initState();
    fetchData.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainAppColor,

      body: Stack(
        children: [
          LightColorsPosition(
            firstColor: AppColors.lightGreenColor,
            secondColor: AppColors.transparentColor,
            firstValue: -0.8,
            secondValue: 0.8,
          ),
         LightColorsPosition(
            firstColor: AppColors.lightPinkColor,
            secondColor: AppColors.transparentColor,
            firstValue: 0.8,
            secondValue: -0.8,
          ),
          MovieListWidget(),
        ],
      ),
    );
  }
}

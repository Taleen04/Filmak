import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movies_app/core/service/fetch_data.dart';
import 'package:movies_app/features/home/data/models/movie_list_model.dart';
import 'package:movies_app/features/home/persentation/views/movie_detail_view.dart';

class MovieListWidget extends StatefulWidget {
  const MovieListWidget({super.key});

  @override
  State<MovieListWidget> createState() => _MovieListWidgetState();
}

class _MovieListWidgetState extends State<MovieListWidget> {
  
  final fetchData = FetchData();

  @override
  void initState() {
    super.initState();
    fetchData.fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 31, 31, 48),

      body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 80, right: 85, top: 70),
                child: Text(
                  "What Would you \n   like to watch?",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(
                height: 40,
                width: 360,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(
                      color: const Color.fromRGBO(206, 204, 204, 1),
                    ),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.3),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),

                      borderSide: BorderSide.none,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: const Color.fromRGBO(206, 204, 204, 1),
                    ),
                  ),
                ),
              ),
              ValueListenableBuilder<List<MovieList>>(
                valueListenable: fetchData.movieList,
                builder: (context, movieList, _) {
                  return Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 0.7,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: movieList.length,
                      itemBuilder: (context, index) {
                        final movie = movieList[index];
                        final posterUrl =
                            'https://image.tmdb.org/t/p/w500${movie.posterPath}';

                        return GestureDetector(
                          onTap: () {
                           
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MovieDetailView(movies: movie,),
                              ),
                            );
                            log("Done");
                          },
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: NetworkImage(posterUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
    );
  }
}

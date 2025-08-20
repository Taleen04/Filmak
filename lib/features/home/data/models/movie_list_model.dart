class MovieList {
  final bool adult;
  final String backdropPath;
  final List<int> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final String releaseDate;
  final String title;
  final double voteAverage;
  final int voteCount;

  MovieList({
    required this.adult,
    required this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    required this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.voteAverage,
    required this.voteCount,
  });

  factory MovieList.fromJson(Map<String, dynamic> json) {
    return MovieList(
      adult: json["adult"]??false,
      backdropPath: json["backdrop_path"]??'',
      genreIds: List<int>.from(json["genre_ids"] ?? []),
      id: json["id"]??0,
      originalLanguage: json["original_language"]??'',
      originalTitle: json["original_title"]??'',
      overview: json["overview"]??'',
      popularity: (json["popularity"] ?? 0).toDouble(),
      releaseDate: json["release_date"]??'',
      title: json["title"]??'',
      voteAverage: (json["vote_average"] ?? 0).toDouble(),
      voteCount: json["vote_count"]??0,
      posterPath: json["poster_path"]??'',
    );
  }
}

class MovieListModel{
  final int page;
  final List<MovieList> results;

  MovieListModel({required this.page, required this.results}); 

  factory MovieListModel.fromJson(Map<String, dynamic> json) {
    return MovieListModel(
      page: json["page"] ?? 1,
      results: (json["results"] as List<dynamic>)
          .map((item) => MovieList.fromJson(item))
          .toList(),
    );
  }
}
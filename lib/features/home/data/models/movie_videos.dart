class MovieVideos {
  final String name;
  final String key;

  MovieVideos({required this.name,required this.key});
  
  factory MovieVideos.fromJson(json){
  return MovieVideos(name: json['name']??'',key: json['key']);
  }
}


class MovieVideosModel{
  final int id;
  final List<MovieVideos> movieVideosResults;

  MovieVideosModel({required this.id, required this.movieVideosResults});
  factory MovieVideosModel.fromJson(Map<String, dynamic> json) {
    return MovieVideosModel(
      id: json["id"] ?? 1,
      movieVideosResults: (json["results"] as List<dynamic>)
          .map((item) => MovieVideos.fromJson(item))
          .toList(),
    );
  }
}

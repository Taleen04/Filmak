// class MovieCertificationsModel {
//   late final List<dynamic> listAU;
//   late final List<BGModel> listBG;
//   late final List<dynamic> listBR;

//   MovieCertificationsModel({
//     required this.listAU,
//     required this.listBG,
//     required this.listBR,
//   });

//   factory MovieCertificationsModel.fromJson(Map<String, dynamic> movieCart) {
//     return MovieCertificationsModel(
//       listAU: movieCart['certifications']['AU'],
//       listBG: (movieCart['certifications']['BG'] as List).map((e)=>BGModel.fromJson(e)).toList(),
//       listBR: movieCart['certifications']['BR'],
//     );
//   }

//   @override
//   String toString() => 'MovieCertificationsModel(listAU: $listAU, listBG: $listBG, listBR: $listBR)';
// }

// class BGModel{
//   final String certification;
//    final String meaning;
//    final int order;

//   BGModel({required this.certification, required this.meaning, required this.order});
//   factory BGModel.fromJson(Map<String,dynamic> bgData){
//     return BGModel(certification: bgData['certification'], meaning: bgData['meaning'], order: bgData['order']);
//   }

// }
class MovieCertifications {
  final String certification;
  final String meaning;
  final int order;

  MovieCertifications({
    required this.certification,
    required this.meaning,
    required this.order,
  });

  factory MovieCertifications.fromJson(Map<String, dynamic> json) {
    return MovieCertifications(
      certification: json['certification'] ?? '',
      meaning: json['meaning'] ?? '',
      order: json['order'] ?? 0,
    );
  }
}

class MovieCertificationsModel {
  late final Map<String, List<MovieCertifications>> movieCertification;
  MovieCertificationsModel({required this.movieCertification});

  factory MovieCertificationsModel.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic> certificationsJson = json['certifications'];
    final Map<String, List<MovieCertifications>> parsed = {};

    certificationsJson.forEach((countryCode, certList) {
      parsed[countryCode] =
          (certList as List)
              .map((item) => MovieCertifications.fromJson(item))
              .toList();
    });

    return MovieCertificationsModel(movieCertification: parsed);
  }
}


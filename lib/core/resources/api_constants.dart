class ApiConstants {
  ApiConstants._();
  static const String _baseUrl="https://api.themoviedb.org";
  static const String _apiV="$_baseUrl/3";

  static const String movieCertificationsEndPoint="$_apiV/certification/movie/list"; //1

  static const String movieDetailsEndPoint="$_apiV/discover/movie"; //2

  static const String movieVideosEndPoint="$_apiV/movie/{movie_id}/videos";//3

  static const String _giminiBaseUrl="https://generativelanguage.googleapis.com"; //4
  static const String _giminiApiV="$_giminiBaseUrl/v1beta";
  static const String _giminiV="$_giminiApiV/models/gemini-2.0-flash";
  static const String giminiEndPoint="$_giminiV:generateContent"; 





}

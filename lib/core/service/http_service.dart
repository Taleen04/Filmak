import 'dart:convert';
import 'dart:math';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:movies_app/core/service/secure_storage_service.dart';

class HttpService {
  final SecureStorageService _storage = SecureStorageService();
  HttpService._internal();
  final Map<String, String> header = {
    "Authorization":
        "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI2ZTkyMjAwNmE3NTdjZGEwY2NjN2FlYTlmZDRiZjkwOSIsIm5iZiI6MTc1MTcyNDM2NS45Niwic3ViIjoiNjg2OTMxNGQ5OWUzYWFiNGYxNTFkNjYwIiwic2NvcGVzIjpbImFwaV9yZWFkIl0sInZlcnNpb24iOjF9.6XJLeypHQyej0eQaEExKbM4f06c0Zkd-5TSQ04BMqyg",
  };
  Future<Map<String, String>> chatBotHeader() async { //using secure storage
    final apiKey = await _storage.getApiKey() ?? '';
    return {"Content-Type": "application/json", "X-goog-api-key": apiKey};
  }

  static HttpService? _instance;
  factory HttpService() {
    _instance ??= HttpService._internal();
    return _instance!;
  }
  Future<Either<String, Map<String, dynamic>>> getData(String endPoint) async {
    http.Response response = await http.get(
      Uri.parse(endPoint),
      headers: header,
    );
    if (response.statusCode == 200) {
      return Right(jsonDecode(response.body));
    } else {
      return left("Something wrong");
    }
  }

  Future<Either<String, Map<String, dynamic>>> chatBot(
    String endPoint,
    String userInput,
  ) async {
    final body = jsonEncode({
      "contents": [
        {
          "parts": [
            {"text": userInput},
          ],
        },
      ],
    });
    http.Response response = await http.post(
      Uri.parse(endPoint),
      headers: await chatBotHeader(),
      body: body,
    );
    if (response.statusCode == 200) {
      return Right(jsonDecode(response.body));
    } else {
      return Left("Something wrong: $e");
    }
  }
}

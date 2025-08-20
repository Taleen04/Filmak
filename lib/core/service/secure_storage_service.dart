

import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  static const _apiKey="chat_api_key";
  final FlutterSecureStorage _storage=FlutterSecureStorage();

  Future<void> saveApiKey(String key)async{
  await  _storage.write(key: _apiKey, value: key);
    log("API Key saved securely");
  }

Future<String?> getApiKey(){
  return _storage.read(key: _apiKey);
}
Future<void> deleteApiKey() async {
    await _storage.delete(key: _apiKey);
    log('API Key deleted');
  }

}
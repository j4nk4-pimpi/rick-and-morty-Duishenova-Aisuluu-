import 'package:dio/dio.dart';
import '../../domain/entities/character.dart';

class CharacterApi {
  CharacterApi()
      : _dio = Dio(BaseOptions(
          baseUrl: 'https://rickandmortyapi.com/api',
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ));

  final Dio _dio;

  Future<List<Character>> fetchCharacters() async {
    final response = await _dio.get('/character');
    final results = response.data['results'] as List<dynamic>;
    return results
        .map((item) => Character.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

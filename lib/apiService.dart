import 'dart:convert';
import 'package:http/http.dart' as http;
import '../movie.dart';

class ApiService {

  Future<List<Movie>> getMovies() async {

    final response = await http.get(
      Uri.parse('https://ghibliapi.vercel.app/films'),
    );

    if (response.statusCode == 200) {

      final List<dynamic> data =
      json.decode(response.body);

      return data.map((json) => Movie.fromJson(json)).toList();

    } else {
      throw Exception("Erreur de chargement des films");
    }
  }
}
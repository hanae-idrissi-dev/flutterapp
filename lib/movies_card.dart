import 'package:flutter/material.dart';
import '../apiService.dart';
import '../movie.dart';
import '../movie_card.dart';
import '../menuDrawer.dart';

class MoviesScreen extends StatefulWidget {

  final String nom;
  final String email;

  const MoviesScreen({
    super.key,
    required this.nom,
    required this.email,
  });

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {

  final ApiService apiService = ApiService();

  List<Movie> movies = [];

  bool isLoading = true;

  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  Future<void> fetchMovies() async {

    try {

      final data = await apiService.getMovies();

      setState(() {
        movies = data;
        isLoading = false;
      });

    } catch (e) {

      setState(() {
        errorMessage = "Erreur de chargement";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Ghibli Movies 🎬"),
        backgroundColor: Colors.blueGrey,
      ),

      drawer: MenuDrawer(
        nom: widget.nom,
        email: widget.email,
      ),

      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )

          : errorMessage != null
          ? Center(child: Text(errorMessage!))

          : GridView.builder(

        padding: const EdgeInsets.all(10),

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.65,
        ),

        itemCount: movies.length,

        itemBuilder: (context, index) {

          return MovieCard(
            movie: movies[index],
          );
        },
      ),
    );
  }
}
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../task.dart';

class StockageService {

  static const String _cleTaches = 'taches';

  // Sauvegarder les tâches
  Future<void> sauvegarderTaches(List<Task> taches) async {

    final prefs = await SharedPreferences.getInstance();

    final List<String> listeJson = taches.map((tache) {
      return jsonEncode({
        'titre': tache.titre,
        'estTerminee': tache.estTerminee,
      });
    }).toList();

    await prefs.setStringList(_cleTaches, listeJson);
  }

  // Charger les tâches
  Future<List<Task>> chargerTaches() async {

    final prefs = await SharedPreferences.getInstance();

    final List<String> listeJson =
        prefs.getStringList(_cleTaches) ?? [];

    return listeJson.map((element) {

      final Map<String, dynamic> data = jsonDecode(element);

      return Task(
        titre: data['titre'],
        estTerminee: data['estTerminee'],
      );

    }).toList();
  }
}
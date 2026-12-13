import 'package:flutter/material.dart';

import '../task.dart';
import '../stockage_service.dart';
import '../task_tile.dart';
import '../menuDrawer.dart';

class TodoPage extends StatefulWidget {

  final String nom;
  final String email;

  const TodoPage({
    super.key,
    required this.nom,
    required this.email,
  });

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  final StockageService _stockage = StockageService();

  final TextEditingController _controller =
  TextEditingController();

  List<Task> _taches = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _chargerTaches();
  }

  // Charger les tâches
  Future<void> _chargerTaches() async {

    final taches = await _stockage.chargerTaches();

    setState(() {
      _taches = taches;
      _isLoading = false;
    });
  }

  // Ajouter une tâche
  void _ajouterTache() {

    final texte = _controller.text.trim();

    if (texte.isEmpty) return;

    setState(() {
      _taches.add(
        Task(titre: texte),
      );
    });

    _controller.clear();

    _stockage.sauvegarderTaches(_taches);
  }

  // Supprimer une tâche
  void _supprimerTache(int index) {

    setState(() {
      _taches.removeAt(index);
    });

    _stockage.sauvegarderTaches(_taches);
  }

  // Modifier l'état d'une tâche
  void _modifierTache(int index, bool? valeur) {

    setState(() {
      _taches[index].estTerminee = valeur ?? false;
    });

    _stockage.sauvegarderTaches(_taches);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Ma To-Do List'),
      ),

      drawer: MenuDrawer(
        nom: widget.nom,
        email: widget.email,
      ),

      body: Column(
        children: [

          // Zone de saisie
          Padding(
            padding: const EdgeInsets.all(12),

            child: Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nouvelle tâche',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _ajouterTache(),
                  ),
                ),

                const SizedBox(width: 8),

                ElevatedButton(
                  onPressed: _ajouterTache,
                  child: const Text('Ajouter'),
                ),

              ],
            ),
          ),

          // Liste des tâches
          Expanded(
            child: _isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : _taches.isEmpty
                ? const Center(
              child: Text('Aucune tâche pour le moment'),
            )
                : ListView.builder(

              itemCount: _taches.length,

              itemBuilder: (context, index) {

                return TaskTile(
                  task: _taches[index],

                  onSupprimer: () {
                    _supprimerTache(index);
                  },

                  onChanged: (valeur) {
                    _modifierTache(index, valeur);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
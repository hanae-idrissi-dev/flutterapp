import 'package:flutter/material.dart';
import '../menuDrawer.dart';

class HomePage extends StatelessWidget {

  final String nom;
  final String email;

  const HomePage({
    super.key,
    required this.nom,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blueGrey,
      ),

      drawer: MenuDrawer(
        nom: nom,
        email: email,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueGrey,
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Bienvenue $nom !',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Bienvenue dans votre application',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Ouvrez le menu pour choisir une page.',
              style: TextStyle(fontSize: 15),
            ),

          ],
        ),
      ),
    );
  }
}
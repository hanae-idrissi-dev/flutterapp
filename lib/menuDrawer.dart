import 'package:flutter/material.dart';
import '../movies_card.dart';
import '../todo_page.dart';

class MenuDrawer extends StatelessWidget {
  final String nom;
  final String email;

  const MenuDrawer({
    super.key,
    required this.nom,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [

          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.black,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 45,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  nom,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  email,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.movie),
            title: const Text('Movies'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MoviesScreen(
                    nom: nom,
                    email: email,
                  ),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.pending_actions),
            title: const Text('TodoList'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TodoPage(
                    nom: nom,
                    email: email,
                  ),
                ),
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              Navigator.popUntil(
                context,
                    (route) => route.isFirst,
              );
            },
          ),
        ],
      ),
    );
  }
}
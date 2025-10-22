import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'loginpage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Trips"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),
          Center(
            child: Text(
              "Welcome, ${user?.email ?? 'Traveler'}!",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
          ),
          const SizedBox(height: 30),
          Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.blue),
              title: const Text("Paris, France"),
              subtitle: const Text("April 15 - April 22"),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 3,
            child: ListTile(
              leading: const Icon(Icons.location_on, color: Colors.blue),
              title: const Text("Tokyo, Japan"),
              subtitle: const Text("May 1 - May 8"),
              trailing: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                onPressed: () {},
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Add Trip feature coming soon!")),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

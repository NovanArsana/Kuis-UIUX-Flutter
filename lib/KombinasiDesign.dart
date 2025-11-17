// ...existing code...
import 'package:flutter/material.dart';

class KombinasiDesign extends StatelessWidget {
  const KombinasiDesign({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kombinasi Design')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 1,
                padding: const EdgeInsets.all(12.0),
                children: const [
                  CategoryItem(icon: Icons.home, label: "Home"),
                  CategoryItem(icon: Icons.person, label: "Profil"),
                  CategoryItem(icon: Icons.settings, label: "Setting"),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Card(
                elevation: 3,
                margin: const EdgeInsets.all(16.0),
                child: const Center(
                  child: Text(
                    "Informasi Pengguna",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: ListView(
                padding: const EdgeInsets.all(8.0),
                children: const [
                  ListTile(
                    leading: Icon(Icons.history),
                    title: Text("Login Terakhir"),
                    subtitle: Text("Hari ini, 12:00"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const CategoryItem({Key? key, required this.icon, required this.label})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: InkWell(
        onTap: () {},
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 32),
              const SizedBox(height: 8),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
// ...existing code...
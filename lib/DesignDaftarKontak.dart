import 'package:flutter/material.dart';

class DesignDaftarKontak extends StatelessWidget {
  const DesignDaftarKontak({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: const Text("Novan Arsana"),
        subtitle: const Text("0812-3456-7890"),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10,
              height: 10,
              margin: const EdgeInsets.only(right: 8),
              decoration: const BoxDecoration(
                color: Colors.green, // status online
                shape: BoxShape.circle,
              ),
            ),
            IconButton(
              icon: const Icon(Icons.call),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Memanggil Novan...")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
// ...existing code...
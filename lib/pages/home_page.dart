import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../data/matkul.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KampusKu')),
      body: ListView.builder(
        itemCount: daftarMatkul.length,
        itemBuilder: (context, i) {
          final mk = daftarMatkul[i];
          return ListTile(
            title: Text(mk.nama),
            subtitle: Text(mk.kode),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.detail, arguments: mk);
            },
          );
        },
      ),
    );
  }
}

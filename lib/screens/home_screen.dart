import 'package:flutter/material.dart';
import '../data/gunung_data.dart';
import '../data/bukit_data.dart';
import 'detail_screen.dart';
import 'bukit_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Wisata Alam Jawa Barat'),
          backgroundColor: Colors.green[700],
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white60,
            indicatorColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.terrain), text: 'Gunung'),
              Tab(icon: Icon(Icons.landscape), text: 'Bukit'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ── Tab Gunung ──
            ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarGunung.length,
              itemBuilder: (context, index) {
                final gunung = daftarGunung[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        gunung.imagePath,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const SizedBox(
                            width: 60,
                            height: 60,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.terrain, size: 40, color: Colors.green),
                      ),
                    ),
                    title: Text(
                      gunung.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${gunung.lokasi} • ${gunung.ketinggian} mdpl'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailScreen(gunung: gunung),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            // ── Tab Bukit ──
            ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarBukit.length,
              itemBuilder: (context, index) {
                final bukit = daftarBukit[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        bukit.imagePath,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const SizedBox(
                            width: 60,
                            height: 60,
                            child: Center(child: CircularProgressIndicator()),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.landscape, size: 40, color: Colors.green),
                      ),
                    ),
                    title: Text(
                      bukit.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${bukit.lokasi} • ${bukit.ketinggian} mdpl'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BukitDetailScreen(bukit: bukit),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../widgets/task_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Map<String, dynamic>> tasks = [
    {"title": "Tugas Kelompok", "category": "Kelompok", "done": false},
    {"title": "Mengerjakan Laporan", "category": "Individu", "done": true},
  ];

  void _addTaskDialog() {
    final TextEditingController titleCtrl = TextEditingController();
    String category = "Individu";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tambah Tugas"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(
                labelText: "Judul Tugas",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            DropdownButtonFormField<String>(
              value: category,
              items: const [
                DropdownMenuItem(value: "Individu", child: Text("Individu")),
                DropdownMenuItem(value: "Kelompok", child: Text("Kelompok")),
              ],
              onChanged: (val) => category = val ?? "Individu",
              decoration: const InputDecoration(
                labelText: "Kategori",
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                setState(() {
                  tasks.add({
                    "title": titleCtrl.text,
                    "category": category,
                    "done": false,
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Tambah"),
          ),
        ],
      ),
    );
  }

  void _logout() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _deleteCompletedTasks() {
    setState(() {
      tasks.removeWhere((t) => t["done"] == true);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Tugas selesai berhasil dihapus")),
    );
  }

  Widget _buildStatCard(String label, int value, Color color) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: 100,
        child: Column(
          children: [
            Text(
              value.toString(),
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: color),
            ),
            Text(label, style: TextStyle(color: Colors.grey[700])),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final username =
        ModalRoute.of(context)!.settings.arguments as String? ?? "User";

    int total = tasks.length;
    int selesai = tasks.where((t) => t["done"]).length;
    int belum = total - selesai;

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text("Dashboard"),
        actions: [
          // 🔹 Tombol Profil
          IconButton(
            icon: const Icon(Icons.account_circle),
            tooltip: "Profil",
            onPressed: () {
              Navigator.pushNamed(context, '/profile', arguments: username);
            },
          ),
          // 🔹 Tombol Hapus Tugas
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: "Hapus semua tugas selesai",
            onPressed: selesai > 0 ? _deleteCompletedTasks : null,
          ),
          // 🔹 Tombol Logout
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        children: [
          // Greeting pakai username dari login
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.teal,
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              "Hello, $username 👋",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle:
                const Text("Tetap semangat menyelesaikan tugas hari ini!"),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard("Total", total, Colors.blue),
              _buildStatCard("Selesai", selesai, Colors.green),
              _buildStatCard("Belum", belum, Colors.red),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text("Belum ada tugas.\nTekan + untuk menambahkan.",
                        textAlign: TextAlign.center))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: tasks.length,
                    itemBuilder: (context, i) {
                      final t = tasks[i];
                      return TaskCard(
                        title: t["title"],
                        category: t["category"],
                        done: t["done"],
                        onToggle: (val) {
                          setState(() {
                            tasks[i]["done"] = val;
                          });
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTaskDialog,
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, size: 30),
      ),
    );
  }
}

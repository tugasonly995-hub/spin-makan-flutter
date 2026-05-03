import 'package:flutter/material.dart';
import 'data_menu.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final controller = TextEditingController();

  void tambah() {
    if (controller.text.isNotEmpty) {
      setState(() {
        menuMakanan.add(controller.text);
      });
      controller.clear();
    }
  }

  void edit(int i) {
    controller.text = menuMakanan[i];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Menu"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                menuMakanan[i] = controller.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Tambah menu",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: tambah,
                  child: const Text("Tambah"),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: menuMakanan.length,
              itemBuilder: (_, i) {
                return Card(
                  child: ListTile(
                    title: Text(menuMakanan[i]),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => edit(i),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

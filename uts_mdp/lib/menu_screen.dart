import 'package:flutter/material.dart';
import 'data_menu.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final TextEditingController controller = TextEditingController();

  void tambahMenu() {
    if (controller.text.isNotEmpty) {
      setState(() {
        menuMakanan.add(controller.text);
      });
      controller.clear();
    }
  }

  void editMenu(int index) {
    controller.text = menuMakanan[index];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Menu"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Masukkan nama menu",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  menuMakanan[index] = controller.text;
                });
                controller.clear();
                Navigator.pop(context);
              },
              child: const Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Menu"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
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
                  onPressed: tambahMenu,
                  child: const Text("Tambah"),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: menuMakanan.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  child: ListTile(
                    title: Text(
                      menuMakanan[index],
                      style: const TextStyle(fontSize: 18),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () => editMenu(index),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(
            width: 170,
            height: 45,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Kembali"),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
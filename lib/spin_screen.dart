import 'package:flutter/material.dart';
import 'dart:math';
import 'menu_screen.dart';
import 'data_menu.dart';

class SpinScreen extends StatefulWidget {
  const SpinScreen({super.key});

  @override
  State<SpinScreen> createState() => _SpinScreenState();
}

class _SpinScreenState extends State<SpinScreen> {
  String hasil = "Tekan Spin untuk mulai";

  void spin() {
    setState(() {
      hasil = menuMakanan[Random().nextInt(menuMakanan.length)];
    });
  }

  Widget tombol(String text, VoidCallback onTap, IconData icon) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(text),
        onPressed: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Spin Makanan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                hasil,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: spin,
              child: const Text(
                "SPIN",
                style: TextStyle(fontSize: 22),
              ),
            ),
            const SizedBox(height: 20),
            tombol("Menu", () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MenuScreen()),
              );
            }, Icons.menu),
            const SizedBox(height: 10),
            tombol("Kembali", () {
              Navigator.pop(context);
            }, Icons.arrow_back),
          ],
        ),
      ),
    );
  }
}

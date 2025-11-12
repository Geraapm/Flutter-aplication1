import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // Widget para crear las cajas verticales azules
  Widget _buildVerticalBox(String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      height: 90,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // Widget para crear las cajas horizontales
  Widget _buildHorizontalBox(String title, Color color) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      height: 120,
      width: 150,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Colores definidos
    const Color darkBlue = Color(0xFF192A56);
    const Color mediumBlue = Color(0xFF2C3E50);
    const Color lightBlue = Color(0xFF4C6B9F);
    const Color redBox = Color(0xFFE74C3C);
    const Color pinkBox = Color(0xFFE84393);
    const Color purpleBox = Color(0xFF9B59B6);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 🔹 Cajas verticales
            const Text(
              "Cajas Verticales (scroll independiente)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              height: 250,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    _buildVerticalBox('Vertical Box 1', darkBlue),
                    _buildVerticalBox('Vertical Box 2', mediumBlue),
                    _buildVerticalBox('Vertical Box 3', lightBlue),
                    _buildVerticalBox('Vertical Box 4', darkBlue),
                    _buildVerticalBox('Vertical Box 5', mediumBlue),
                    _buildVerticalBox('Vertical Box 6', lightBlue),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // 🔹 Cajas horizontales
            const Text(
              "Cajas Horizontales (scroll lateral)",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Container(
              height: 150,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildHorizontalBox('Box 1', redBox),
                  _buildHorizontalBox('Box 2', pinkBox),
                  _buildHorizontalBox('Box 3', purpleBox),
                  _buildHorizontalBox('Box 4', Colors.orange),
                  _buildHorizontalBox('Box 5', Colors.green),
                  _buildHorizontalBox('Box 6', Colors.blue),
                  _buildHorizontalBox('Box 7', Colors.teal), // 🆕 nueva caja
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

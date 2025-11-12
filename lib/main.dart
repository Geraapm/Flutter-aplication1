import 'package:flutter/material.dart';
import 'pag_profile.dart'; 
import 'pag_settings.dart'; // Importamos la nueva página de configuración

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definición de colores
    final Color topRed = const Color.fromARGB(134, 148, 61, 185);
    final Color bgLight = const Color(0xFFFBF2F1);
    final Color bottomBar = const Color(0xFFF6E8E6);
    final Color buttonBg = const Color(0xFFFFF0EE);
    final Color iconTint = const Color(0xFF8A5A52);

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: topRed,
        elevation: 0,
        title: const Text(
          'Main Page',
          style: TextStyle(fontSize: 20),
        ),
      ),
      body: const SafeArea(
        child: Center(
          child: Text(
            'Welcome to the Main Page!',
            style: TextStyle(
              fontSize: 20,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
      bottomNavigationBar: Container(
        color: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: bottomBar,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Settings Button -> NAVEGACIÓN A SettingsPage
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const SettingsPage()), // Navega a la nueva página
                      );
                    },
                    icon: Icon(Icons.settings, color: iconTint),
                    label: const Text('Settings'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonBg,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 12),
                      shape: const StadiumBorder(),
                      foregroundColor: Colors.black87,
                    ),
                  ),

                  // Profile Button
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const ProfilePage()),
                      );
                    },
                    icon: Icon(Icons.person, color: iconTint),
                    label: const Text('Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonBg,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 12),
                      shape: const StadiumBorder(),
                      foregroundColor: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
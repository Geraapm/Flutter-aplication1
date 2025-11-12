import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.deepPurple,
        // Agrego un botón de "Atrás" para volver a la MainPage
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 30),

              // Sección de Imagen de Perfil
              ClipOval(
                child: Image.asset(
                  'assets/images/kitcat.jpg',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),
              
              // Información de Usuario
              const Text('User Gera', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text('gerapm.email@example.com', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 30),

              // 1. Fila de botones B (largo) y W (circular)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Botón B (Largo/Flexible)
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          minimumSize: const Size.fromHeight(50), // Alto de 50
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10), 
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                        ),
                        child: const Text('B', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                    
                    const SizedBox(width: 10), // Espacio entre B y W

                    // Botón W (Circular)
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          padding: EdgeInsets.zero, // Elimina el padding interno del botón
                          shape: const CircleBorder(), // Hace el botón circular
                          elevation: 0,
                        ),
                        child: const Text('W', style: TextStyle(color: Colors.black, fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20), // Espacio entre la Row y el Wrap

              // 2. Otros botones (G y RED...) en un Wrap
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      minimumSize: const Size(120, 50),
                    ),
                    child: const Text('G'),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      minimumSize: const Size(120, 50),
                    ),
                    child: const Text('RED...'),
                  ),
                ],
              ),
              const SizedBox(height: 30), // Espacio final
            ],
          ),
        ),
      ),
    );
  }
}
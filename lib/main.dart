import 'package:flutter/material.dart';

void main() {
  runApp(const PerfilApp());
}

class PerfilApp extends StatelessWidget {
  const PerfilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const PerfilUsuario(),
    );
  }
}

class PerfilUsuario extends StatelessWidget {
  const PerfilUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil de Juan Pérez"),
        backgroundColor: Colors.blueAccent,
        leading: const Icon(Icons.person),
        actions: const [
          Icon(Icons.settings),
        ],
      ),

      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16),
            children: [

              // Imagen de perfil
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage("assets/perfil.jpg"),
                      fit: BoxFit.cover,
                    ),
                    border: Border.all(color: Colors.blueAccent, width: 3),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Información del usuario
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Diego Riaño",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Desarrollador Flutter | Apasionado por UI/UX",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Íconos de redes sociales
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.facebook, size: 35, color: Colors.blue),
                  SizedBox(width: 25),
                  Icon(Icons.email, size: 35, color: Colors.red),
                  SizedBox(width: 25),
                  Icon(Icons.phone, size: 35, color: Colors.green),
                ],
              ),

              const SizedBox(height: 25),

              // Lista de habilidades
              const Text(
                "Habilidades:",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),

              const SizedBox(height: 10),

              Column(
                children: [
                  ElevatedButton(
                    onPressed: () => print("Programación seleccionada"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text("Programación"),
                  ),
                  ElevatedButton(
                    onPressed: () => print("Diseño Gráfico seleccionado"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text("Diseño Gráfico"),
                  ),
                  ElevatedButton(
                    onPressed: () => print("UI/UX seleccionado"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text("UI/UX"),
                  ),
                  ElevatedButton(
                    onPressed: () => print("Bases de Datos seleccionado"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text("Bases de Datos"),
                  ),
                  ElevatedButton(
                    onPressed: () => print("Ciberseguridad seleccionada"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    child: const Text("Ciberseguridad"),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // GridView de proyectos
              const Text(
                "Proyectos:",
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 22
                ),
              ),

              const SizedBox(height: 12),

              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children: const [
                  Image(image: AssetImage("assets/proyecto1.jpg")),
                  Image(image: AssetImage("assets/proyecto2.jpg")),
                  Image(image: AssetImage("assets/proyecto3.jpg")),
                  Image(image: AssetImage("assets/proyecto4.jpg")),
                  Image(image: AssetImage("assets/proyecto5.jpg")),
                  Image(image: AssetImage("assets/proyecto6.jpg")),
                ],
              ),
            ],
          ),

          // Botón superpuesto
          Positioned(
            bottom: 30,
            right: 20,
            child: ElevatedButton(
              onPressed: () => print("Botón flotante presionado"),
              child: const Text("Extra"),
            ),
          ),

          // Versión 1.0
          const Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "Versión 1.0",
                style: TextStyle(color: Colors.black45),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hoja de Vida',
      home: Base(),
    );
  }
}

class Base extends StatefulWidget {
  const Base({super.key});

  @override
  State<Base> createState() => _BaseState();
}

class _BaseState extends State<Base> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hoja de Vida"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),

          child: Column(
            children: [

              // FOTO
             CircleAvatar(
                      radius: 70,
                         backgroundImage: AssetImage("assets/mifoto.jpeg"),
              ),

              const SizedBox(height: 15),

              const Text(
                "Juan Pablo Castro",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const Text(
                "Ingeniería de Sistemas",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // INFORMACION PERSONAL
              Card(
                color: Colors.cyan,
                child: ListTile(
                  title: const Text("Información Personal"),
                  leading: const Icon(Icons.person),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),

                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (r) {
                        return Scaffold(
                          appBar: AppBar(
                            title: const Text("Información Personal"),
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),

                          body: const Padding(
                            padding: EdgeInsets.all(20),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [

                                Text(
                                  "Nombre:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                Text("Juan Pablo Castro"),

                                SizedBox(height: 15),

                                Text(
                                  "Correo:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                Text("juan@gmail.com"),

                                SizedBox(height: 15),

                                Text(
                                  "Teléfono:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                Text("+57 3000000000"),

                                SizedBox(height: 15),

                                Text(
                                  "Perfil Profesional:",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                Text(
                                  "Estudiante de Ingeniería de Sistemas apasionado por el desarrollo de software, diseño gráfico y tecnologías modernas.",
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // ESTUDIOS
              Card(
                color: Colors.blue[200],
                child: ListTile(
                  title: const Text("Estudios Realizados"),
                  leading: const Icon(Icons.school),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),

                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (r) {
                        return Scaffold(
                          appBar: AppBar(
                            title: const Text("Estudios Realizados"),
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                          ),

                          body: ListView.builder(
                            itemCount: estudios.length,

                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  estudios[index]["titulo"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                subtitle: Text(
                                  estudios[index]["descripcion"],
                                ),

                                trailing: Text(
                                  estudios[index]["fecha"],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // EXPERIENCIA
              Card(
                color: Colors.purple[200],
                child: ListTile(
                  title: const Text("Experiencia Laboral"),
                  leading: const Icon(Icons.work),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),

                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (r) {
                        return Scaffold(
                          appBar: AppBar(
                            title: const Text("Experiencia Laboral"),
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                          ),

                          body: ListView.builder(
                            itemCount: experiencias.length,

                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  experiencias[index]["puesto"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                subtitle: Text(
                                  experiencias[index]["empresa"],
                                ),

                                trailing: Text(
                                  experiencias[index]["fechaInicio"],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // REFERENCIAS
              Card(
                color: Colors.redAccent[100],
                child: ListTile(
                  title: const Text("Referencias"),
                  leading: const Icon(Icons.people),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),

                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (r) {
                        return Scaffold(
                          appBar: AppBar(
                            title: const Text("Referencias"),
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),

                          body: ListView.builder(
                            itemCount: referencias.length,

                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  referencias[index]["nombre"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                subtitle: Text(
                                  referencias[index]["cargo"],
                                ),

                                trailing: Text(
                                  referencias[index]["telefono"],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              // ACERCA DE
              Card(
                color: Colors.orange,
                child: ListTile(
                  title: const Text("Acerca de"),
                  leading: const Icon(Icons.code),
                  trailing: const Icon(Icons.arrow_forward_ios_outlined),

                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,

                      builder: (r) {
                        return Scaffold(
                          appBar: AppBar(
                            title: const Text("Programadores"),
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                          ),

                          body: ListView.builder(
                            itemCount: programadores.length,

                            itemBuilder: (context, index) {
                              return ListTile(
                                title: Text(
                                  programadores[index]["nombre"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                subtitle: Text(
                                  programadores[index]["especialidad"],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<Map<String, dynamic>> estudios = [
  {
    'titulo': 'Flutter',
    'fecha': '2025',
    'descripcion': 'Desarrollo de aplicaciones móviles.',
  },

  {
    'titulo': 'HTML y CSS',
    'fecha': '2024',
    'descripcion': 'Diseño y desarrollo web.',
  },
];

final List<Map<String, dynamic>> experiencias = [
  {
    'puesto': 'Diseñador Gráfico',
    'empresa': 'Freelance',
    'fechaInicio': '2023',
  },

  {
    'puesto': 'Asesor Merca Fruver',
    'empresa': 'Merca Fruver',
    'fechaInicio': '2024',
  },
];

final List<Map<String, dynamic>> referencias = [
  {
    'nombre': 'Carlos Gómez',
    'cargo': 'Ingeniero',
    'telefono': '3000000000',
  },

  {
    'nombre': 'Ana Torres',
    'cargo': 'Diseñadora',
    'telefono': '3111111111',
  },
];

final List<Map<String, dynamic>> programadores = [
  {
    'nombre': 'Juan Pablo Castro',
    'especialidad': 'Flutter Developer',
  },
];
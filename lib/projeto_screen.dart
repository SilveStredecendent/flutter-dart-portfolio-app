import 'package:flutter/material.dart';
import 'detalhes_projetos_screen.dart';

class ProjetoScreen extends StatelessWidget {
  const ProjetoScreen({super.key});

  final List<Map<String, String>> meusProjetos = const [
    {"titulo": "App de Delivery", "techs": "Flutter, Dart, Firebase"},
    {"titulo": "App de Estoque", "techs": "Flutter, Dart, Firebase"},
    {"titulo": "App de Vendas", "techs": "Flutter, Dart, Firebase"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Meus Projetos"),
      ),
      body: ListView.builder(
        itemCount: meusProjetos.length,
        itemBuilder: (context, index) {
          final projeto = meusProjetos[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(
                Icons.rocket_launch,
                color: Color.fromARGB(255, 255, 0, 0),
              ),
              title: Text(projeto["titulo"]!),
              subtitle: Text(projeto["techs"]!),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetalhesProjetosScreen(
                      titulo: projeto["titulo"]!,
                      descricao: projeto["techs"]!,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
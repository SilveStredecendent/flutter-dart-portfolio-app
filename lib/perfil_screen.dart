import 'package:flutter/material.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(
            height: 200,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  color: const Color.fromARGB(255, 243, 33, 33),
                ),
                const Positioned(
                  bottom: 0,
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Color.fromARGB(255, 255, 255, 255),
                    child: CircleAvatar(
                      radius: 55,
                      backgroundImage: AssetImage('assets/images/icons/images-person-m.png'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            "Engenheiro de Software",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            "Focado em Arquitetura Limpa e Flutter",
            style: TextStyle(color: Colors.grey, fontSize: 16),
          ),
          const SizedBox(height: 20),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded( 
                  child: ElevatedButton(
                    onPressed: () {},
                    child: const Text("LinkedIn"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
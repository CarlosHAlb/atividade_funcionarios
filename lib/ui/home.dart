import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List lista = [];
  int index = 0;
  bool mostrarMenu = false;

  @override
  void initState() {
    super.initState();
    carregar();
  }

  Future<void> carregar() async {
    final jsonString = await rootBundle.loadString(
      'assets/mockup/funcionarios.json',
    );

    final data = json.decode(jsonString);

    setState(() {
      lista = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (lista.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final f = lista[index];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Funcionários"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 118, 154, 254),
        // ADICIONADO: SingleChildScrollView para evitar o erro de overflow
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Menu Dropdown Customizado
              GestureDetector(
                onTap: () {
                  setState(() {
                    mostrarMenu = !mostrarMenu;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  margin: const EdgeInsets.symmetric(horizontal: 40),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: const [
                      BoxShadow(blurRadius: 8, color: Colors.black12),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(f["nome"]),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ),

              // Lista de seleção (Menu)
              if (mostrarMenu)
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 10,
                  ),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 221, 222, 222),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(blurRadius: 10, color: Colors.black12),
                    ],
                  ),
                  child: SizedBox(
                    height: 180, // Altura controlada
                    child: ListView.builder(
                      itemCount: lista.length,
                      itemBuilder: (context, i) {
                        return ListTile(
                          title: Text(
                            lista[i]["nome"],
                            style: const TextStyle(fontSize: 16),
                          ),
                          onTap: () {
                            setState(() {
                              index = i;
                              mostrarMenu = false;
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // Card de Detalhes do Funcionário
              Card(
                // AJUSTADO: Margem reduzida para caber na tela
                margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
                child: Padding(
                  // AJUSTADO: Padding interno reduzido para o conteúdo respirar
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.amber.shade200,
                        backgroundImage: NetworkImage(f["avatar"]),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        f["nome"],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        f["cargo"],
                        style: TextStyle(color: Colors.grey[700], fontSize: 16),
                      ),
                      const Divider(height: 30),
                      Text("Salário: R\$ ${f["salario"]}"),
                      Text("Contratado em: ${f["dataContatacao"]}"),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Botões de Navegação
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: index > 0 ? () => setState(() => index--) : null,
                      icon: const Icon(Icons.chevron_left),
                      label: const Text("Anterior"),
                    ),
                    ElevatedButton.icon(
                      onPressed: index < lista.length - 1
                          ? () => setState(() => index++)
                          : null,
                      icon: const Icon(Icons.chevron_right),
                      label: const Text("Próximo"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
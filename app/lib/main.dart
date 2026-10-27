import 'package:flutter/material.dart';
import 'package:app/features/products/presentation/product_create_screen.dart';

void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PrimeiraTela(),
    );
  }
}

// === PRIMEIRA TELA ===
class PrimeiraTela extends StatelessWidget {
  const PrimeiraTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Primeira Tela'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Ação de redirecionamento para a segunda tela
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProductCreateScreen()),
            );
          },
          child: const Text('Ir para a Segunda Tela'),
        ),
      ),
    );
  }
}

// === SEGUNDA TELA ===
class SegundaTela extends StatelessWidget {
  const SegundaTela({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Tela'),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          'Você chegou na segunda tela!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
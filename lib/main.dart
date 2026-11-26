import 'package:flutter/material.dart';

import 'package:delivery_aqui_app/ui/core/ui/app_colors.dart';
import 'package:delivery_aqui_app/data/services/auth_service.dart';
import 'package:delivery_aqui_app/ui/view_models/welcome_page.dart';


void main() {
  runApp(const DeliveryAquiApp());
}

class DeliveryAquiApp extends StatelessWidget {
  const DeliveryAquiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Delivery Aqui',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: AppColors.orange,
        scaffoldBackgroundColor: AppColors.bg,
      ),
      home: const _AuthGate(),
    );
  }
}

/// Se já houver token salvo, vai direto para a Home; senão, mostra as boas-vindas.
class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: AuthService().getToken(),
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        return snapshot.data != null ? const HomePage() : const WelcomePage();
      },
    );
  }
}

/// Tela provisória exibida após o login (ou como convidado).
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Aqui'),
        actions: [
          IconButton(
            tooltip: 'Sair',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().logout();
              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const WelcomePage()),
                    (_) => false,
              );
            },
          ),
        ],
      ),
      body: const Center(child: Text('Login realizado com sucesso!')),
    );
  }
}
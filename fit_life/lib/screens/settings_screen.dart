import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FitnessProvider>(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "Preferências",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Divider(),
        SwitchListTile(
          title: const Text("Modo Escuro"),
          subtitle: const Text("Alternar entre tema claro e escuro"),
          secondary: const Icon(Icons.brightness_6),
          value: provider.isDarkMode,
          onChanged: (bool value) {
            provider.toggleTheme();
          },
        ),
        ListTile(
          title: const Text("Nome do Usuário"),
          subtitle: Text(provider.userName),
          leading: const Icon(Icons.person),
          onTap: () {
            // Aqui você poderia implementar um dialog para mudar o nome
          },
        ),
        const SizedBox(height: 30),
        const Text(
          "Dados",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const Divider(),
        ListTile(
          title: const Text(
            "Resetar Progresso",
            style: TextStyle(color: Colors.red),
          ),
          subtitle: const Text("Limpar todas as atividades concluídas"),
          leading: const Icon(Icons.restore, color: Colors.red),
          onTap: () {
            _showResetDialog(context, provider);
          },
        ),
      ],
    );
  }

  void _showResetDialog(BuildContext context, FitnessProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Tem certeza?"),
        content: const Text(
          "Isso voltará todas as atividades para o estado pendente.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancelar"),
          ),
          TextButton(
            onPressed: () {
              provider.resetProgress();
              Navigator.pop(context);
            },
            child: const Text("Resetar", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

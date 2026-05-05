import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FitnessProvider>(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Seu Desempenho",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            children: [
              _buildStatCard(
                "Concluídas",
                "${provider.completedActivities.length}",
                Colors.green,
                Icons.check_circle,
              ),
              _buildStatCard(
                "Pendentes",
                "${provider.pendingActivities.length}",
                Colors.orange,
                Icons.pending,
              ),
              _buildStatCard(
                "Calorias",
                "${provider.totalCalories} kcal",
                Colors.red,
                Icons.local_fire_department,
              ),
              _buildStatCard(
                "Meta",
                "${provider.goalPercentage.toStringAsFixed(0)}%",
                Colors.blue,
                Icons.flag,
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Exemplo de widget de progresso visual
          LinearProgressIndicator(
            value: provider.goalPercentage / 100,
            backgroundColor: Colors.grey[300],
            color: Colors.blue,
            minHeight: 10,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withAlpha((0.1 * 255).round()),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: color.withAlpha((0.5 * 255).round())),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;
  final VoidCallback onAction;
  final bool isPending;

  const ActivityCard({
    super.key,
    required this.activity,
    required this.onAction,
    required this.isPending,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isPending ? Colors.orange.withOpacity(0.2) : Colors.green.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isPending ? Icons.fitness_center : Icons.check_circle,
            color: isPending ? Colors.orange : Colors.green,
          ),
        ),
        title: Text(
          activity.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          "${activity.calories} kcal  •  ${activity.duration.inMinutes} min",
          style: TextStyle(color: Colors.grey[600]),
        ),
        trailing: IconButton(
          icon: Icon(
            isPending ? Icons.add_task : Icons.undo,
            color: Colors.blueAccent,
          ),
          onPressed: onAction,
          tooltip: isPending ? "Concluir" : "Refazer",
        ),
      ),
    );
  }
}
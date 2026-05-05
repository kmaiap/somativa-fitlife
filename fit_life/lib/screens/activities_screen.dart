import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/fitness_provider.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(icon: Icon(Icons.pending_actions), text: "Pendentes"),
              Tab(icon: Icon(Icons.check_circle_outline), text: "Concluídas"),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildActivityList(context, isPending: true),
                _buildActivityList(context, isPending: false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityList(BuildContext context, {required bool isPending}) {
    // Ouve as mudanças no Provider
    final provider = Provider.of<FitnessProvider>(context);
    final list = isPending ? provider.pendingActivities : provider.completedActivities;

    if (list.isEmpty) {
      return Center(child: Text(isPending ? "Nenhuma atividade pendente!" : "Nenhuma concluída ainda."));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final activity = list[index];
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: isPending ? Colors.orange : Colors.green,
              child: Icon(isPending ? Icons.timer : Icons.done, color: Colors.white),
            ),
            title: Text(activity.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("${activity.calories} kcal | ${activity.duration.inMinutes} min"),
            trailing: IconButton(
              icon: Icon(
                isPending ? Icons.check_box_outline_blank : Icons.refresh,
                color: Colors.blue,
              ),
              onPressed: () => provider.toggleActivityStatus(activity.id),
            ),
          ),
        );
      },
    );
  }
}
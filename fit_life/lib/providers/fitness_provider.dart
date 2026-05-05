import 'package:flutter/material.dart';
import '../models/activity.dart';

class FitnessProvider with ChangeNotifier {
  // Estado das Atividades
  final List<Activity> _activities = [
    Activity(
      id: '1',
      name: 'Caminhada',
      calories: 150,
      duration: const Duration(minutes: 30),
    ),
    Activity(
      id: '2',
      name: 'Corrida',
      calories: 400,
      duration: const Duration(minutes: 45),
    ),
    Activity(
      id: '3',
      name: 'Musculação',
      calories: 300,
      duration: const Duration(hours: 1),
    ),
    Activity(
      id: '4',
      name: 'Alongamento',
      calories: 50,
      duration: const Duration(minutes: 15),
    ),
    Activity(
      id: '5',
      name: 'Yoga',
      calories: 120,
      duration: const Duration(minutes: 40),
    ),
  ];

  // Configurações
  bool _isDarkMode = false;
  int _currentIndex = 0;
  String _userName = 'Aluno FitLife';

  // Getters
  List<Activity> get pendingActivities =>
      _activities.where((a) => !a.isCompleted).toList();
  List<Activity> get completedActivities =>
      _activities.where((a) => a.isCompleted).toList();
  bool get isDarkMode => _isDarkMode;
  int get currentIndex => _currentIndex;
  String get userName => _userName;

  void setUserName(String name) {
    _userName = name.trim().isEmpty ? 'Aluno FitLife' : name.trim();
    notifyListeners();
  }

  // Métricas do Dashboard
  int get totalCalories =>
      completedActivities.fold(0, (sum, item) => sum + item.calories);
  double get goalPercentage =>
      (completedActivities.length / _activities.length) * 100;

  // Métodos
  void toggleActivityStatus(String id) {
    final index = _activities.indexWhere((a) => a.id == id);
    if (index != -1) {
      _activities[index].isCompleted = !_activities[index].isCompleted;
      notifyListeners();
    }
  }

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void resetProgress() {
    for (var activity in _activities) {
      activity.isCompleted = false;
    }
    notifyListeners();
  }
}

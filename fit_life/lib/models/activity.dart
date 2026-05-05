class Activity {
  final String id;
  final String name;
  final int calories;
  final Duration duration;
  bool isCompleted;

  Activity({
    required this.id,
    required this.name,
    required this.calories,
    required this.duration,
    this.isCompleted = false,
  });
}
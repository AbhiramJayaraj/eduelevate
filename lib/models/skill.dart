class Skill {
  final String id;
  final String title;
  final String description;
  bool completed;

  Skill({
    required this.id,
    required this.title,
    required this.description,
    this.completed = false,
  });
}
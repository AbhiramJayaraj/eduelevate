import 'package:flutter/material.dart';
import '../models/skill.dart';

class SkillCard extends StatelessWidget {
  final Skill skill;
  final ValueChanged<bool?> onChanged;

  const SkillCard({super.key, required this.skill, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: CheckboxListTile(
        value: skill.completed,
        onChanged: onChanged,
        title: Text(skill.title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(skill.description),
      ),
    );
  }
}
import 'package:eduelevate/models/models/question.dart';
import 'package:flutter/material.dart';

class AptitudeQuestionWidget extends StatelessWidget {
  final Question question;
  final int? selectedIndex;
  final ValueChanged<int> onSelected;

  const AptitudeQuestionWidget({super.key, 
    required this.question,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question.question, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ...List.generate(
              question.options.length,
              (i) => RadioListTile<int>(
                value: i,
                groupValue: selectedIndex,
                title: Text(question.options[i]),
                onChanged: (val) => onSelected(val ?? 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
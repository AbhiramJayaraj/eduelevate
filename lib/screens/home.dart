import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  double _overallProgressPercent() {
    final all = DummyData.getAllSkills();
    if (all.isEmpty) return 0.0;
    final completed = all.where((s) => s.completed).length;
    return completed / all.length;
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_overallProgressPercent() * 100).round();

    return Scaffold(
      appBar: AppBar(title: Text('Skill Integrated B.Tech')),
      drawer: AppDrawer(),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Prototype: Year-wise skills, aptitude, mock interviews, placements'),
            SizedBox(height: 20),
            Card(
              child: ListTile(
                leading: Icon(Icons.timeline, size: 40, color: Theme.of(context).primaryColor),
                title: Text('Overall Progress'),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 6),
                    LinearProgressIndicator(value: progress / 100),
                    SizedBox(height: 6),
                    Text('$progress% complete'),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _buildTile(context, Icons.school, 'Year-wise Skills', '/yearwise'),
                  _buildTile(context, Icons.quiz, 'Aptitude Test', '/aptitude'),
                  _buildTile(context, Icons.edit_calendar, 'Mock Interviews', '/mock'),
                  _buildTile(context, Icons.work, 'Placement Training', '/placement'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTile(BuildContext ctx, IconData icon, String title, String route) {
    return InkWell(
      onTap: () => Navigator.of(ctx).pushNamed(route),
      child: Card(
        elevation: 2,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(ctx).primaryColor),
            SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
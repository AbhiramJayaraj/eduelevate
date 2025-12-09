import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class PlacementScreen extends StatefulWidget {
  const PlacementScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _PlacementScreenState createState() => _PlacementScreenState();
}

class _PlacementScreenState extends State<PlacementScreen> {
  // Simple resume form controllers
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _summary = TextEditingController();
  final _education = TextEditingController();
  final _experience = TextEditingController();

  bool _showPreview = false;

  void _togglePreview() {
    setState(() => _showPreview = !_showPreview);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Placement Training')),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Placement resources & resume builder', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 12),
            _resourceCard('Resume tips', 'Keep it 1 page, list projects, highlight impact (numbers). Use clear headings.'),
            _resourceCard('Interview tips', 'Research company, practice STAR method for behavioural answers, solve coding problems daily.'),
            SizedBox(height: 12),
            Text('Quick Resume Builder (preview only)', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            TextField(controller: _name, decoration: InputDecoration(labelText: 'Full name')),
            TextField(controller: _email, decoration: InputDecoration(labelText: 'Email')),
            TextField(controller: _summary, decoration: InputDecoration(labelText: 'Professional summary')),
            TextField(controller: _education, decoration: InputDecoration(labelText: 'Education (one-line each)')),
            TextField(controller: _experience, decoration: InputDecoration(labelText: 'Experience / Projects')),
            SizedBox(height: 12),
            ElevatedButton(onPressed: _togglePreview, child: Text(_showPreview ? 'Hide Preview' : 'Show Preview')),
            SizedBox(height: 12),
            if (_showPreview) _buildResumePreview()
          ],
        ),
      ),
    );
  }

  Widget _resourceCard(String title, String body) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(body),
          ],
        ),
      ),
    );
  }

  Widget _buildResumePreview() {
    return Card(
      color: Colors.grey[50],
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_name.text.isEmpty ? 'Your name' : _name.text, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text(_email.text),
            Divider(),
            Text('Summary', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(_summary.text.isEmpty ? 'A short professional summary...' : _summary.text),
            SizedBox(height: 8),
            Text('Education', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(_education.text.isEmpty ? 'College name, degree, year' : _education.text),
            SizedBox(height: 8),
            Text('Experience / Projects', style: TextStyle(fontWeight: FontWeight.bold)),
            Text(_experience.text.isEmpty ? 'Project name — short bullets describing impact' : _experience.text),
            SizedBox(height: 8),
            Text('Tip: Copy this preview into a real resume document and format it nicely.'),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'screens/home.dart';
import 'screens/yearwise.dart';
import 'screens/mock_interview.dart';
import 'screens/placement.dart';

void main() {
  runApp(SkillIntegratedApp());
}

class SkillIntegratedApp extends StatelessWidget {
  const SkillIntegratedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skill Integrated B.Tech Prototype',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => HomeScreen(),
        '/yearwise': (ctx) => YearWiseScreen(),
        '/aptitude': (ctx) => AptitudeScreen(),
        '/mock': (ctx) => MockInterviewScreen(),
        '/placement': (ctx) => PlacementScreen(),
      },
    );
  }
}

class AptitudeScreen extends StatelessWidget {
  const AptitudeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Aptitude'),
      ),
      body: Center(
        child: Text('Aptitude Screen'),
      ),
    );
  }
}
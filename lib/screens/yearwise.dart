import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../widgets/skill_card.dart';
import '../widgets/app_drawer.dart';

class YearWiseScreen extends StatefulWidget {
  const YearWiseScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _YearWiseScreenState createState() => _YearWiseScreenState();
}

class _YearWiseScreenState extends State<YearWiseScreen> {
  // ignore: unused_field
  int _currentYearTab = 1;
  late Map<int, List> _localSkills;

  @override
  void initState() {
    super.initState();
    // Make a local mutable copy of DummyData so we can toggle completion
    _localSkills = {
      for (var entry in DummyData.yearSkills.entries) entry.key: entry.value.map((s) => s).toList()
    };
  }

  double _yearProgress(int year) {
    final list = _localSkills[year] as List;
    if (list.isEmpty) return 0.0;
    final done = list.where((s) => s.completed).length;
    return done / list.length;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Year-wise Skills'),
          bottom: TabBar(
            onTap: (index) => setState(() => _currentYearTab = index + 1),
            tabs: [Tab(text: 'Year 1'), Tab(text: 'Year 2'), Tab(text: 'Year 3'), Tab(text: 'Year 4')],
          ),
        ),
        drawer: AppDrawer(),
        body: TabBarView(
          children: [
            _buildYearView(1),
            _buildYearView(2),
            _buildYearView(3),
            _buildYearView(4),
          ],
        ),
      ),
    );
  }

  Widget _buildYearView(int year) {
    final List skills = _localSkills[year] as List;
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(child: Text('Year $year — Progress', style: TextStyle(fontWeight: FontWeight.bold))),
              Text('${(_yearProgress(year) * 100).round()}%')
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: LinearProgressIndicator(value: _yearProgress(year)),
        ),
        SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            itemCount: skills.length,
            itemBuilder: (ctx, i) {
              final skill = skills[i];
              return SkillCard(
                skill: skill,
                onChanged: (val) {
                  setState(() {
                    skill.completed = val ?? false;
                    // Also reflect in DummyData if you'd like central state persistence
                    final globalList = DummyData.yearSkills[year];
                    if (globalList != null) {
                      final g = globalList.indexWhere((gs) => gs.id == skill.id);
                      if (g >= 0) DummyData.yearSkills[year]![g].completed = skill.completed;
                    }
                  });
                },
              );
            },
          ),
        )
      ],
    );
  }
}
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
            child: Text('Skill Integrated App', style: TextStyle(color: Colors.white, fontSize: 20)),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Home'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/'),
          ),
          ListTile(
            leading: Icon(Icons.school),
            title: Text('Year-wise Skills'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/yearwise'),
          ),
          ListTile(
            leading: Icon(Icons.quiz),
            title: Text('Aptitude Test'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/aptitude'),
          ),
          ListTile(
            leading: Icon(Icons.edit_calendar),
            title: Text('Mock Interviews'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/mock'),
          ),
          ListTile(
            leading: Icon(Icons.work),
            title: Text('Placement Training'),
            onTap: () => Navigator.of(context).pushReplacementNamed('/placement'),
          ),
        ],
      ),
    );
  }
}
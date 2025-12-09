import 'package:flutter/material.dart';
import '../models/mock_booking.dart';
import '../data/dummy_data.dart';
import '../widgets/app_drawer.dart';

class MockInterviewScreen extends StatefulWidget {
  const MockInterviewScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _MockInterviewScreenState createState() => _MockInterviewScreenState();
}

class _MockInterviewScreenState extends State<MockInterviewScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _slotCtrl = TextEditingController();
  int _selectedYear = 3;

  void _submitBooking() {
    if (!_formKey.currentState!.validate()) return;

    final booking = MockBooking(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      year: _selectedYear,
      preferredSlot: _slotCtrl.text.trim(),
    );

    setState(() {
      DummyData.bookings.add(booking);
      _nameCtrl.clear();
      _emailCtrl.clear();
      _slotCtrl.clear();
      _selectedYear = 3;
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Mock interview booked!')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mock Interviews')),
      drawer: AppDrawer(),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Book a mock interview (demo)', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(labelText: 'Full name'),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Enter name' : null,
                  ),
                  TextFormField(
                    controller: _emailCtrl,
                    decoration: InputDecoration(labelText: 'Email'),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Enter email' : null,
                  ),
                  DropdownButtonFormField<int>(
                    decoration: InputDecoration(labelText: 'Year'),
                    value: _selectedYear,
                    items: [1, 2, 3, 4].map((y) => DropdownMenuItem(value: y, child: Text('Year $y'))).toList(),
                    onChanged: (val) => setState(() => _selectedYear = val ?? 3),
                  ),
                  TextFormField(
                    controller: _slotCtrl,
                    decoration: InputDecoration(labelText: 'Preferred slot (e.g. 2025-08-10 10:00)'),
                    validator: (val) => val == null || val.trim().isEmpty ? 'Enter a preferred slot' : null,
                  ),
                  SizedBox(height: 12),
                  ElevatedButton(onPressed: _submitBooking, child: Text('Book Mock Interview')),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text('Your bookings', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            ...DummyData.bookings.reversed.map((b) => Card(
                  child: ListTile(
                    title: Text(b.name),
                    subtitle: Text('Year ${b.year} • ${b.preferredSlot}'),
                    trailing: Icon(Icons.check_circle_outline),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
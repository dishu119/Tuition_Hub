import 'package:flutter/material.dart';
import '../../services/db_service.dart';
import '../../models/tutor.dart'; // Import Tutor model

class RegisterProviderScreen extends StatefulWidget {
  const RegisterProviderScreen({super.key});

  @override
  State<RegisterProviderScreen> createState() => _RegisterProviderScreenState();
}

class _RegisterProviderScreenState extends State<RegisterProviderScreen> {
  final _formKey = GlobalKey<FormState>();
  final DBService _dbService = DBService(); // Instance of DBService

  final Map<String, dynamic> _tutorData = { // Renamed from _tutor to _tutorData to avoid confusion with Tutor object
    'name': '',
    'gender': '',
    'location': '',
    'subject': '',
    'fee': 0.0, // Changed to double
    'timing': '',
  };

  Future<void> _registerTutor() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Create a Tutor object from the form data
      Tutor newTutor = Tutor(
        name: _tutorData['name'],
        gender: _tutorData['gender'],
        location: _tutorData['location'],
        subject: _tutorData['subject'],
        fee: _tutorData['fee'],
        timing: _tutorData['timing'],
      );

      await _dbService.insertTutor(newTutor); // Pass the Tutor object instance

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tutor registered successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register as Tutor')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Name'),
                onSaved: (value) => _tutorData['name'] = value ?? '',
                validator: (value) => value!.isEmpty ? 'Enter name' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Gender'),
                onSaved: (value) => _tutorData['gender'] = value ?? '',
                validator: (value) => value!.isEmpty ? 'Enter gender' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Location'),
                onSaved: (value) => _tutorData['location'] = value ?? '',
                validator: (value) => value!.isEmpty ? 'Enter location' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Subject'),
                onSaved: (value) => _tutorData['subject'] = value ?? '',
                validator: (value) => value!.isEmpty ? 'Enter subject' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Fee'),
                keyboardType: TextInputType.number,
                onSaved: (value) => _tutorData['fee'] = double.tryParse(value ?? '0.0') ?? 0.0, // Parse to double
                validator: (value) => value!.isEmpty ? 'Enter fee' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Timing'),
                onSaved: (value) => _tutorData['timing'] = value ?? '',
                validator: (value) => value!.isEmpty ? 'Enter timing' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _registerTutor,
                child: const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
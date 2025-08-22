// screens/tutor/tutor_registration_screen.dart
import 'package:flutter/material.dart';
import '../../models/tutor.dart';
import '../../services/db_service.dart';

class TutorRegistrationScreen extends StatefulWidget {
  const TutorRegistrationScreen({Key? key}) : super(key: key);

  @override
  _TutorRegistrationScreenState createState() => _TutorRegistrationScreenState();
}

class _TutorRegistrationScreenState extends State<TutorRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dbService = DBService();

  String name = '';
  String gender = '';
  String location = '';
  String subject = '';
  double fee = 0.0;
  String timing = '';

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      Tutor tutor = Tutor(
        name: name,
        gender: gender,
        location: location,
        subject: subject,
        fee: fee,
        timing: timing,
      );

      await _dbService.insertTutor(tutor);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tutor registered successfully!')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register as Tutor'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                'Enter your details to register as a tutor.',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              _buildTextFormField(
                labelText: 'Name',
                onSaved: (value) => name = value!,
                validator: (value) => value!.isEmpty ? 'Enter your name' : null,
                icon: Icons.person,
              ),
              const SizedBox(height: 16),

              _buildTextFormField(
                labelText: 'Gender',
                onSaved: (value) => gender = value!,
                validator: (value) => value!.isEmpty ? 'Enter gender' : null,
                icon: Icons.people_alt,
              ),
              const SizedBox(height: 16),

              _buildTextFormField(
                labelText: 'Location',
                onSaved: (value) => location = value!,
                validator: (value) => value!.isEmpty ? 'Enter location' : null,
                icon: Icons.location_on,
              ),
              const SizedBox(height: 16),

              _buildTextFormField(
                labelText: 'Subject',
                onSaved: (value) => subject = value!,
                validator: (value) => value!.isEmpty ? 'Enter subject' : null,
                icon: Icons.book,
              ),
              const SizedBox(height: 16),

              _buildTextFormField(
                labelText: 'Fee',
                keyboardType: TextInputType.number,
                onSaved: (value) => fee = double.tryParse(value!) ?? 0.0,
                validator: (value) => value!.isEmpty ? 'Enter fee' : null,
                icon: Icons.currency_rupee, // Or Icons.attach_money
              ),
              const SizedBox(height: 16),

              _buildTextFormField(
                labelText: 'Timing (e.g., Mon-Fri 4-6 PM)',
                onSaved: (value) => timing = value!,
                validator: (value) => value!.isEmpty ? 'Enter timing' : null,
                icon: Icons.access_time,
              ),
              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Register',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper for consistent TextFormField styling
  Widget _buildTextFormField({
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
    required FormFieldSetter<String> onSaved,
    required FormFieldValidator<String> validator,
    IconData? icon,
  }) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        filled: true,
        fillColor: Colors.grey[50], // Light background for the field
      ),
      keyboardType: keyboardType,
      onSaved: onSaved,
      validator: validator,
    );
  }
}
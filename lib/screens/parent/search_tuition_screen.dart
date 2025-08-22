// screens/parent/search_tuition_screen.dart
import 'package:flutter/material.dart';
import '../../models/tutor.dart';
import '../../services/db_service.dart';

class SearchTuitionScreen extends StatefulWidget {
  const SearchTuitionScreen({Key? key}) : super(key: key);

  @override
  _SearchTuitionScreenState createState() => _SearchTuitionScreenState();
}

class _SearchTuitionScreenState extends State<SearchTuitionScreen> {
  final TextEditingController _subjectController = TextEditingController();
  String _selectedGender = 'Any';
  double _minFee = 0;
  double _maxFee = 10000;

  final DBService _dbService = DBService();

  Future<void> _searchTutors() async {
    final List<Tutor> tutors = await _dbService.searchTutors(
      subject: _subjectController.text.trim(),
      gender: _selectedGender,
      minFee: _minFee,
      maxFee: _maxFee,
    );

    Navigator.pushNamed(
      context,
      '/available_tutors',
      arguments: {
        'subject': _subjectController.text.trim(),
        'gender': _selectedGender,
        'minFee': _minFee,
        'maxFee': _maxFee,
        'tutors': tutors,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Your Ideal Tutor'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Column(
          children: [
            Text(
              'Enter your preferences to find the best tutors.',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            TextField(
              controller: _subjectController,
              decoration: _buildInputDecoration(
                labelText: 'Subject',
                icon: Icons.book_outlined,
              ),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: _selectedGender,
              items: ['Any', 'Male', 'Female']
                  .map((gender) => DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedGender = value;
                  });
                }
              },
              decoration: _buildInputDecoration(
                labelText: 'Preferred Gender',
                icon: Icons.people_alt_outlined,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: _buildInputDecoration(
                      labelText: 'Min Fee',
                      icon: Icons.currency_rupee,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _minFee = double.tryParse(value) ?? 0.0;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: _buildInputDecoration(
                      labelText: 'Max Fee',
                      icon: Icons.currency_rupee,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _maxFee = double.tryParse(value) ?? 10000.0;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _searchTutors,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
              ),
              child: const Text(
                'Search',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for consistent InputDecoration styling
  InputDecoration _buildInputDecoration({
    required String labelText,
    IconData? icon,
  }) {
    return InputDecoration(
      labelText: labelText,
      prefixIcon: icon != null ? Icon(icon) : null,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      filled: true,
      fillColor: Colors.grey[50],
    );
  }
}
import 'package:flutter/material.dart';
import '../../models/tutor.dart'; // Make sure to import your Tutor model

class AvailableTutorsScreen extends StatelessWidget {
  final String subject;
  final String gender;
  final double minFee;
  final double maxFee;
  final List<Tutor> tutors; // List of Tutor objects

  const AvailableTutorsScreen({
    Key? key,
    required this.subject,
    required this.gender,
    required this.minFee,
    required this.maxFee,
    required this.tutors,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Tutors'),
      ),
      body: tutors.isEmpty
          ? Center(
              child: Text(
                  'No tutors found for $subject (Gender: $gender, Fee: \$$minFee - \$$maxFee).'),
            )
          : ListView.builder(
              itemCount: tutors.length,
              itemBuilder: (context, index) {
                final tutor = tutors[index];
                return Card(
                  margin: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(tutor.name),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Subject: ${tutor.subject}'),
                        Text('Gender: ${tutor.gender}'),
                        Text('Location: ${tutor.location}'),
                        Text('Fee: \$${tutor.fee.toStringAsFixed(2)}'),
                        Text('Timing: ${tutor.timing}'),
                      ],
                    ),
                    // This is the key change: Make the ListTile tappable
                    onTap: () {
                      // Navigate to the RequestAdmissionScreen, passing the selected tutor
                      Navigator.pushNamed(
                        context,
                        '/request_admission', // This route is defined in main.dart
                        arguments: tutor, // Pass the entire Tutor object
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
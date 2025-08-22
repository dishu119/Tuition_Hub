// screens/parent/request_admission_screen.dart
import 'package:flutter/material.dart';
import '../../models/tutor.dart';
import '../../models/request.dart';
import '../../services/db_service.dart';

class RequestAdmissionScreen extends StatefulWidget {
  final Tutor tutor;

  const RequestAdmissionScreen({Key? key, required this.tutor}) : super(key: key);

  @override
  _RequestAdmissionScreenState createState() => _RequestAdmissionScreenState();
}

class _RequestAdmissionScreenState extends State<RequestAdmissionScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  final DBService _dbService = DBService();

  void _submitRequest() async {
    String name = _nameController.text.trim();
    String message = _messageController.text.trim();

    if (name.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name and message.')),
      );
      return;
    }

    final request = Request(
      tutorId: widget.tutor.id!,
      parentName: name,
      message: message,
    );

    await _dbService.insertRequest(request);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Request sent successfully!')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Consultation'), // Changed title for clarity
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch children horizontally
          children: [
            // Tutor Information Card
            Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 24.0),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Requesting Admission for:',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.tutor.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text('Subject: ${widget.tutor.subject}', style: Theme.of(context).textTheme.bodyLarge),
                    Text('Fee: \$${widget.tutor.fee.toStringAsFixed(2)}', style: Theme.of(context).textTheme.bodyLarge),
                    Text('Timing: ${widget.tutor.timing}', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ),

            Text(
              'Your Details:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _nameController,
              decoration: _buildInputDecoration(
                labelText: 'Your Name',
                icon: Icons.person_outline,
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _messageController,
              decoration: _buildInputDecoration(
                labelText: 'Your Message to the Tutor',
                icon: Icons.message_outlined,
              ),
              maxLines: 5, // Allow multiple lines for message
              minLines: 3, // Minimum lines to show
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _submitRequest,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 5,
              ),
              child: const Text(
                'Send Request',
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
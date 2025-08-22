// screens/role_selection_screen.dart
import 'package:flutter/material.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary, // Use theme color
        foregroundColor: Theme.of(context).colorScheme.onPrimary, // Text color on primary
      ),
      body: Center(
        child: SingleChildScrollView( // Use SingleChildScrollView for potential overflow on small screens
          padding: const EdgeInsets.all(24.0), // Add padding around the content
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Stretch buttons horizontally
            children: [
              // Welcome Message / Logo (Optional)
              Icon(
                Icons.school,
                size: 80,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Tuition Hub!',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // Tutor Registration Button
              _buildRoleButton(
                context,
                text: 'Tutor Registration',
                onPressed: () {
                  Navigator.pushNamed(context, '/tutor_registration');
                },
                icon: Icons.person_add,
              ),
              const SizedBox(height: 16), // Spacing between buttons

              // Find Tutors Button
              _buildRoleButton(
                context,
                text: 'Find Tutors',
                onPressed: () {
                  Navigator.pushNamed(context, '/search_tuition');
                },
                icon: Icons.search,
              ),
              const SizedBox(height: 16),

              // View Tutors Button (if distinct, otherwise consolidate with Find Tutors)
              // If 'View Tutors' simply shows all tutors initially without search,
              // you might adjust the logic within search_tuition_screen.dart to
              // query all if no search criteria are provided. For now, leading to search.
              _buildRoleButton(
                context,
                text: 'View All Tutors', // More descriptive text
                onPressed: () {
                  Navigator.pushNamed(context, '/search_tuition');
                },
                icon: Icons.group,
              ),
              const SizedBox(height: 16),

              // View Applications Button (for Admin/Tutor to see requests)
              _buildRoleButton(
                context,
                text: 'View Admission Requests', // More descriptive text
                onPressed: () {
                  Navigator.pushNamed(context, '/admin');
                },
                icon: Icons.mail,
              ),
              const SizedBox(height: 16),

              // Optionally add 'Book a Consultation' only if it leads to a *general* form
              // If it means "book consultation with a *specific* tutor", then it flows
              // from the 'Find Tutors' -> 'Available Tutors' screen.
              // For now, let's omit it here to avoid redundancy with the other flow.
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build consistent buttons
  Widget _buildRoleButton(
    BuildContext context, {
    required String text,
    required VoidCallback onPressed,
    required IconData icon,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0), // Add vertical padding to button text
        child: Text(text, style: const TextStyle(fontSize: 18)),
      ),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 50), // Ensures consistent height and full width
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10), // Rounded corners
        ),
        elevation: 5, // Add some shadow
        // backgroundColor: Theme.of(context).colorScheme.primary, // Button background (optional, depends on theme)
        // foregroundColor: Theme.of(context).colorScheme.onPrimary, // Text/icon color (optional)
      ),
    );
  }
}
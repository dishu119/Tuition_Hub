import 'package:flutter/material.dart';
import 'models/tutor.dart';
import 'services/db_service.dart';
import 'screens/role_selection_screen.dart';
import 'screens/tutor/tutor_registration_screen.dart'; // Or screens/tutor/register_provider_screen.dart
import 'screens/parent/available_tutors_screen.dart';
import 'screens/parent/request_admission_screen.dart';
import 'screens/admin/view_requests_screen.dart';
// import 'screens/parent/parent_search_screen.dart'; // Remove if unused
import 'screens/parent/search_tuition_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBService().database;

  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tuition Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const RoleSelectionScreen(),
        // Choose which tutor registration screen to use here
        '/tutor_registration': (context) => const TutorRegistrationScreen(),
        // Or if you use the other one: '/tutor_registration': (context) => const RegisterProviderScreen(),
        '/parent': (context) => const SearchTuitionScreen(),
        '/admin': (context) => const ViewRequestsScreen(),
        '/search_tuition': (context) => const SearchTuitionScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/available_tutors') {
          final args = settings.arguments as Map<String, dynamic>;

          return MaterialPageRoute(
            builder: (context) => AvailableTutorsScreen(
              subject: args['subject'],
              gender: args['gender'],
              minFee: (args['minFee'] as num).toDouble(),
              maxFee: (args['maxFee'] as num).toDouble(),
              tutors: (args['tutors'] as List<dynamic>).cast<Tutor>(),
            ),
          );
        }

        if (settings.name == '/request_admission') {
          final tutor = settings.arguments as Tutor;
          return MaterialPageRoute(
            builder: (context) => RequestAdmissionScreen(tutor: tutor),
          );
        }

        return null;
      },
    );
  }
}
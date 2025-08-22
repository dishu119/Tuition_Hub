// screens/admin/view_requests_screen.dart
import 'package:flutter/material.dart';
import '../../services/db_service.dart';
import '../../models/request.dart';
// If you want to show tutor names in the requests, you might need to fetch them
// import '../../models/tutor.dart';

class ViewRequestsScreen extends StatefulWidget {
  const ViewRequestsScreen({Key? key}) : super(key: key);

  @override
  _ViewRequestsScreenState createState() => _ViewRequestsScreenState();
}

class _ViewRequestsScreenState extends State<ViewRequestsScreen> {
  final DBService _dbService = DBService();
  List<Request> _requests = [];
  bool _isLoading = true; // Add a loading state

  @override
  void initState() {
    super.initState();
    _fetchRequests();
  }

  Future<void> _fetchRequests() async {
    setState(() {
      _isLoading = true; // Set loading to true before fetching
    });
    final data = await _dbService.getAllRequests();
    setState(() {
      _requests = data;
      _isLoading = false; // Set loading to false after fetching
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admission Requests'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
        actions: [
          IconButton( // Add a refresh button
            icon: const Icon(Icons.refresh),
            onPressed: _fetchRequests,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // Show loading indicator
          : _requests.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.inbox_outlined, size: 80, color: Colors.grey),
                      SizedBox(height: 16),
                      Text(
                        'No admission requests found yet.',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  itemCount: _requests.length,
                  itemBuilder: (context, index) {
                    final request = _requests[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                      elevation: 3, // Add subtle shadow
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Request from: ${request.parentName}',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Message:',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            Text(
                              request.message,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            const SizedBox(height: 8),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Text(
                                'Target Tutor ID: ${request.tutorId}', // You might want to display tutor name here
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
                              ),
                            ),
                            // TODO: Optional - Fetch and display Tutor's name using request.tutorId
                            // You would need to add a method to DBService like getTutorById()
                            // and call it here, possibly wrapping this in a FutureBuilder.
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
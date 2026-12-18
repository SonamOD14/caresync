import 'package:material_ui/material_ui.dart';
import '../app.dart';

// Empty dashboard for now; features will be added later
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          // Logout goes back to login
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome to CareSync', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}

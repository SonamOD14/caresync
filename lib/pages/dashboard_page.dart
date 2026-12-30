import 'package:material_ui/material_ui.dart';

import 'login_page.dart' show GridPainter;

const Color primaryColor = Color(0xFF34736E);
const Color backgroundColor = Color(0xFFF8F9FD);
const Color _ink = Color(0xFF0F1B2D);
const Color _tint = Color(0xFFE3F1EF);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  // Name, time, taken
  final medications = [
    ['Lisinopril 10mg', '8:00 AM · 1 tablet', true],
    ['Metformin 500mg', '1:00 PM · With lunch', false],
  ];

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  void comingSoon() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Coming soon')));
  }

  @override
  Widget build(BuildContext context) {
    final taken = medications.where((m) => m[2] == true).length;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            header(),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  quickActions(),
                  title('Next Appointment'),
                  appointmentCard(),
                  title("Today's Medications"),
                  Text('$taken of ${medications.length} taken'),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: taken / medications.length,
                    minHeight: 8,
                    color: primaryColor,
                    backgroundColor: _tint,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 12),
                  for (final med in medications) medicationTile(med),
                  title('Recent Medical Records'),
                  recordTile(
                    Icons.description_outlined,
                    'Blood Panel Report (PDF)',
                    'Lab Result · Oct 14, 2024',
                  ),
                  recordTile(
                    Icons.medical_information_outlined,
                    'Dermatology Consultation',
                    'Visit Note · Oct 02, 2024',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: _tint,
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) => setState(() => selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            label: 'Activity',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // Green grid header with greeting and search
  Widget header() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryColor, Color(0xFF52B0A0)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        painter: GridPainter(),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, color: primaryColor),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        greeting,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: comingSoon,
                      icon: const Badge(
                        child: Icon(
                          Icons.notifications_none,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search records, doctors...',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget title(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          color: _ink,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget quickActions() {
    const actions = [
      (Icons.upload_file, 'Upload'),
      (Icons.edit_document, 'Add Rx'),
      (Icons.calendar_month, 'Log Visit'),
      (Icons.share, 'Share'),
    ];
    return Row(
      children: [
        for (final (icon, label) in actions)
          Expanded(
            child: Column(
              children: [
                IconButton.filled(
                  onPressed: comingSoon,
                  icon: Icon(icon, size: 28),
                  style: IconButton.styleFrom(
                    backgroundColor: _tint,
                    foregroundColor: primaryColor,
                    fixedSize: const Size(64, 64),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(label, style: const TextStyle(color: _ink)),
              ],
            ),
          ),
      ],
    );
  }

  Widget appointmentCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dr.Sonam Lamsal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Cardiologist · Metro Heart Clinic',
                  style: TextStyle(color: Colors.white70),
                ),
                SizedBox(height: 16),
                Text(
                  'Tomorrow, 10:30 AM · Reminder on',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          Icon(Icons.medical_services, color: Colors.white, size: 36),
        ],
      ),
    );
  }

  // White card used by medications and records
  Widget tile(IconData icon, String name, String detail, Widget trailing) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: _tint,
          child: Icon(icon, color: primaryColor),
        ),
        title: Text(name),
        subtitle: Text(detail),
        trailing: trailing,
      ),
    );
  }

  Widget medicationTile(List<Object> med) {
    final isTaken = med[2] as bool;
    return tile(
      Icons.medication,
      med[0] as String,
      med[1] as String,
      FilledButton.tonal(
        onPressed: () => setState(() => med[2] = !isTaken),
        style: FilledButton.styleFrom(
          backgroundColor: isTaken ? primaryColor : _tint,
          foregroundColor: isTaken ? Colors.white : primaryColor,
        ),
        child: Text(isTaken ? 'Taken' : 'Take'),
      ),
    );
  }

  Widget recordTile(IconData icon, String name, String detail) {
    return tile(
      icon,
      name,
      detail,
      IconButton(onPressed: comingSoon, icon: const Icon(Icons.share)),
    );
  }
}
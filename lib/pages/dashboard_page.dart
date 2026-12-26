
import 'package:material_ui/material_ui.dart';

const Color primaryColor = Color(0xFF00937E);
const Color backgroundColor = Color(0xFFF7F8FC);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<bool> medicationTaken = [true, false];

  final List<Map<String, String>> medications = [
    {
      'name': 'Lisinopril 10mg',
      'time': '8:00 AM · 1 tablet',
    },
    {
      'name': 'Metformin 500mg',
      'time': '1:00 PM · With lunch',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 28),

              _buildSearchBar(),
              const SizedBox(height: 42),

              _buildQuickActions(),
              const SizedBox(height: 52),

              _buildAppointmentCard(),
              const SizedBox(height: 42),

              _buildMedicationSection(),
              const SizedBox(height: 40),

              _buildRecordsSection(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),

      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // Header
  Widget _buildHeader() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 28,
          backgroundColor: Color(0xFFE4E9EA),
          child: Icon(Icons.person, size: 32, color: primaryColor),
        ),
        const SizedBox(width: 16),
        const Expanded(
          child: Text(
            'Good morning',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF172536),
            ),
          ),
        ),
        Stack(
          children: [
            const Icon(
              Icons.notifications_none,
              size: 32,
              color: Color(0xFF444444),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Search bar
  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search records, prescriptions, doctors...',
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: const Icon(Icons.search, size: 30),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
        ),
      ),
    );
  }

  // Quick actions
  Widget _buildQuickActions() {
    final actions = [
      (Icons.upload_file, 'Upload\nReport'),
      (Icons.edit_document, 'Add Rx'),
      (Icons.calendar_month, 'Log Visit'),
      (Icons.share, 'Share'),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((action) {
        return Column(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                color: const Color(0xFF82EBDD),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                action.$1,
                size: 35,
                color: primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              action.$2,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  // Appointment
  Widget _buildAppointmentCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'NEXT APPOINTMENT',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF555555),
                ),
              ),
              _statusBadge(Icons.notifications_active, 'Reminder On'),
            ],
          ),
          const SizedBox(height: 25),
          const Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Sarah Chen',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF172536),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Cardiologist · Metro Heart Clinic',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.calendar_today,
                            color: primaryColor, size: 22),
                        SizedBox(width: 10),
                        Text(
                          'Tomorrow, 10:30 AM',
                          style: TextStyle(
                            color: primaryColor,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Icon(Icons.medical_services,
                  color: primaryColor, size: 38),
            ],
          ),
        ],
      ),
    );
  }

  // Medication section
  Widget _buildMedicationSection() {
    final takenCount = medicationTaken.where((e) => e).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today's Medications",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$takenCount of ${medications.length} taken',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF555555),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        _buildCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: List.generate(medications.length, (index) {
              final medication = medications[index];
              final isTaken = medicationTaken[index];

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        _iconBox(Icons.medication, size: 58),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                medication['name']!,
                                style: const TextStyle(fontSize: 17),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                medication['time']!,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {
                            setState(() {
                              medicationTaken[index] = !isTaken;
                            });
                          },
                          icon: Icon(
                            isTaken
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            size: 19,
                          ),
                          label: Text(isTaken ? 'Taken' : 'Take'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                isTaken ? primaryColor : Colors.grey[800],
                            backgroundColor: isTaken
                                ? const Color(0xFF82EBDD)
                                : Colors.white,
                            side: BorderSide(
                              color: isTaken
                                  ? Colors.transparent
                                  : Colors.grey.shade400,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (index == 0)
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  // Recent records
  Widget _buildRecordsSection() {
    final records = [
      {
        'icon': Icons.description_outlined,
        'name': 'Blood Panel Report (PDF)',
        'date': 'Oct 14, 2024',
        'type': 'Lab Result',
      },
      {
        'icon': Icons.medical_information_outlined,
        'name': 'Dermatology Consultation',
        'date': 'Oct 02, 2024',
        'type': 'Visit Note',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Recent Medical Records',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'View all',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _buildCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: List.generate(records.length, (index) {
              final record = records[index];

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        _iconBox(record['icon'] as IconData, size: 58),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                record['name'] as String,
                                style: const TextStyle(fontSize: 16),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                record['date'] as String,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                record['type'] as String,
                                style: const TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.share, color: Colors.grey),
                      ],
                    ),
                  ),
                  if (index == 0)
                    const Divider(height: 1, color: Color(0xFFEEEEEE)),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  // Reusable card
  Widget _buildCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(20),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFCCCCCC)),
      ),
      child: child,
    );
  }

  // Reusable icon box
  Widget _iconBox(IconData icon, {double size = 60}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFE9F0FF),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(icon, color: primaryColor, size: 30),
    );
  }

  // Status badge
  Widget _statusBadge(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF82EBDD),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Icon(icon, size: 17, color: primaryColor),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Bottom navigation
  Widget _buildBottomNavigation() {
    final items = [
      (Icons.home, 'Home'),
      (Icons.explore_outlined, 'Explore'),
      (Icons.analytics_outlined, 'Activity'),
      (Icons.person_outline, 'Profile'),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = selectedIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF82EBDD)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[index].$1,
                        size: 26,
                        color: const Color(0xFF444444),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index].$2,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Color(0xFF444444),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

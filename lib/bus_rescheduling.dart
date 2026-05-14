import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BusReschedulingPage extends StatefulWidget {
  const BusReschedulingPage({super.key});

  @override
  State<BusReschedulingPage> createState() => _BusReschedulingPageState();
}

class Bus {
  final String id;
  final String name;
  final String route;
  String timing;

  Bus({
    required this.id,
    required this.name,
    required this.route,
    required this.timing,
  });
}

class _BusReschedulingPageState extends State<BusReschedulingPage> {
  // Dummy list of buses with initial assigned timings
  final List<Bus> buses = [
    Bus(id: 'B001', name: 'Bus 1', route: 'Route A', timing: 'Regular: 8:00 AM'),
    Bus(id: 'B002', name: 'Bus 2', route: 'Route B', timing: 'Regular: 10:00 AM'),
    Bus(id: 'B003', name: 'Bus 3', route: 'Route C', timing: 'Regular: 3:15 PM'),
    Bus(id: 'B004', name: 'Bus 4', route: 'Route D', timing: 'Regular: 5:15 PM'),
    Bus(id: 'B005', name: 'Bus 5', route: 'Route E', timing: 'Regular: 8:00 AM'),
    Bus(id: 'B006', name: 'Bus 6', route: 'Route F', timing: 'Regular: 3:15 PM'),
  ];

  void _showRescheduleOptions(Bus bus) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Reschedule ${bus.name}',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E3A8A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Current Timing: ${bus.timing}',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 24),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0E7FF),
                  child: Icon(Icons.today, color: Color(0xFF1E3A8A)),
                ),
                title: Text('Reschedule Today', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                subtitle: Text('Change departure time for today', style: GoogleFonts.poppins(fontSize: 12)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(context);
                  _rescheduleToday(bus);
                },
              ),
              const Divider(),
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE0E7FF),
                  child: Icon(Icons.edit_calendar, color: Color(0xFF1E3A8A)),
                ),
                title: Text('Schedule for Future Date', style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                subtitle: Text('Set a specific date and time', style: GoogleFonts.poppins(fontSize: 12)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(context);
                  _scheduleFuture(bus);
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        );
      },
    );
  }

  Future<void> _rescheduleToday(Bus bus) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1E3A8A), // header background color
              onPrimary: Colors.white, // header text color
              onSurface: Colors.black, // body text color
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null && context.mounted) {
      setState(() {
        bus.timing = "Today at ${pickedTime.format(context)}";
      });
      _showSuccessSnackbar('${bus.name} rescheduled for today at ${pickedTime.format(context)}');
    }
  }

  Future<void> _scheduleFuture(Bus bus) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF1E3A8A),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && context.mounted) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: const TimeOfDay(hour: 8, minute: 0),
        builder: (context, child) {
          return Theme(
            data: ThemeData.light().copyWith(
              colorScheme: const ColorScheme.light(
                primary: Color(0xFF1E3A8A),
                onPrimary: Colors.white,
                onSurface: Colors.black,
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null && context.mounted) {
        String formattedDate = "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
        setState(() {
          bus.timing = "$formattedDate at ${pickedTime.format(context)}";
        });
        _showSuccessSnackbar('${bus.name} scheduled for $formattedDate at ${pickedTime.format(context)}');
      }
    }
  }

  void _showSuccessSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: GoogleFonts.poppins()),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        title: Text(
          'Bus Rescheduling',
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Color(0xFF1E3A8A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Manage Bus Timings',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Assign buses to any specific date and time.',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white.withAlpha(200),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: buses.length,
              itemBuilder: (context, index) {
                final bus = buses[index];
                
                // Highlight changed timings visually
                bool isRescheduled = !bus.timing.startsWith('Regular');
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: isRescheduled ? const Color(0xFF1E3A8A).withAlpha(50) : Colors.transparent,
                      width: 1,
                    )
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isRescheduled 
                                ? const Color(0xFFE0E7FF) 
                                : const Color(0xFF1E3A8A).withAlpha(30),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.directions_bus,
                            color: isRescheduled ? const Color(0xFF3B82F6) : const Color(0xFF1E3A8A),
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                bus.name,
                                style: GoogleFonts.poppins(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF1F2937),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.route, size: 14, color: Colors.grey[600]),
                                  const SizedBox(width: 4),
                                  Text(
                                    bus.route,
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: isRescheduled 
                                      ? Colors.orange.shade50 
                                      : Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: isRescheduled 
                                        ? Colors.orange.shade200 
                                        : Colors.blue.shade200,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isRescheduled ? Icons.update : Icons.access_time, 
                                      size: 14, 
                                      color: isRescheduled ? Colors.orange.shade700 : const Color(0xFF3B82F6)
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      bus.timing,
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: isRescheduled ? Colors.orange.shade800 : const Color(0xFF3B82F6),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () => _showRescheduleOptions(bus),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1E3A8A),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          child: Text(
                            'Reschedule',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

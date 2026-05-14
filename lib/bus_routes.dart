import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BusRoutesPage extends StatelessWidget {
  const BusRoutesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bus Routes',
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        backgroundColor: const Color(0xFF4A69BD),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A69BD), Color(0xFFF3F4F6)],
            stops: [0.0, 0.3],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildRouteCard(
              context,
              routeNumber: 'Route 1A',
              destination: 'Main Campus - City Center',
              timings: '07:30 AM, 09:00 AM, 02:00 PM',
              stops: ['City Center', 'Library', 'Science Block', 'Main Gate'],
              iconColor: Colors.blueAccent,
            ),
            const SizedBox(height: 16),
            _buildRouteCard(
              context,
              routeNumber: 'Route 2B',
              destination: 'South Campus - Station',
              timings: '08:00 AM, 10:30 AM, 04:15 PM',
              stops: ['Railway Station', 'South Hostel', 'Sports Complex', 'Main Gate'],
              iconColor: Colors.deepOrangeAccent,
            ),
            const SizedBox(height: 16),
            _buildRouteCard(
              context,
              routeNumber: 'Route 3C',
              destination: 'North Campus - Downtown',
              timings: '07:15 AM, 11:00 AM, 05:30 PM',
              stops: ['Downtown', 'North Block', 'Cafeteria', 'Main Gate'],
              iconColor: Colors.teal,
            ),
            const SizedBox(height: 16),
            _buildRouteCard(
              context,
              routeNumber: 'Route 4D',
              destination: 'West Campus - Residential',
              timings: '08:30 AM, 12:00 PM, 06:00 PM',
              stops: ['Residential Area', 'Shopping Mall', 'West Gate'],
              iconColor: Colors.purpleAccent,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteCard(
    BuildContext context, {
    required String routeNumber,
    required String destination,
    required String timings,
    required List<String> stops,
    required Color iconColor,
  }) {
    return Card(
      elevation: 6,
      shadowColor: iconColor.withAlpha((0.3 * 255).toInt()),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: iconColor.withAlpha((0.15 * 255).toInt()),
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.directions_bus, color: iconColor),
        ),
        title: Text(
          routeNumber,
          style: GoogleFonts.poppins(
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              destination,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.access_time, size: 14, color: Colors.grey.shade600),
                const SizedBox(width: 4),
                Text(
                  timings,
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Route Stops',
                  style: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF333333),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...stops.asMap().entries.map((entry) {
                  int idx = entry.key;
                  String stop = entry.value;
                  bool isLast = idx == stops.length - 1;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: isLast ? Colors.redAccent : iconColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          if (!isLast)
                            Container(
                              width: 2,
                              height: 30,
                              color: Colors.grey.shade300,
                            ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(bottom: isLast ? 0 : 15),
                          child: Text(
                            stop,
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

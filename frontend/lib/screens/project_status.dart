// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class ProjectStatus extends StatefulWidget {
  const ProjectStatus({super.key});

  @override
  State<ProjectStatus> createState() => _ProjectStatusState();
}

class _ProjectStatusState extends State<ProjectStatus> {
  // Placeholder data for projects
  final List<Map<String, dynamic>> projects = [
    {
      'name': 'Smart Home Automation',
      'group': 'IoT Interest Group',
      'description': 'Building a comprehensive home automation system using Raspberry Pi and various sensors',
      'status': 'In Progress',
      'progress': 75,
      'startDate': '2024-01-01',
      'expectedEnd': '2024-03-15',
      'components': ['Raspberry Pi 5', 'ESP32', 'Temperature Sensors', 'Relay Modules'],
      'members': ['John Doe', 'Jane Smith', 'Mike Johnson'],
      'budget': 5000,
      'spent': 3200,
    },
    {
      'name': 'Computer Vision Robot',
      'group': 'Robotics Interest Group',
      'description': 'Autonomous robot with computer vision capabilities for object detection and navigation',
      'status': 'Planning',
      'progress': 25,
      'startDate': '2024-02-01',
      'expectedEnd': '2024-05-30',
      'components': ['Raspberry Pi Camera', 'Arduino Uno', 'Motor Drivers', 'Ultrasonic Sensors'],
      'members': ['Sarah Wilson', 'Alex Brown', 'Emma Davis'],
      'budget': 8000,
      'spent': 1200,
    },
    {
      'name': 'Weather Station Network',
      'group': 'IoT Interest Group',
      'description': 'Distributed weather monitoring system across campus with real-time data collection',
      'status': 'Completed',
      'progress': 100,
      'startDate': '2023-10-01',
      'expectedEnd': '2024-01-15',
      'components': ['ESP32', 'Weather Sensors', 'LCD Displays', 'Solar Panels'],
      'members': ['David Lee', 'Lisa Chen', 'Tom Wilson'],
      'budget': 3000,
      'spent': 2800,
    },
    {
      'name': 'Smart Agriculture System',
      'group': 'Agriculture Tech Group',
      'description': 'Automated irrigation and monitoring system for sustainable farming practices',
      'status': 'On Hold',
      'progress': 45,
      'startDate': '2023-12-01',
      'expectedEnd': '2024-04-30',
      'components': ['Arduino Mega', 'Soil Moisture Sensors', 'Water Pumps', 'Solar Panels'],
      'members': ['Maria Garcia', 'Carlos Rodriguez', 'Ana Martinez'],
      'budget': 6000,
      'spent': 2700,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff2F2E2E),
        centerTitle: true,
        title: Text(
          "Project Status",
          style: GoogleFonts.firaMono(
            fontWeight: FontWeight.w500,
            color: const Color(0xffced4da),
            fontSize: 30,
          ),
        ),
      ),
      body: Column(
        children: [
          // Summary cards
          Container(
            margin: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${projects.length}',
                          style: GoogleFonts.firaMono(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Total Projects',
                          style: GoogleFonts.firaMono(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${projects.where((p) => p['status'] == 'In Progress').length}',
                          style: GoogleFonts.firaMono(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Active',
                          style: GoogleFonts.firaMono(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '${projects.where((p) => p['status'] == 'Completed').length}',
                          style: GoogleFonts.firaMono(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Completed',
                          style: GoogleFonts.firaMono(
                            fontSize: 12,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Search and filter section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xffD9D2D2),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search projects...",
                      prefixIcon: const Icon(Ionicons.search_outline),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xff2F2E2E),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Ionicons.filter_outline,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Projects list
          Expanded(
            child: ListView.builder(
              itemCount: projects.length,
              itemBuilder: (context, index) {
                final project = projects[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ExpansionTile(
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _getStatusColor(project['status']),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        _getStatusIcon(project['status']),
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    title: Text(
                      project['name'],
                      style: GoogleFonts.firaMono(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project['group'],
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 5),
                        LinearProgressIndicator(
                          value: project['progress'] / 100,
                          backgroundColor: Colors.grey[300],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _getStatusColor(project['status']),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "${project['progress']}% Complete",
                          style: GoogleFonts.firaMono(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getStatusColor(project['status']),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        project['status'],
                        style: GoogleFonts.firaMono(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildDetailRow('Description', project['description']),
                            _buildDetailRow('Start Date', project['startDate']),
                            _buildDetailRow('Expected End', project['expectedEnd']),
                            _buildDetailRow('Budget', '\$${project['budget']}'),
                            _buildDetailRow('Spent', '\$${project['spent']}'),
                            
                            const SizedBox(height: 10),
                            Text(
                              'Team Members:',
                              style: GoogleFonts.firaMono(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 5),
                            Wrap(
                              spacing: 8,
                              children: (project['members'] as List<String>).map((member) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.blue.withOpacity(0.3)),
                                  ),
                                  child: Text(
                                    member,
                                    style: GoogleFonts.firaMono(
                                      fontSize: 12,
                                      color: Colors.blue,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            
                            const SizedBox(height: 10),
                            Text(
                              'Components Used:',
                              style: GoogleFonts.firaMono(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[700],
                              ),
                            ),
                            const SizedBox(height: 5),
                            Wrap(
                              spacing: 8,
                              children: (project['components'] as List<String>).map((component) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.green.withOpacity(0.3)),
                                  ),
                                  child: Text(
                                    component,
                                    style: GoogleFonts.firaMono(
                                      fontSize: 12,
                                      color: Colors.green,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: Implement view details functionality
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('View details functionality coming soon!')),
                                      );
                                    },
                                    icon: const Icon(Icons.info),
                                    label: const Text('Details'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: Implement update status functionality
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Update status functionality coming soon!')),
                                      );
                                    },
                                    icon: const Icon(Icons.edit),
                                    label: const Text('Update'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xff2F2E2E),
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: GoogleFonts.firaMono(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.firaMono(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'In Progress':
        return Colors.blue;
      case 'Planning':
        return Colors.orange;
      case 'On Hold':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'Completed':
        return Icons.check_circle;
      case 'In Progress':
        return Icons.play_circle;
      case 'Planning':
        return Icons.assignment;
      case 'On Hold':
        return Icons.pause_circle;
      default:
        return Icons.info;
    }
  }
}

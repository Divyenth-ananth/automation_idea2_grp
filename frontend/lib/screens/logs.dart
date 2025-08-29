// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class Logs extends StatefulWidget {
  const Logs({super.key});

  @override
  State<Logs> createState() => _LogsState();
}

class _LogsState extends State<Logs> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Placeholder data for visitor logs
  final List<Map<String, dynamic>> visitorLogs = [
    {
      'name': 'John Doe',
      'email': 'john.doe@iittp.ac.in',
      'purpose': 'Component checkout',
      'time': '2024-01-25 14:30:00',
      'duration': '45 minutes',
      'status': 'Active'
    },
    {
      'name': 'Jane Smith',
      'email': 'jane.smith@iittp.ac.in',
      'purpose': 'Project discussion',
      'time': '2024-01-25 13:15:00',
      'duration': '1 hour 20 minutes',
      'status': 'Completed'
    },
    {
      'name': 'Mike Johnson',
      'email': 'mike.johnson@iittp.ac.in',
      'purpose': 'Workshop preparation',
      'time': '2024-01-25 11:00:00',
      'duration': '2 hours 30 minutes',
      'status': 'Completed'
    },
    {
      'name': 'Sarah Wilson',
      'email': 'sarah.wilson@iittp.ac.in',
      'purpose': 'Component return',
      'time': '2024-01-25 10:45:00',
      'duration': '15 minutes',
      'status': 'Completed'
    },
  ];

  // Placeholder data for system logs
  final List<Map<String, dynamic>> systemLogs = [
    {
      'action': 'Component Checkout',
      'user': 'john.doe@iittp.ac.in',
      'component': 'Raspberry Pi 5',
      'time': '2024-01-25 14:30:00',
      'status': 'Success',
      'key': 'ABC123'
    },
    {
      'action': 'Component Return',
      'user': 'sarah.wilson@iittp.ac.in',
      'component': 'ESP32 Board',
      'time': '2024-01-25 10:45:00',
      'status': 'Success',
      'remarks': 'Working perfectly'
    },
    {
      'action': 'Login Attempt',
      'user': 'unknown@email.com',
      'component': 'N/A',
      'time': '2024-01-25 09:20:00',
      'status': 'Failed',
      'key': 'N/A'
    },
    {
      'action': 'Component Request',
      'user': 'jane.smith@iittp.ac.in',
      'component': 'Arduino Nano',
      'time': '2024-01-25 08:15:00',
      'status': 'Pending',
      'key': 'N/A'
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff2F2E2E),
        centerTitle: true,
        title: Text(
          "Logs",
          style: GoogleFonts.firaMono(
            fontWeight: FontWeight.w500,
            color: const Color(0xffced4da),
            fontSize: 30,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.people),
                  const SizedBox(width: 8),
                  Text(
                    'Visitors',
                    style: GoogleFonts.firaMono(fontSize: 14),
                  ),
                ],
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.computer),
                  const SizedBox(width: 8),
                  Text(
                    'System',
                    style: GoogleFonts.firaMono(fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildVisitorLogs(),
          _buildSystemLogs(),
        ],
      ),
    );
  }

  Widget _buildVisitorLogs() {
    return Column(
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
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${visitorLogs.length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Total Visitors',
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
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${visitorLogs.where((log) => log['status'] == 'Active').length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Currently Active',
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

        // Search section
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xffD9D2D2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search visitors...",
              prefixIcon: const Icon(Ionicons.search_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // Visitor logs list
        Expanded(
          child: ListView.builder(
            itemCount: visitorLogs.length,
            itemBuilder: (context, index) {
              final log = visitorLogs[index];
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
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xff2F2E2E),
                    child: Text(
                      log['name'][0].toUpperCase(),
                      style: GoogleFonts.firaMono(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(
                    log['name'],
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        log['email'],
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        "Purpose: ${log['purpose']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        "Time: ${log['time']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        "Duration: ${log['duration']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: log['status'] == 'Active' ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      log['status'],
                      style: GoogleFonts.firaMono(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSystemLogs() {
    return Column(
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
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${systemLogs.where((log) => log['status'] == 'Success').length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Successful',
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
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${systemLogs.where((log) => log['status'] == 'Failed').length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Failed',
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

        // Search section
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xffD9D2D2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search system logs...",
              prefixIcon: const Icon(Ionicons.search_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // System logs list
        Expanded(
          child: ListView.builder(
            itemCount: systemLogs.length,
            itemBuilder: (context, index) {
              final log = systemLogs[index];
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
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: _getActionColor(log['action']),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      _getActionIcon(log['action']),
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  title: Text(
                    log['action'],
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "User: ${log['user']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      if (log['component'] != 'N/A')
                        Text(
                          "Component: ${log['component']}",
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                      Text(
                        "Time: ${log['time']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      if (log['key'] != 'N/A')
                        Text(
                          "Key: ${log['key']}",
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                    ],
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getStatusColor(log['status']),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      log['status'],
                      style: GoogleFonts.firaMono(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Color _getActionColor(String action) {
    switch (action) {
      case 'Component Checkout':
        return Colors.blue;
      case 'Component Return':
        return Colors.green;
      case 'Login Attempt':
        return Colors.orange;
      case 'Component Request':
        return Colors.purple;
      default:
        return const Color(0xff2F2E2E);
    }
  }

  IconData _getActionIcon(String action) {
    switch (action) {
      case 'Component Checkout':
        return Icons.shopping_cart;
      case 'Component Return':
        return Icons.undo;
      case 'Login Attempt':
        return Icons.login;
      case 'Component Request':
        return Icons.request_quote;
      default:
        return Icons.info;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Success':
        return Colors.green;
      case 'Failed':
        return Colors.red;
      case 'Pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

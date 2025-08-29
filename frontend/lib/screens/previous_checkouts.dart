// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class PreviousCheckouts extends StatefulWidget {
  const PreviousCheckouts({super.key});

  @override
  State<PreviousCheckouts> createState() => _PreviousCheckoutsState();
}

class _PreviousCheckoutsState extends State<PreviousCheckouts> {
  // Placeholder data for previous checkouts
  final List<Map<String, dynamic>> previousCheckouts = [
    {
      'component': 'Raspberry Pi 5',
      'quantity': 2,
      'date': '2024-01-15',
      'status': 'Returned',
      'key': 'ABC123',
      'remarks': 'Working perfectly'
    },
    {
      'component': '2.0in TFT Display',
      'quantity': 1,
      'date': '2024-01-10',
      'status': 'Issued',
      'key': 'XYZ789',
      'remarks': 'Currently in use'
    },
    {
      'component': 'ESP32 Development Board',
      'quantity': 3,
      'date': '2024-01-05',
      'status': 'Overdue',
      'key': 'DEF456',
      'remarks': 'Project extension needed'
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
          "Previous Checkouts",
          style: GoogleFonts.firaMono(
            fontWeight: FontWeight.w500,
            color: const Color(0xffced4da),
            fontSize: 30,
          ),
        ),
      ),
      body: Column(
        children: [
          // Search and filter section
          Container(
            margin: const EdgeInsets.all(10),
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
                      hintText: "Search checkouts...",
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
          
          // Checkouts list
          Expanded(
            child: ListView.builder(
              itemCount: previousCheckouts.length,
              itemBuilder: (context, index) {
                final checkout = previousCheckouts[index];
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
                        color: const Color(0xff2F2E2E),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.inventory_2_outlined,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    title: Text(
                      checkout['component'],
                      style: GoogleFonts.firaMono(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text(
                          "Quantity: ${checkout['quantity']} | Date: ${checkout['date']}",
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          "Key: ${checkout['key']}",
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        if (checkout['remarks'] != null)
                          Text(
                            "Remarks: ${checkout['remarks']}",
                            style: GoogleFonts.firaMono(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                    trailing: Container(
                      constraints: const BoxConstraints(maxHeight: 60),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: _getStatusColor(checkout['status']),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              checkout['status'],
                              style: GoogleFonts.firaMono(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (checkout['status'] == 'Issued' || checkout['status'] == 'Overdue')
                                GestureDetector(
                                  onTap: () {
                                    // TODO: Implement return functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Return functionality coming soon!')),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: const Icon(
                                      Icons.undo,
                                      color: Colors.white,
                                      size: 14,
                                    ),
                                  ),
                                ),
                              const SizedBox(width: 3),
                              GestureDetector(
                                onTap: () {
                                  // TODO: Implement report functionality
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Report functionality coming soon!')),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    color: Colors.orange,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: const Icon(
                                    Icons.report,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Returned':
        return Colors.green;
      case 'Issued':
        return Colors.blue;
      case 'Overdue':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}

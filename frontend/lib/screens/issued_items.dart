// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class IssuedItems extends StatefulWidget {
  const IssuedItems({super.key});

  @override
  State<IssuedItems> createState() => _IssuedItemsState();
}

class _IssuedItemsState extends State<IssuedItems> {
  // Placeholder data for issued items
  final List<Map<String, dynamic>> issuedItems = [
    {
      'component': 'Raspberry Pi 4B',
      'quantity': 1,
      'issuedTo': 'John Doe',
      'email': 'john.doe@iittp.ac.in',
      'issueDate': '2024-01-20',
      'expectedReturn': '2024-02-20',
      'key': 'RPI001',
      'project': 'Smart Home Automation'
    },
    {
      'component': 'ESP32 Development Board',
      'quantity': 2,
      'issuedTo': 'Jane Smith',
      'email': 'jane.smith@iittp.ac.in',
      'issueDate': '2024-01-18',
      'expectedReturn': '2024-02-18',
      'key': 'ESP002',
      'project': 'IoT Weather Station'
    },
    {
      'component': '2.0in TFT Display',
      'quantity': 1,
      'issuedTo': 'Mike Johnson',
      'email': 'mike.johnson@iittp.ac.in',
      'issueDate': '2024-01-15',
      'expectedReturn': '2024-02-15',
      'key': 'TFT003',
      'project': 'Digital Dashboard'
    },
    {
      'component': 'Arduino Uno',
      'quantity': 3,
      'issuedTo': 'Sarah Wilson',
      'email': 'sarah.wilson@iittp.ac.in',
      'issueDate': '2024-01-12',
      'expectedReturn': '2024-02-12',
      'key': 'ARDUINO004',
      'project': 'Robotics Workshop'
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
          "Issued Items",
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
                          '${issuedItems.length}',
                          style: GoogleFonts.firaMono(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Total Issued',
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
                          '${issuedItems.where((item) => _isOverdue(item['expectedReturn'])).length}',
                          style: GoogleFonts.firaMono(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Overdue',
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
                      hintText: "Search issued items...",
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

          // Issued items list
          Expanded(
            child: ListView.builder(
              itemCount: issuedItems.length,
              itemBuilder: (context, index) {
                final item = issuedItems[index];
                final isOverdue = _isOverdue(item['expectedReturn']);
                
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: isOverdue ? Border.all(color: Colors.red, width: 2) : null,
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
                      item['component'],
                      style: GoogleFonts.firaMono(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Issued to: ${item['issuedTo']}",
                          style: GoogleFonts.firaMono(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          "Key: ${item['key']}",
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
                        color: isOverdue ? Colors.red : Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        isOverdue ? 'OVERDUE' : 'ISSUED',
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
                            _buildDetailRow('Quantity', '${item['quantity']}'),
                            _buildDetailRow('Email', item['email']),
                            _buildDetailRow('Issue Date', item['issueDate']),
                            _buildDetailRow('Expected Return', item['expectedReturn']),
                            _buildDetailRow('Project', item['project']),
                            if (isOverdue) ...[
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.red),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.warning, color: Colors.red),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'This item is overdue! Please contact the user.',
                                        style: GoogleFonts.firaMono(
                                          fontSize: 14,
                                          color: Colors.red,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: Implement contact user functionality
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Contact functionality coming soon!')),
                                      );
                                    },
                                    icon: const Icon(Icons.email),
                                    label: const Text('Contact'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xff2F2E2E),
                                      foregroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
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

  bool _isOverdue(String expectedReturn) {
    final expectedDate = DateTime.parse(expectedReturn);
    final today = DateTime.now();
    return today.isAfter(expectedDate);
  }
}

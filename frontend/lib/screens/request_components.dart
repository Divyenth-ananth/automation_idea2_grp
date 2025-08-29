// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class RequestComponents extends StatefulWidget {
  const RequestComponents({super.key});

  @override
  State<RequestComponents> createState() => _RequestComponentsState();
}

class _RequestComponentsState extends State<RequestComponents> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController componentNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController purposeController = TextEditingController();
  final TextEditingController urgencyController = TextEditingController();

  // Placeholder data for existing requests
  final List<Map<String, dynamic>> existingRequests = [
    {
      'component': 'Arduino Nano',
      'description': 'Small form factor Arduino for compact projects',
      'quantity': 5,
      'purpose': 'IoT Workshop',
      'urgency': 'High',
      'status': 'Pending',
      'date': '2024-01-25',
      'requestedBy': 'john.doe@iittp.ac.in'
    },
    {
      'component': 'Raspberry Pi Camera Module',
      'description': 'High-quality camera for computer vision projects',
      'quantity': 2,
      'purpose': 'Computer Vision Research',
      'urgency': 'Medium',
      'status': 'Approved',
      'date': '2024-01-24',
      'requestedBy': 'jane.smith@iittp.ac.in'
    },
    {
      'component': 'ESP32 Development Kit',
      'description': 'WiFi-enabled microcontroller for IoT projects',
      'quantity': 10,
      'purpose': 'IoT Course',
      'urgency': 'High',
      'status': 'Denied',
      'date': '2024-01-23',
      'requestedBy': 'mike.johnson@iittp.ac.in'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: const Color(0xff2F2E2E),
          centerTitle: true,
          title: Text(
            "Request Components",
            style: GoogleFonts.firaMono(
              fontWeight: FontWeight.w500,
              color: const Color(0xffced4da),
              fontSize: 30,
            ),
          ),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'New Request'),
              Tab(text: 'My Requests'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildNewRequestTab(),
            _buildMyRequestsTab(),
          ],
        ),
      ),
    );
  }

  Widget _buildNewRequestTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Form header
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xffD9D2D2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.add_circle_outline,
                    color: const Color(0xff2F2E2E),
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Submit New Component Request',
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Component Name
            Text(
              'Component Name *',
              style: GoogleFonts.firaMono(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: componentNameController,
              decoration: InputDecoration(
                hintText: 'e.g., Raspberry Pi 5, Arduino Nano',
                prefixIcon: const Icon(Icons.inventory_2_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter component name';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Description
            Text(
              'Description *',
              style: GoogleFonts.firaMono(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: descriptionController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Describe the component specifications, features, etc.',
                prefixIcon: const Icon(Icons.description_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter description';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Quantity
            Text(
              'Quantity Required *',
              style: GoogleFonts.firaMono(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: quantityController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'e.g., 5',
                prefixIcon: const Icon(Icons.numbers),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter quantity';
                }
                if (int.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Purpose
            Text(
              'Purpose/Project *',
              style: GoogleFonts.firaMono(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: purposeController,
              decoration: InputDecoration(
                hintText: 'e.g., IoT Workshop, Research Project',
                prefixIcon: const Icon(Icons.assignment_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter purpose';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Urgency
            Text(
              'Urgency Level *',
              style: GoogleFonts.firaMono(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.priority_high),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              value: urgencyController.text.isEmpty ? null : urgencyController.text,
              items: ['Low', 'Medium', 'High', 'Critical']
                  .map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  urgencyController.text = newValue ?? '';
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select urgency level';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // TODO: Implement submit functionality
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Request submitted successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    // Clear form
                    componentNameController.clear();
                    descriptionController.clear();
                    quantityController.clear();
                    purposeController.clear();
                    urgencyController.clear();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff2F2E2E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  'Submit Request',
                  style: GoogleFonts.firaMono(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyRequestsTab() {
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
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${existingRequests.length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Total Requests',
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
                        '${existingRequests.where((req) => req['status'] == 'Pending').length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Pending',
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
              hintText: "Search requests...",
              prefixIcon: const Icon(Ionicons.search_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // Requests list
        Expanded(
          child: ListView.builder(
            itemCount: existingRequests.length,
            itemBuilder: (context, index) {
              final request = existingRequests[index];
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
                      color: _getUrgencyColor(request['urgency']),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.request_quote_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  title: Text(
                    request['component'],
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Quantity: ${request['quantity']}",
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      Text(
                        "Date: ${request['date']}",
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
                      color: _getStatusColor(request['status']),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      request['status'],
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
                          _buildDetailRow('Description', request['description']),
                          _buildDetailRow('Purpose', request['purpose']),
                          _buildDetailRow('Urgency', request['urgency']),
                          _buildDetailRow('Requested By', request['requestedBy']),
                          const SizedBox(height: 15),
                          if (request['status'] == 'Pending')
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      // TODO: Implement edit functionality
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Edit functionality coming soon!')),
                                      );
                                    },
                                    icon: const Icon(Icons.edit),
                                    label: const Text('Edit'),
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
                                      // TODO: Implement cancel functionality
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(content: Text('Cancel functionality coming soon!')),
                                      );
                                    },
                                    icon: const Icon(Icons.cancel),
                                    label: const Text('Cancel'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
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
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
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

  Color _getUrgencyColor(String urgency) {
    switch (urgency) {
      case 'Critical':
        return Colors.red;
      case 'High':
        return Colors.orange;
      case 'Medium':
        return Colors.yellow;
      case 'Low':
        return Colors.green;
      default:
        return const Color(0xff2F2E2E);
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Approved':
        return Colors.green;
      case 'Denied':
        return Colors.red;
      case 'Pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

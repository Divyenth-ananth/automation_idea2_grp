// necessary imports
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

class ClubMembers extends StatefulWidget {
  const ClubMembers({super.key});

  @override
  State<ClubMembers> createState() => _ClubMembersState();
}

class _ClubMembersState extends State<ClubMembers> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Placeholder data for club members
  final List<Map<String, dynamic>> members = [
    {
      'name': 'John Doe',
      'email': 'john.doe@iittp.ac.in',
      'role': 'Club Head',
      'department': 'Computer Science',
      'year': '3rd Year',
      'phone': '+91 98765 43210',
      'interests': ['IoT', 'Robotics', 'AI'],
      'projects': ['Smart Home Automation', 'Weather Station'],
      'joinDate': '2022-09-01',
      'status': 'Active'
    },
    {
      'name': 'Jane Smith',
      'email': 'jane.smith@iittp.ac.in',
      'role': 'Member',
      'department': 'Electronics',
      'year': '2nd Year',
      'phone': '+91 98765 43211',
      'interests': ['Embedded Systems', 'IoT'],
      'projects': ['Computer Vision Robot'],
      'joinDate': '2023-01-15',
      'status': 'Active'
    },
    {
      'name': 'Mike Johnson',
      'email': 'mike.johnson@iittp.ac.in',
      'role': 'Member',
      'department': 'Computer Science',
      'year': '3rd Year',
      'phone': '+91 98765 43212',
      'interests': ['Machine Learning', 'Computer Vision'],
      'projects': ['Smart Home Automation'],
      'joinDate': '2022-10-10',
      'status': 'Active'
    },
    {
      'name': 'Sarah Wilson',
      'email': 'sarah.wilson@iittp.ac.in',
      'role': 'Vice Head',
      'department': 'Electronics',
      'year': '4th Year',
      'phone': '+91 98765 43213',
      'interests': ['Robotics', 'Control Systems'],
      'projects': ['Computer Vision Robot', 'Smart Agriculture'],
      'joinDate': '2021-08-20',
      'status': 'Active'
    },
    {
      'name': 'David Lee',
      'email': 'david.lee@iittp.ac.in',
      'role': 'Member',
      'department': 'Computer Science',
      'year': '2nd Year',
      'phone': '+91 98765 43214',
      'interests': ['Web Development', 'IoT'],
      'projects': ['Weather Station Network'],
      'joinDate': '2023-03-05',
      'status': 'Active'
    },
    {
      'name': 'Lisa Chen',
      'email': 'lisa.chen@iittp.ac.in',
      'role': 'Member',
      'department': 'Electronics',
      'year': '3rd Year',
      'phone': '+91 98765 43215',
      'interests': ['Signal Processing', 'IoT'],
      'projects': ['Weather Station Network'],
      'joinDate': '2022-11-12',
      'status': 'Active'
    },
  ];

  // Placeholder data for club heads
  final List<Map<String, dynamic>> heads = [
    {
      'name': 'Dr. Robert Brown',
      'email': 'robert.brown@iittp.ac.in',
      'role': 'Faculty Advisor',
      'department': 'Computer Science',
      'phone': '+91 98765 43200',
      'office': 'Room 301, CS Block',
      'specialization': 'IoT, Embedded Systems',
      'joinDate': '2020-01-01',
      'status': 'Active'
    },
    {
      'name': 'Prof. Emily Davis',
      'email': 'emily.davis@iittp.ac.in',
      'role': 'Co-Advisor',
      'department': 'Electronics',
      'phone': '+91 98765 43201',
      'office': 'Room 205, ECE Block',
      'specialization': 'Robotics, Control Systems',
      'joinDate': '2021-06-01',
      'status': 'Active'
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
          "Club Members",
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
                    'Members',
                    style: GoogleFonts.firaMono(fontSize: 14),
                  ),
                ],
              ),
            ),
            Tab(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.admin_panel_settings),
                  const SizedBox(width: 8),
                  Text(
                    'Heads',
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
          _buildMembersTab(),
          _buildHeadsTab(),
        ],
      ),
    );
  }

  Widget _buildMembersTab() {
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
                        '${members.length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Total Members',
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
                        '${members.where((m) => m['role'] == 'Club Head' || m['role'] == 'Vice Head').length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Club Heads',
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
              hintText: "Search members...",
              prefixIcon: const Icon(Ionicons.search_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // Members list
        Expanded(
          child: ListView.builder(
            itemCount: members.length,
            itemBuilder: (context, index) {
              final member = members[index];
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
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: _getRoleColor(member['role']),
                    child: Text(
                      member['name'][0].toUpperCase(),
                      style: GoogleFonts.firaMono(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  title: Text(
                    member['name'],
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member['role'],
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: _getRoleColor(member['role']),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "${member['department']} - ${member['year']}",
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
                      color: member['status'] == 'Active' ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      member['status'],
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
                          _buildDetailRow('Email', member['email']),
                          _buildDetailRow('Phone', member['phone']),
                          _buildDetailRow('Join Date', member['joinDate']),
                          
                          const SizedBox(height: 10),
                          Text(
                            'Interests:',
                            style: GoogleFonts.firaMono(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Wrap(
                            spacing: 8,
                            children: (member['interests'] as List<String>).map((interest) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                                ),
                                child: Text(
                                  interest,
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
                            'Projects:',
                            style: GoogleFonts.firaMono(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(height: 5),
                          Wrap(
                            spacing: 8,
                            children: (member['projects'] as List<String>).map((project) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.green.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.green.withOpacity(0.3)),
                                ),
                                child: Text(
                                  project,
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
                                    // TODO: Implement contact functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Contact functionality coming soon!')),
                                    );
                                  },
                                  icon: const Icon(Icons.email),
                                  label: const Text('Contact'),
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
                                    // TODO: Implement view profile functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('View profile functionality coming soon!')),
                                    );
                                  },
                                  icon: const Icon(Icons.person),
                                  label: const Text('Profile'),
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
    );
  }

  Widget _buildHeadsTab() {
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
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${heads.length}',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Faculty Heads',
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
                        '2',
                        style: GoogleFonts.firaMono(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        'Departments',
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
              hintText: "Search faculty heads...",
              prefixIcon: const Icon(Ionicons.search_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),

        // Heads list
        Expanded(
          child: ListView.builder(
            itemCount: heads.length,
            itemBuilder: (context, index) {
              final head = heads[index];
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
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.purple,
                    child: Text(
                      head['name'][0].toUpperCase(),
                      style: GoogleFonts.firaMono(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  title: Text(
                    head['name'],
                    style: GoogleFonts.firaMono(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        head['role'],
                        style: GoogleFonts.firaMono(
                          fontSize: 14,
                          color: Colors.purple,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        head['department'],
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
                      color: head['status'] == 'Active' ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      head['status'],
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
                          _buildDetailRow('Email', head['email']),
                          _buildDetailRow('Phone', head['phone']),
                          _buildDetailRow('Office', head['office']),
                          _buildDetailRow('Specialization', head['specialization']),
                          _buildDetailRow('Join Date', head['joinDate']),
                          
                          const SizedBox(height: 15),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    // TODO: Implement contact functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Contact functionality coming soon!')),
                                    );
                                  },
                                  icon: const Icon(Icons.email),
                                  label: const Text('Contact'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.purple,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    // TODO: Implement schedule meeting functionality
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('Schedule meeting functionality coming soon!')),
                                    );
                                  },
                                  icon: const Icon(Icons.schedule),
                                  label: const Text('Schedule'),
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

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Club Head':
        return Colors.red;
      case 'Vice Head':
        return Colors.orange;
      case 'Member':
        return Colors.blue;
      default:
        return const Color(0xff2F2E2E);
    }
  }
}

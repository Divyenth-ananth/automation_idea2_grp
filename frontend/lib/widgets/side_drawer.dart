// necessary imports
import 'package:flutter/material.dart';
import 'package:frontend/screens/add_component.dart';
import 'package:frontend/screens/checkout.dart';
import 'package:frontend/screens/previous_checkouts.dart';
import 'package:frontend/screens/issued_items.dart';
import 'package:frontend/screens/logs.dart';
import 'package:frontend/screens/request_components.dart';
import 'package:frontend/screens/project_status.dart';
import 'package:frontend/screens/club_members.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';

// relative imports
class SideDrawer extends StatelessWidget {
  const SideDrawer({super.key});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xff2F2E2E),
              ),
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Row(
                    children: [
                      const SizedBox(
                        width: 18,
                      ),
                    ],
                  )
                ],
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return AddComponent();
                }));
              },
              leading: const Icon(
                Icons.bubble_chart,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Add Component',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return CheckoutView();
                }));
              },
              leading: const Icon(
                Icons.shopping_cart_checkout,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Checkouts',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return PreviousCheckouts();
                }));
              },
              leading: const Icon(
                Icons.history,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Previous Checkouts',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return IssuedItems();
                }));
              },
              leading: const Icon(
                Icons.inventory_2_outlined,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Issued Items',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return Logs();
                }));
              },
              leading: const Icon(
                Icons.ios_share_rounded,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Logs',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return RequestComponents();
                }));
              },
              leading: const Icon(
                Icons.request_quote_outlined,
                size: 25,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Request Components',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return ProjectStatus();
                }));
              },
              leading: const Icon(
                Icons.assignment,
                size: 25,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Project Status',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return ClubMembers();
                }));
              },
              leading: const Icon(
                Icons.people,
                size: 26,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Club Members',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
            ListTile(
              onTap: () {
                // Navigate to a placeholder screen for Settings
                Navigator.of(context).push(MaterialPageRoute(builder: (ctx) {
                  return Scaffold(
                    appBar: AppBar(
                      title: Text(
                        'Settings',
                        style: GoogleFonts.firaMono(
                          fontWeight: FontWeight.w400,
                          color: const Color(0xffced4da),
                          fontSize: 30,
                        ),
                      ),
                      backgroundColor: const Color(0xff2F2E2E),
                      iconTheme: const IconThemeData(color: Colors.white),
                    ),
                    body: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Ionicons.settings_sharp,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Settings',
                            style: GoogleFonts.firaMono(
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'This feature is coming soon!',
                            style: GoogleFonts.firaMono(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }));
              },
              leading: const Icon(
                Ionicons.settings_sharp,
                size: 25,
                color: Color(0xff2F2E2E),
              ),
              title: Text(
                'Settings',
                style: GoogleFonts.firaMono(
                    fontWeight: FontWeight.w400,
                    fontSize: 25,
                    color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

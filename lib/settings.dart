import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool notifications = true;
  bool locationAccess = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile Section
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF0D1B2A),
                child: Icon(Icons.person, color: Colors.white),
              ),
              title: const Text("User Account"),
              subtitle: const Text("Manage your profile and preferences"),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // Navigate to profile page
              },
            ),
          ),
          const SizedBox(height: 20),

          // Theme Section
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: SwitchListTile(
              title: const Text("Dark Mode"),
              subtitle: const Text("Enable dark theme for the app"),
              secondary: const Icon(Icons.dark_mode, color: Color(0xFF0D1B2A)),
              value: darkMode,
              onChanged: (value) {
                setState(() {
                  darkMode = value;
                });
              },
            ),
          ),
          const SizedBox(height: 20),

          // Notifications Section
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: SwitchListTile(
              title: const Text("Notifications"),
              subtitle: const Text("Receive updates and alerts"),
              secondary: const Icon(Icons.notifications, color: Color(0xFF0D1B2A)),
              value: notifications,
              onChanged: (value) {
                setState(() {
                  notifications = value;
                });
              },
            ),
          ),
          const SizedBox(height: 20),

          // Location Section
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: SwitchListTile(
              title: const Text("Location Access"),
              subtitle: const Text("Allow app to access your location"),
              secondary: const Icon(Icons.location_on, color: Color(0xFF0D1B2A)),
              value: locationAccess,
              onChanged: (value) {
                setState(() {
                  locationAccess = value;
                });
              },
            ),
          ),
          const SizedBox(height: 20),

          // Extra ListTiles Section
          Card(
            elevation: 6,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language, color: Color(0xFF0D1B2A)),
                  title: const Text("Language"),
                  subtitle: const Text("Change app language"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // Navigate to language settings
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.privacy_tip, color: Color(0xFF0D1B2A)),
                  title: const Text("Privacy Policy"),
                  subtitle: const Text("View privacy and terms"),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // Navigate to privacy policy
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Logout Button
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Logged out successfully")),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0D1B2A),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.logout, color: Colors.white),
            label: const Text(
              "Logout",
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
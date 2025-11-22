import 'package:bionz_trade/pages/auth/signup_screen.dart';
import 'package:bionz_trade/pages/plan/setiing/about_us.dart';
import 'package:bionz_trade/pages/plan/setiing/change_capital.dart';
import 'package:bionz_trade/pages/plan/setiing/risk_managemnt.dart';
import 'package:bionz_trade/pages/profile/profile_screen.dart';
import 'package:flutter/material.dart';

class AppSettingsPage extends StatelessWidget {
  const AppSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF163A71),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                child: ListView(
                  padding: const EdgeInsets.only(top: 10),
                  children: [
                    _buildSettingItem(
                      icon: Icons.person_outline,
                      label: "Edit Account",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const StartingCapitalPage()),
                        );
                      },
                    ),
                    _buildSettingItem(
                      icon: Icons.savings_outlined,
                      label: "Change Your Starting Capital",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const StartingCapitalPage()),
                        );
                      },
                    ),
                    _buildSettingItem(
                      icon: Icons.show_chart_outlined,
                      label: "How To Trade With Risk Management",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const RiskManagementPage()),
                        );
                      },
                    ),
                    _buildSettingItem(
                      icon: Icons.lock_open_outlined,
                      label: "Ruls & Guid Lines",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ProfileContent()),
                        );
                      },
                    ),
                    _buildSettingItem(
                      icon: Icons.group_outlined,
                      label: "About Us",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const AboutUsPage()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------------------
  // HEADER AREA
  // -------------------------------
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, size: 28, color: Colors.white),
          ),
          const SizedBox(width: 20),
          const Text(
            "APP Settings",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }

  // -------------------------------
  // ONE SETTING ROW ITEM
  // -------------------------------
  Widget _buildSettingItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, size: 30, color: Colors.black),
          title: Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
          onTap: onTap,
        ),
        const Divider(height: 1, thickness: 0.5),
      ],
    );
  }
}

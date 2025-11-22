import 'package:bionz_trade/pages/plan/calculater.dart';
import 'package:bionz_trade/pages/plan/setiing/app_setting.dart';
import 'package:bionz_trade/pages/plan/unlock_features.dart';
import 'package:flutter/material.dart';

class TradingDashboard extends StatelessWidget {
  const TradingDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            _buildProfileCard(),
            const SizedBox(height: 20),
            _buildTradingPlanCard(),
            const SizedBox(height: 30),

            _buildUpgradeButton(context),

            const Spacer(),
            _buildBottomBar(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ----------------------------
  // HEADER
  // ----------------------------
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, size: 28),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.notifications_none,
                    size: 28, color: Colors.black),
              ),
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text("15",
                      style: TextStyle(color: Colors.white, fontSize: 12)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  // ----------------------------
  // PROFILE CARD
  // ----------------------------
  Widget _buildProfileCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF163A71),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white54,
                  child: Icon(Icons.person, size: 35, color: Colors.white),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text("Bionz Dimo Trader",
                        style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 5),
                    Text("User ID - BL56892",
                        style: TextStyle(color: Colors.white70)),
                  ],
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _InfoItem(title: "Starting Capital", value: "\$100"),
                _InfoItem(title: "Current Amount", value: "\$300"),
                _InfoItem(title: "Profit/Loss", value: "\$200"),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _actionBtn("Add Profit +", Colors.green),
                _actionBtn("Add Loss -", Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------
  // TRADING PLAN CARD
  // ----------------------------
  Widget _buildTradingPlanCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF163A71),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          children: [
            const Text("Your Trading Plan",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("\$100", style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _TradeColumn(titleTop: "\$40", titleBottom: "Future Trading"),
                _TradeColumn(titleTop: "\$60", titleBottom: "Spot Trading"),
              ],
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _TradeColumn(titleTop: "\$4", titleBottom: "Per Trade"),
                _TradeColumn(titleTop: "\$10", titleBottom: "Per Coin"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ----------------------------
  // UPGRADE BUTTON
  // ----------------------------
  Widget _buildUpgradeButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const UpgradePage(),
            ));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.2),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Text(
          "Upgrade to unlock all features.",
          style: TextStyle(
              color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 14),
        ),
      ),
    );
  }

  // ----------------------------
  // BOTTOM NAV BAR
  // ----------------------------
  Widget _buildBottomBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(
              blurRadius: 10, color: Colors.black12, offset: Offset(0, 3))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _BottomItem(
            icon: Icons.calculate,
            label: "Calculator",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProfitLossCalculatorScreen(),
                ),
              );
            },
          ),
          _BottomItem(
            icon: Icons.settings,
            label: "Settings",
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AppSettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // BUTTON STYLE
  static Widget _actionBtn(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }
}

// ---------------------------------------------
// REUSABLE WIDGETS
// ---------------------------------------------
class _InfoItem extends StatelessWidget {
  final String title, value;
  const _InfoItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _TradeColumn extends StatelessWidget {
  final String titleTop, titleBottom;
  const _TradeColumn({required this.titleTop, required this.titleBottom});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(titleTop,
            style: const TextStyle(
                color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5),
        Text(titleBottom, style: const TextStyle(color: Colors.white70)),
      ],
    );
  }
}

class _BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _BottomItem({
    required this.icon,
    required this.label,
    required this.onTap,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: Colors.black87),
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

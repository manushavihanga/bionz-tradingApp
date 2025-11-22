import 'package:flutter/material.dart';

class UpgradePage extends StatelessWidget {
  const UpgradePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BACK BUTTON
            Padding(
              padding: const EdgeInsets.only(left: 15, top: 10),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 28),
              ),
            ),
            const SizedBox(height: 20),

            // TITLE
            const Center(
              child: Text(
                "Upgrade to unlock\nall features.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFD4A742),
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // VIP MEMBERSHIP CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.black54, width: 1.2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "VIP MEMBERSHIP",
                      style: TextStyle(
                        fontSize: 20,
                        letterSpacing: 1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PRICE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: const [
                        Text(
                          "\$",
                          style: TextStyle(
                              fontSize: 22, fontWeight: FontWeight.w600),
                        ),
                        Text(
                          "5",
                          style: TextStyle(
                              fontSize: 48, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "/mo",
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // FEATURES LIST
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _featureItem("All Signals Unlock"),
                        _featureItem("Loss/ Profit Calculator Unlock"),
                        _featureItem("Analytics & Predictions"),
                        _featureItem("3 Times Custom Support"),
                        _featureItem("News And Announcement"),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // BUTTON
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text(
                          "Upgrade Now",
                          style:
                              TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------
// REUSABLE FEATURE ITEM WIDGET
// ------------------------------------------
class _featureItem extends StatelessWidget {
  final String text;
  const _featureItem(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 8, color: Colors.grey),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

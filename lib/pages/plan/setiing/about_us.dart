import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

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
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),
                child: SingleChildScrollView(
                  child: const Text(
                    """
Our brand, Bionz, has over 4 years of experience in crypto trading. During this time, we have analyzed market trends, price movements, and patterns to provide our users with research-based trading signals.
Protecting our users from market volatility and potential risks is our top priority. Every signal we provide is backed by careful analysis and trading experience. While we offer guidance, we always take market fluctuations and possible losses into account to help safeguard our users’ capital.
With Bionz, users can make more informed trading decisions within a structured and disciplined trading environment. Our mission is to make the crypto trading experience safer, transparent, and more effective for everyone.
We are also committed to sharing the latest updates, market trends, and educational insights, enabling our users to improve their trading skills and knowledge continuously.
                    """,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //----------------------
  // Header UI
  //----------------------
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
            "About Us",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

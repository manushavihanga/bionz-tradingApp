import 'package:flutter/material.dart';

class RiskManagementPage extends StatelessWidget {
  const RiskManagementPage({super.key});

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
Risk Management

1. Capital Allocation:
• Use only 1%–5% of your total capital per trade.
• Balance allocation between Futures and Spot trades to manage high-risk and low-risk exposure.

2. Stop-Loss and Take-Profit Guidelines:
• Set a stop-loss level for each trade (e.g., 2%–3% of capital loss limit).
• Set take-profit targets to secure gains.

3. Diversification:
• Do not invest your entire capital in a single coin.
• Spread investments across at least 3–5 coins to reduce risk.

4. Trade Frequency and Monitoring:
• Avoid excessive trading.
• Review your trading plan daily or weekly.

5. Emotional Discipline:
• Do not panic when facing losses.
• Follow your trading plan and avoid impulsive decisions.


Tips for Safe Trading:
• Only trade with funds you can afford to lose.
• Stick to your plan and avoid chasing losses.
• Always review market conditions before entering trades.


Note:
Only invest funds you can afford to lose. This trading plan adapts to your capital. Follow the app's guidelines and trade responsibly.

Trade responsibly and protect your capital. Following the trading plan and app rules can help reduce potential losses. However, all responsibility for your funds rests with you. We do not assume any liability for losses.
                    """,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.55,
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
  // HEADER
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
            "Risk Management",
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

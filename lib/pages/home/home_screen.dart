import 'package:bionz_trade/pages/analyze/analyze_screen.dart';
import 'package:bionz_trade/pages/auth/login_screen.dart';
import 'package:bionz_trade/pages/auth/signup_screen.dart';
import 'package:bionz_trade/pages/news/news_screen.dart';
import 'package:bionz_trade/pages/plan/setiing/app_setting.dart';
import 'package:bionz_trade/pages/plan/trading_plan.dart';
import 'package:bionz_trade/pages/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:async';
import 'dart:math';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<TradeItem> _allTrades = [];
  TradeMode _selectedTradeMode = TradeMode.future;

  // Bionz Brand Colors
  static const Color darkNavy = Color(0xFF0f1c32);
  static const Color mediumNavy = Color(0xFF1a2942);
  static const Color lightNavy = Color(0xFF2a3952);
  static const Color bionzOrange = Color(0xFFff9833);
  static const Color lightOrange = Color(0xFFffb366);

  @override
  void initState() {
    super.initState();
    _generateDemoTrades();
    Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _updateTradePrices();
        });
      }
    });
  }

  void _generateDemoTrades() {
    _allTrades.addAll([
      // Future Trades
      TradeItem(
        pair: 'XRP/USDT',
        amount: 10,
        leverage: 2,
        type: TradeType.sell,
        mode: TradeMode.future,
        wins: 2,
        losses: 0,
        timeAgo: 'Now',
        basePrice: 0.5234,
      ),
      TradeItem(
        pair: 'BTC/USDT',
        amount: 10,
        leverage: 5,
        type: TradeType.buy,
        mode: TradeMode.future,
        wins: 11,
        losses: 2,
        timeAgo: '20 Min Ago',
        basePrice: 43250.80,
      ),
      TradeItem(
        pair: 'ETH/USDT',
        amount: 10,
        leverage: 3,
        type: TradeType.buy,
        mode: TradeMode.future,
        wins: 2,
        losses: 0,
        timeAgo: '1 Hour Ago',
        basePrice: 2280.45,
      ),
      // Spot Trades
      TradeItem(
        pair: 'ADA/USDT',
        amount: 10,
        leverage: 1,
        type: TradeType.sell,
        mode: TradeMode.spot,
        wins: 2,
        losses: 1,
        timeAgo: '5 Min Ago',
        basePrice: 0.3456,
      ),
      TradeItem(
        pair: 'AVX/USDT',
        amount: 10,
        leverage: 1,
        type: TradeType.buy,
        mode: TradeMode.spot,
        wins: 1,
        losses: 5,
        timeAgo: '30 Min Ago',
        basePrice: 35.67,
      ),
      TradeItem(
        pair: 'SOL/USDT',
        amount: 10,
        leverage: 1,
        type: TradeType.buy,
        mode: TradeMode.spot,
        wins: 5,
        losses: 1,
        timeAgo: '2 Hours Ago',
        basePrice: 98.45,
      ),
    ]);
  }

  List<TradeItem> get _filteredTrades {
    return _allTrades
        .where((trade) => trade.mode == _selectedTradeMode)
        .toList();
  }

  void _updateTradePrices() {
    final random = Random();
    for (var trade in _allTrades) {
      final change = (random.nextDouble() - 0.5) * 0.02;
      trade.basePrice = trade.basePrice * (1 + change);
    }
  }

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error logging out: $e'),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: lightNavy,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Logout',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to logout?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.white.withOpacity(0.7)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: bionzOrange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Logout',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: darkNavy,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [darkNavy, mediumNavy],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: _selectedIndex == 0
                    ? _buildHomeContent()
                    : _selectedIndex == 1
                    ? const NewsContent()
                    : _selectedIndex == 2
                    ? const AnalyzeContent()
                    : const ProfileContent(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: lightNavy.withOpacity(0.5),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
        ),
      ),
      child: Row(
        children: [
          // =================== HAMBURGER MENU ICON ===================

          // =================== APP LOGO ===================
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: bionzOrange.withOpacity(0.1),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/Untitled-1_1.png',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // =================== TITLE ===================
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'BIONZ',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  'Trading Platform',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ),

          // =================== NOTIFICATION ICON ===================
          Stack(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: darkNavy.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: Colors.white,
                  size: 24,
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: bionzOrange,
                    shape: BoxShape.circle,
                    border: Border.all(color: lightNavy, width: 2),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 10),

          // =================== PROFILE DROPDOWN MENU ===================
          // =================== MENU DROPDOWN (3-line icon) ===================
          PopupMenuButton<String>(
            offset: const Offset(0, 50),
            color: lightNavy.withOpacity(0.9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == 'my_plan') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TradingDashboard(),
                  ),
                );
              } else if (value == 'settings') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AppSettingsPage()),
                );
              } else if (value == 'logout') {
                _showLogoutDialog(); // your logout function
              }
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: darkNavy.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: const Icon(
                Icons.menu, // <--- YOUR 3-LINE MENU ICON
                color: Colors.white,
                size: 24,
              ),
            ),
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'my_plan',
                child: Row(
                  children: [
                    Icon(Icons.trending_up, color: Colors.white, size: 18),
                    SizedBox(width: 10),
                    Text("My Plan", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.white, size: 18),
                    SizedBox(width: 10),
                    Text("Settings", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Row(
                  children: [
                    Icon(Icons.logout, color: Colors.redAccent, size: 18),
                    SizedBox(width: 10),
                    Text("Logout", style: TextStyle(color: Colors.redAccent)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Trade Mode Selector Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF1a2942),
                        Color(0xFF0f1c32),
                        Color(0xFF2a3952),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: bionzOrange.withOpacity(0.1),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: bionzOrange.withOpacity(0.1),
                        blurRadius: 30,
                        offset: const Offset(0, 15),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Trading Mode',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: _buildQuickAction(
                              'Future',
                              Icons.rocket_launch_outlined,
                              TradeMode.future,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildQuickAction(
                              'Spot',
                              Icons.show_chart,
                              TradeMode.spot,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          _selectedTradeMode == TradeMode.future
                              ? 'Future Trades'
                              : 'Spot Trades',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: bionzOrange.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: bionzOrange.withOpacity(0.5),
                            ),
                          ),
                          child: Text(
                            '${_filteredTrades.length}',
                            style: const TextStyle(
                              color: bionzOrange,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          Text(
                            'See All',
                            style: TextStyle(
                              color: bionzOrange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: bionzOrange,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: _filteredTrades.isEmpty
              ? SliverToBoxAdapter(
                  child: Container(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.inbox_outlined,
                          size: 80,
                          color: Colors.white.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No ${_selectedTradeMode == TradeMode.future ? "Future" : "Spot"} Trades',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => _buildTradeCard(_filteredTrades[index]),
                    childCount: _filteredTrades.length,
                  ),
                ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 20)),
      ],
    );
  }

  Widget _buildQuickAction(String label, IconData icon, TradeMode mode) {
    final isSelected = _selectedTradeMode == mode;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedTradeMode = mode;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(colors: [bionzOrange, lightOrange])
              : LinearGradient(
                  colors: [
                    Colors.white.withOpacity(0.1),
                    Colors.white.withOpacity(0.05),
                  ],
                ),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? bionzOrange : Colors.white.withOpacity(0.2),
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: bionzOrange.withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ]
              : [],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTradeCard(TradeItem trade) {
    final isProfit = trade.wins > trade.losses;
    final profitPercent =
        ((trade.wins - trade.losses) / (trade.wins + trade.losses) * 100);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: lightNavy.withOpacity(0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isProfit ? const Color(0xFF10B981) : Colors.red,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: isProfit
                ? const Color(0xFF10B981).withOpacity(0.1)
                : Colors.red.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                trade.pair,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: trade.mode == TradeMode.future
                                      ? Colors.purple.withOpacity(0.2)
                                      : Colors.blue.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  trade.mode == TradeMode.future ? 'F' : 'S',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: trade.mode == TradeMode.future
                                        ? Colors.purple.shade300
                                        : Colors.blue.shade300,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '\$${trade.basePrice.toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.7),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(
                                Icons.access_time,
                                size: 14,
                                color: Colors.white.withOpacity(0.5),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                trade.timeAgo,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.5),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            gradient: trade.type == TradeType.sell
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFFEF4444),
                                      Color(0xFFDC2626),
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [
                                      Color(0xFF10B981),
                                      Color(0xFF059669),
                                    ],
                                  ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: trade.type == TradeType.sell
                                    ? const Color(0xFF0f1c32).withOpacity(0.1)
                                    : const Color(0xFF0f1c32).withOpacity(0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            trade.type == TradeType.sell ? 'SELL' : 'BUY',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: bionzOrange.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'X${trade.leverage}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: bionzOrange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 16,
                  ),
                  decoration: BoxDecoration(
                    color: darkNavy.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildStatItem(
                        Icons.check_circle,
                        '${trade.wins}',
                        'Wins',
                        const Color(0xFF10B981),
                      ),
                      Container(
                        width: 1,
                        height: 35,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      _buildStatItem(
                        Icons.cancel,
                        '${trade.losses}',
                        'Losses',
                        Colors.red.shade400,
                      ),
                      Container(
                        width: 1,
                        height: 35,
                        color: Colors.white.withOpacity(0.2),
                      ),
                      Column(
                        children: [
                          Text(
                            '${profitPercent.toStringAsFixed(1)}%',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: isProfit
                                  ? const Color(0xFF10B981)
                                  : Colors.red.shade400,
                            ),
                          ),
                          Text(
                            'Profit',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.white.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.6)),
        ),
      ],
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: lightNavy,
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1), width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, Icons.home, 'Home'),
              _buildNavItem(1, Icons.article_outlined, 'News'),
              _buildNavItem(2, Icons.bar_chart, 'Analyze'),
              _buildNavItem(3, Icons.person, 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? bionzOrange.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? bionzOrange : Colors.white.withOpacity(0.5),
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                color: isSelected ? bionzOrange : Colors.white.withOpacity(0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum TradeType { buy, sell }

enum TradeMode { future, spot }

class TradeItem {
  final String pair;
  final int amount;
  final int leverage;
  final TradeType type;
  final TradeMode mode;
  final int wins;
  final int losses;
  final String timeAgo;
  double basePrice;

  TradeItem({
    required this.pair,
    required this.amount,
    required this.leverage,
    required this.type,
    required this.mode,
    required this.wins,
    required this.losses,
    required this.timeAgo,
    required this.basePrice,
  });
}

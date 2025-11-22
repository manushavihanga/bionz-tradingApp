import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

// =========================
// MODEL CLASSES
// =========================

class NewsItemModel {
  final String title;
  final String description;
  final String category;
  final String timeAgo;
  final bool isPositive;

  NewsItemModel({
    required this.title,
    required this.description,
    required this.category,
    required this.timeAgo,
    required this.isPositive,
  });
}

// =========================
// NEWS CONTENT
// =========================

class NewsContent extends StatelessWidget {
  static const Color darkNavy = Color(0xFF0f1c32);
  static const Color mediumNavy = Color(0xFF1a2942);
  static const Color lightNavy = Color(0xFF2a3952);
  static const Color bionzOrange = Color(0xFFff9833);

  const NewsContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final newsItems = [
      NewsItemModel(
        title: 'Bitcoin Surges Past \$45,000',
        description: 'BTC reaches new monthly high amid institutional adoption',
        category: 'Bitcoin',
        timeAgo: '2 hours ago',
        isPositive: true,
      ),
      NewsItemModel(
        title: 'Ethereum 2.0 Upgrade Progress',
        description: 'Network upgrade shows promising results in testing phase',
        category: 'Ethereum',
        timeAgo: '5 hours ago',
        isPositive: true,
      ),
      NewsItemModel(
        title: 'Market Volatility Alert',
        description: 'Crypto markets experience increased trading volume',
        category: 'Market',
        timeAgo: '8 hours ago',
        isPositive: false,
      ),
      NewsItemModel(
        title: 'New DeFi Protocol Launch',
        description: 'Revolutionary lending platform goes live on mainnet',
        category: 'DeFi',
        timeAgo: '12 hours ago',
        isPositive: true,
      ),
    ];

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Latest News',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Stay updated with crypto market trends',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildNewsCard(newsItems[index]),
              childCount: newsItems.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNewsCard(NewsItemModel news) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: lightNavy.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: bionzOrange.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        news.category,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: bionzOrange,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Icon(
                          news.isPositive
                              ? Icons.trending_up
                              : Icons.trending_down,
                          size: 18,
                          color: news.isPositive
                              ? const Color(0xFF10B981)
                              : Colors.red,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          news.timeAgo,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withOpacity(0.5),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  news.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  news.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'create_link_screen.dart';
import '../core/theme.dart';
import '../widgets/glassmorphism_card.dart';
import '../widgets/animated_counter.dart';
import '../widgets/sparkline_chart.dart';
import '../widgets/floating_blobs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0F0F0F),
              Color(0xFF1A1A1A),
              Color(0xFF2D1B69),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FloatingBlobs(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Section
                  _buildHeader(context),
                  const SizedBox(height: 32),

                  // Quick Stats
                  _buildStatsSection(context),
                  const SizedBox(height: 32),

                  // Quick Actions
                  _buildQuickActions(context),
                  const SizedBox(height: 32),

                  // Recent Links
                  _buildRecentLinks(context),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return GlassmorphismCard(
      gradientColors: [
        AppTheme.neonPurple.withOpacity(0.2),
        AppTheme.neonPink.withOpacity(0.1),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Welcome back! 👋',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Poppins',
                    ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: AppTheme.neonGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Create and manage your smart links 🎶',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withOpacity(0.8),
                  fontFamily: 'Poppins',
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            context,
            'Total Links 🔗',
            '24',
            Icons.link,
            AppTheme.neonBlue,
            [1200, 800, 1500, 900, 1100, 1300, 1000],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            context,
            'Clicks Today 📊',
            '1.2K',
            Icons.trending_up,
            AppTheme.neonGreen,
            [800, 1200, 900, 1500, 1100, 1300, 1400],
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
    List<double> sparklineData,
  ) {
    return GlassmorphismCard(
      gradientColors: [
        color.withOpacity(0.1),
        color.withOpacity(0.05),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const Spacer(),
              SparklineChart(
                data: sparklineData,
                lineColor: color,
                fillColor: color.withOpacity(0.2),
                width: 40,
                height: 20,
              ),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedCounter(
            value: int.parse(value.replaceAll(RegExp(r'[^\d]'), '')),
            suffix: value.contains('K') ? 'K' : '',
            textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withOpacity(0.8),
                  fontFamily: 'Poppins',
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions ⚡',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: 'Poppins',
              ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                'Create Link 🔗',
                'Generate a new smart link',
                Icons.add_circle_outline,
                AppTheme.neonGradient,
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CreateLinkScreen()),
                  );
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                context,
                'My Links 📋',
                'View all your smart links',
                Icons.list_alt,
                const LinearGradient(
                  colors: [AppTheme.neonGreen, AppTheme.neonBlue],
                ),
                () {
                  // TODO: Navigate to links list
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                'Analytics 📊',
                'View performance metrics',
                Icons.analytics_outlined,
                const LinearGradient(
                  colors: [AppTheme.neonOrange, AppTheme.neonPink],
                ),
                () {
                  // TODO: Navigate to analytics
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionCard(
                context,
                'Settings ⚙️',
                'App preferences',
                Icons.settings,
                const LinearGradient(
                  colors: [AppTheme.neonPurple, AppTheme.neonBlue],
                ),
                () {
                  // TODO: Navigate to settings
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Gradient gradient,
    VoidCallback onTap,
  ) {
    return GlassmorphismCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Poppins',
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withOpacity(0.8),
                    fontFamily: 'Poppins',
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentLinks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Links 🎵',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Poppins',
                  ),
            ),
            TextButton(
              onPressed: () {
                // TODO: Navigate to all links
              },
              child: const Text(
                'View All',
                style: TextStyle(
                  color: AppTheme.neonPink,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildLinkCard(
          context,
          'Summer Vibes',
          'Artist Name',
          '1.2K clicks',
          '2 hours ago',
          [800, 1200, 900, 1500, 1100, 1300, 1200],
        ),
        const SizedBox(height: 12),
        _buildLinkCard(
          context,
          'New Album Release',
          'Another Artist',
          '856 clicks',
          '1 day ago',
          [600, 800, 700, 900, 850, 800, 856],
        ),
        const SizedBox(height: 12),
        _buildLinkCard(
          context,
          'Concert Tour',
          'Music Group',
          '2.1K clicks',
          '3 days ago',
          [1500, 1800, 1600, 2000, 1900, 2100, 2100],
        ),
      ],
    );
  }

  Widget _buildLinkCard(
    BuildContext context,
    String title,
    String artist,
    String clicks,
    String time,
    List<double> sparklineData,
  ) {
    return GlassmorphismCard(
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              gradient: AppTheme.neonGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.music_note,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontFamily: 'Poppins',
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  artist,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withOpacity(0.8),
                        fontFamily: 'Poppins',
                      ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Text(
                    clicks,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.neonGreen,
                          fontFamily: 'Poppins',
                        ),
                  ),
                  const SizedBox(width: 8),
                  SparklineChart(
                    data: sparklineData,
                    lineColor: AppTheme.neonGreen,
                    fillColor: AppTheme.neonGreen.withOpacity(0.2),
                    width: 30,
                    height: 16,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                time,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white.withOpacity(0.6),
                      fontFamily: 'Poppins',
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 1500),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: FloatingActionButton.extended(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CreateLinkScreen()),
              );
            },
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text(
              'Create Link',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
          ),
        );
      },
    );
  }
}

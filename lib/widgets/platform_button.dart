import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/theme.dart';

class PlatformButton extends StatelessWidget {
  final String platform;
  final String url;

  const PlatformButton({super.key, required this.platform, required this.url});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () async {
          try {
            final uri = Uri.parse(url);
            print('Attempting to launch: $url'); // Debug print

            if (await canLaunchUrl(uri)) {
              final launched = await launchUrl(
                uri,
                mode: LaunchMode.externalApplication,
              );
              print('Launch result: $launched'); // Debug print

              if (!launched) {
                _showErrorSnackBar(context, 'Failed to open $platform');
              }
            } else {
              print('Cannot launch URL: $url'); // Debug print
              _showErrorSnackBar(context, 'Cannot open $platform link');
            }
          } catch (e) {
            print('Error launching URL: $e'); // Debug print
            _showErrorSnackBar(context, 'Error opening $platform: $e');
          }
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Left arrow
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
              const SizedBox(width: 12),
              _buildPlatformIcon(platform),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      platform,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tap to open',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: AppTheme.errorColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildPlatformIcon(String platform) {
    Color iconColor;
    Widget iconWidget;
    Gradient gradient;

    switch (platform.toLowerCase()) {
      case 'spotify':
        iconColor = const Color(0xFF1DB954);
        iconWidget = _buildSpotifyIcon();
        gradient = const LinearGradient(
          colors: [Color(0xFF1DB954), Color(0xFF1ED760)],
        );
        break;
      case 'youtube':
        iconColor = const Color(0xFFFF0000);
        iconWidget = _buildYouTubeIcon();
        gradient = const LinearGradient(
          colors: [Color(0xFFFF0000), Color(0xFFFF4444)],
        );
        break;
      case 'apple music':
        iconColor = const Color(0xFFFA243C);
        iconWidget = _buildAppleMusicIcon();
        gradient = const LinearGradient(
          colors: [Color(0xFFFA243C), Color(0xFFFF6B6B)],
        );
        break;
      case 'soundcloud':
        iconColor = const Color(0xFFFF5500);
        iconWidget = _buildSoundCloudIcon();
        gradient = const LinearGradient(
          colors: [Color(0xFFFF5500), Color(0xFFFF7700)],
        );
        break;
      default:
        iconColor = AppTheme.primaryColor;
        iconWidget =
            const Icon(Icons.music_note, color: Colors.white, size: 24);
        gradient = AppTheme.neonGradient;
    }

    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(child: iconWidget),
    );
  }

  Widget _buildSpotifyIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          '♪',
          style: TextStyle(
            color: Color(0xFF1DB954),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildYouTubeIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Center(
        child: Text(
          '▶',
          style: TextStyle(
            color: Color(0xFFFF0000),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildAppleMusicIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          '♫',
          style: TextStyle(
            color: Color(0xFFFA243C),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildSoundCloudIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Center(
        child: Text(
          '☁',
          style: TextStyle(
            color: Color(0xFFFF5500),
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

import '../models/track.dart';

class LinkService {
  /// Takes a single URL or "Artist - Title"
  /// Returns a Track with metadata + platform links
  Future<Track> createSmartLink(String input) async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Check if input is a URL
    if (input.startsWith('http')) {
      return _processUrl(input);
    } else {
      // Process as "Artist - Title" format
      return _processArtistTitle(input);
    }
  }

  Track _processUrl(String url) {
    String title = "Track Title";
    String artist = "Artist Name";
    String coverUrl =
        "https://via.placeholder.com/300x300/7928CA/FFFFFF?text=🎵";

    // Extract basic info from URL
    if (url.contains('spotify.com')) {
      title = "Spotify Track";
      artist = "Spotify Artist";
    } else if (url.contains('youtube.com') || url.contains('youtu.be')) {
      title = "YouTube Video";
      artist = "YouTube Creator";
    } else if (url.contains('music.apple.com')) {
      title = "Apple Music Track";
      artist = "Apple Music Artist";
    } else if (url.contains('soundcloud.com')) {
      title = "SoundCloud Track";
      artist = "SoundCloud Artist";
    }

    return Track(
      title: title,
      artist: artist,
      coverUrl: coverUrl,
      platformLinks: _generatePlatformLinks(url),
    );
  }

  Track _processArtistTitle(String input) {
    // Parse "Artist - Title" format
    List<String> parts = input.split(' - ');
    String artist = parts.isNotEmpty ? parts[0].trim() : "Unknown Artist";
    String title = parts.length > 1 ? parts[1].trim() : "Unknown Title";

    return Track(
      title: title,
      artist: artist,
      coverUrl: "https://via.placeholder.com/300x300/7928CA/FFFFFF?text=🎵",
      platformLinks: _generateSearchLinks(artist, title),
    );
  }

  Map<String, String> _generatePlatformLinks(String originalUrl) {
    Map<String, String> links = {};

    // Extract search terms from the original URL for better search results
    String searchTerms = _extractSearchTermsFromUrl(originalUrl);

    // Keep the original URL for its platform
    if (originalUrl.contains('spotify.com')) {
      links["Spotify"] = originalUrl;
    } else if (originalUrl.contains('youtube.com') ||
        originalUrl.contains('youtu.be')) {
      links["YouTube"] = originalUrl;
    } else if (originalUrl.contains('music.apple.com')) {
      links["Apple Music"] = originalUrl;
    } else if (originalUrl.contains('soundcloud.com')) {
      links["SoundCloud"] = originalUrl;
    }

    // Add search links for other platforms using extracted terms
    String searchQuery = Uri.encodeComponent(searchTerms);
    links["Spotify"] =
        links["Spotify"] ?? "https://open.spotify.com/search/$searchQuery";
    links["YouTube"] = links["YouTube"] ??
        "https://www.youtube.com/results?search_query=$searchQuery";
    links["Apple Music"] = links["Apple Music"] ??
        "https://music.apple.com/search?term=$searchQuery";
    links["SoundCloud"] =
        links["SoundCloud"] ?? "https://soundcloud.com/search?q=$searchQuery";

    return links;
  }

  String _extractSearchTermsFromUrl(String url) {
    try {
      // Try to extract meaningful search terms from the URL
      if (url.contains('youtube.com/watch')) {
        // Extract video title from YouTube URL if possible
        return "music video";
      } else if (url.contains('spotify.com/track')) {
        // Extract track info from Spotify URL if possible
        return "spotify track";
      } else if (url.contains('music.apple.com')) {
        // Extract track info from Apple Music URL if possible
        return "apple music track";
      } else if (url.contains('soundcloud.com')) {
        // Extract track info from SoundCloud URL if possible
        return "soundcloud track";
      }
    } catch (e) {
      print('Error extracting search terms: $e');
    }

    // Fallback to the original URL
    return url;
  }

  Map<String, String> _generateSearchLinks(String artist, String title) {
    String searchQuery = Uri.encodeComponent("$artist $title");

    return {
      "Spotify": "https://open.spotify.com/search/$searchQuery",
      "YouTube": "https://www.youtube.com/results?search_query=$searchQuery",
      "Apple Music": "https://music.apple.com/search?term=$searchQuery",
      "SoundCloud": "https://soundcloud.com/search?q=$searchQuery",
    };
  }
}

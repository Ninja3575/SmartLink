class Track {
  final String title;
  final String artist;
  final String coverUrl;
  final Map<String, String> platformLinks; // e.g. {"Spotify": "...", "YouTube": "..."}

  Track({
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.platformLinks,
  });
}

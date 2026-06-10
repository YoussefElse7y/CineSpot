import 'package:cine_spot/features/player/screens/vidapi_player_screen.dart';
import 'package:flutter/material.dart';

/// Shows a bottom sheet to pick season & episode before playing a TV show.
/// Call this from any screen that has a "Play" button for a TV show.
void showEpisodeSelector({
  required BuildContext context,
  required int tmdbId,
  required String showTitle,
  required int numberOfSeasons,
  required Map<int, int> seasonEpisodes,

  
}) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => EpisodeSelectorSheet(
      tmdbId: tmdbId,
      showTitle: showTitle,
      numberOfSeasons: numberOfSeasons,
      seasonEpisodes: seasonEpisodes,
    ),
  );
}

class EpisodeSelectorSheet extends StatefulWidget {
  final int tmdbId;
  final String showTitle;
  final int numberOfSeasons;
  final Map<int, int> seasonEpisodes;

  const EpisodeSelectorSheet({
    super.key,
    required this.tmdbId,
    required this.showTitle,
    required this.numberOfSeasons,
    required this.seasonEpisodes,
  });

  @override
  State<EpisodeSelectorSheet> createState() => _EpisodeSelectorSheetState();
}

class _EpisodeSelectorSheetState extends State<EpisodeSelectorSheet> {
  int _selectedSeason = 1;
  int _selectedEpisode = 1;

  // A reasonable default max episodes per season

  void _play() {
    Navigator.pop(context); // close bottom sheet
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VidApiPlayerScreen.tvShow(
          tmdbId: widget.tmdbId,
          title: widget.showTitle,
          season: _selectedSeason,
          episode: _selectedEpisode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sheetColor = isDark ? const Color(0xFF1F222B) : Colors.white;
    final currentSeasonEpisodes =
    widget.seasonEpisodes[_selectedSeason] ?? 0;

    return Container(
      height: MediaQuery.of(context).size.height * 0.55,
      decoration: BoxDecoration(
        color: sheetColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                const Icon(Icons.play_circle_outline,
                    color: Color(0xFFE21221), size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.showTitle,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Season picker
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'Season',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.numberOfSeasons,
                      itemBuilder: (_, i) {
                        final s = i + 1;
                        final selected = s == _selectedSeason;
                        return GestureDetector(
                          onTap: () => setState(() {
                            _selectedSeason = s;
                            _selectedEpisode = 1;
                          }),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFE21221)
                                  : (isDark
                                      ? const Color(0xFF2C2F3A)
                                      : Colors.grey[200]),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'S$s',
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : (isDark ? Colors.white70 : Colors.black54),
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Episode picker
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Episode',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : Colors.black87,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: currentSeasonEpisodes,
                      itemBuilder: (_, i) {
                        final e = i + 1;
                        final selected = e == _selectedEpisode;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedEpisode = e),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFE21221)
                                  : (isDark
                                      ? const Color(0xFF2C2F3A)
                                      : Colors.grey[200]),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'E$e',
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : (isDark ? Colors.white70 : Colors.black54),
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // Selected info + Play button
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF2C2F3A)
                        : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'S${_selectedSeason.toString().padLeft(2, '0')} · E${_selectedEpisode.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: isDark ? Colors.white : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _play,
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Play'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE21221),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
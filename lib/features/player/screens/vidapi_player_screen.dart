import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

enum VideoType { movie, tvShow }

class VidApiPlayerScreen extends StatefulWidget {
  final int tmdbId;
  final String title;
  final VideoType videoType;
  final int? season;
  final int? episode;

  const VidApiPlayerScreen({
    super.key,
    required this.tmdbId,
    required this.title,
    required this.videoType,
    this.season,
    this.episode,
  });

  /// Factory for movies
  factory VidApiPlayerScreen.movie({
    required int tmdbId,
    required String title,
  }) {
    return VidApiPlayerScreen(
      tmdbId: tmdbId,
      title: title,
      videoType: VideoType.movie,
    );
  }

  /// Factory for TV show episodes
  factory VidApiPlayerScreen.tvShow({
    required int tmdbId,
    required String title,
    required int season,
    required int episode,
  }) {
    return VidApiPlayerScreen(
      tmdbId: tmdbId,
      title: title,
      videoType: VideoType.tvShow,
      season: season,
      episode: episode,
    );
  }

  @override
  State<VidApiPlayerScreen> createState() => _VidApiPlayerScreenState();
}

class _VidApiPlayerScreenState extends State<VidApiPlayerScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';
  bool _isFullscreen = false;

  // ✅ Correct embed URLs from vaplayer.ru
  String get _videoUrl {
    if (widget.videoType == VideoType.movie) {
      // https://vaplayer.ru/embed/movie/{tmdbId}
      return 'https://vaplayer.ru/embed/movie/${widget.tmdbId}';
    } else {
      final s = widget.season ?? 1;
      final e = widget.episode ?? 1;
      // https://vaplayer.ru/embed/tv/{tmdbId}/{season}/{episode}
      return 'https://vaplayer.ru/embed/tv/${widget.tmdbId}/$s/$e';
    }
  }

  @override
  void initState() {
    super.initState();
    _initWebView();
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) {
            if (mounted) setState(() => _isLoading = true);
          },
          onPageFinished: (_) {
            if (mounted) setState(() => _isLoading = false);
          },
          onWebResourceError: (error) {
            // Ignore sub-resource errors (ads, trackers), only care about main frame
            if (error.isForMainFrame == true) {
              if (mounted) {
                setState(() {
                  _isLoading = false;
                  _hasError = true;
                  _errorMessage = error.description;
                });
              }
            }
          },
          onNavigationRequest: (request) {
            final uri = Uri.tryParse(request.url);
            if (uri == null) return NavigationDecision.prevent;

            // Allow vaplayer.ru and vidapi.ru
            const allowedHosts = ['vaplayer.ru', 'vidapi.ru'];
            if (allowedHosts.any((h) => uri.host.contains(h))) {
              return NavigationDecision.navigate;
            }

            // Block everything else (pop-up ads / redirects)
            return NavigationDecision.prevent;
          },
        ),
      )
      ..loadRequest(Uri.parse(_videoUrl));
  }

  void _toggleFullscreen() {
    setState(() => _isFullscreen = !_isFullscreen);
    if (_isFullscreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  void _reload() {
    setState(() {
      _hasError = false;
      _isLoading = true;
    });
    _controller.reload();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: _isFullscreen
          ? null
          : AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (widget.videoType == VideoType.tvShow &&
                      widget.season != null &&
                      widget.episode != null)
                    Text(
                      'S${widget.season?.toString().padLeft(2, '0')} · E${widget.episode?.toString().padLeft(2, '0')}',
                      style: TextStyle(color: Colors.grey[400], fontSize: 12),
                    ),
                ],
              ),
              actions: [
                IconButton(
                  icon: Icon(
                    _isFullscreen ? Icons.fullscreen_exit : Icons.fullscreen,
                    color: Colors.white,
                  ),
                  onPressed: _toggleFullscreen,
                ),
              ],
            ),
      body: Stack(
        children: [
          // WebView
          if (!_hasError)
            WebViewWidget(controller: _controller)
          else
            _buildErrorView(),

          // Loading overlay
          if (_isLoading && !_hasError)
            Container(
              color: Colors.black,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Color(0xFFE21221)),
                    SizedBox(height: 16),
                    Text(
                      'Loading player...',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),

          // Fullscreen overlay buttons
          if (_isFullscreen)
            Positioned(
              top: 16,
              right: 16,
              child: SafeArea(
                child: Row(
                  children: [
                    _overlayButton(
                        icon: Icons.fullscreen_exit, onTap: _toggleFullscreen),
                    const SizedBox(width: 8),
                    _overlayButton(
                        icon: Icons.close, onTap: () => Navigator.pop(context)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _overlayButton({required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }

  Widget _buildErrorView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 64),
            const SizedBox(height: 16),
            const Text(
              'Failed to load player',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage,
              style: const TextStyle(color: Colors.white60, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _reload,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE21221),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
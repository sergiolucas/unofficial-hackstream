import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';

class VideoEmbed extends StatefulWidget {
  final String embedUrl;

  /// En modo shorts: oculta controles, cover-fit y tap para play/pause
  final bool shortsMode;

  /// Cuando pasa a false se pausa el vídeo automáticamente
  final bool isActive;

  const VideoEmbed({
    super.key,
    required this.embedUrl,
    this.shortsMode = false,
    this.isActive = true,
  });

  @override
  State<VideoEmbed> createState() => _VideoEmbedState();
}

class _VideoEmbedState extends State<VideoEmbed> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) async {
          await _injectCookieAcceptScript();
          await _injectMaxQualityScript();
          if (widget.shortsMode) await _injectShortsScript();
          if (mounted) setState(() => _isLoading = false);
        },
      ))
      ..loadRequest(Uri.parse(_buildUrl(widget.embedUrl)));

    if (_controller.platform is AndroidWebViewController) {
      (_controller.platform as AndroidWebViewController)
          .setMediaPlaybackRequiresUserGesture(false);
    }
  }

  @override
  void didUpdateWidget(VideoEmbed oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isActive && !widget.isActive) {
      _controller.runJavaScript(
        "var v=document.querySelector('video'); if(v) v.pause();",
      );
    } else if (!oldWidget.isActive && widget.isActive) {
      _controller.runJavaScript(
        "var v=document.querySelector('video'); if(v) v.play();",
      );
    }
  }

  String _buildUrl(String url) {
    final uri = Uri.parse(url);
    final params = Map<String, String>.from(uri.queryParameters);
    params['autoplay'] = '1';
    if (widget.shortsMode) params['controls'] = 'false';
    return uri.replace(queryParameters: params).toString();
  }

  /// Rechaza automáticamente el banner de cookies de Odysee
  Future<void> _injectCookieAcceptScript() async {
    await _controller.runJavaScript(r'''
      (function() {
        // Pre-establecer rechazo en localStorage
        try {
          localStorage.setItem('gdprAgreement', 'false');
          localStorage.setItem('cookieConsent', 'false');
          localStorage.setItem('gdpr_accepted', 'false');
        } catch(e) {}

        function clickReject() {
          // 1. Selectores específicos de rechazo (Odysee / cookiebot / OneTrust)
          var candidates = [
            '[data-tid="banner-decline"]',
            '[data-testid="cookie-reject"]',
            '#onetrust-reject-all-handler',
            '.CybotCookiebotDialogBodyButtonDecline',
            '[class*="reject"][class*="cookie" i]',
            '[class*="decline"][class*="cookie" i]',
            '[class*="cookie"][class*="reject" i]',
            '[class*="cookie"][class*="decline" i]',
            '[class*="deny"][class*="cookie" i]',
          ];
          for (var i = 0; i < candidates.length; i++) {
            var el = document.querySelector(candidates[i]);
            if (el) { el.click(); return true; }
          }

          // 2. Buscar por texto del botón (includes para tolerar espacios/hijos)
          var btns = document.querySelectorAll('button, a[role="button"]');
          var keywords = ['reject all', 'decline all', 'reject', 'decline',
                          'deny', 'no thanks', 'rechazar todo', 'rechazar',
                          'no, thanks', 'refuse'];
          for (var j = 0; j < btns.length; j++) {
            var t = btns[j].textContent.trim().toLowerCase();
            for (var k = 0; k < keywords.length; k++) {
              if (t.includes(keywords[k])) { btns[j].click(); return true; }
            }
          }
          return false;
        }

        if (!clickReject()) {
          var obs = new MutationObserver(function(mutations, observer) {
            if (clickReject()) observer.disconnect();
          });
          obs.observe(document.documentElement, { childList: true, subtree: true });
          setTimeout(function() { obs.disconnect(); }, 10000);
        }
      })();
    ''');
  }

  /// Espera a que el player de video.js inicialice y fuerza la calidad más alta
  /// disponible usando la API qualityLevels o vhs.representations (HLS).
  Future<void> _injectMaxQualityScript() async {
    await _controller.runJavaScript(r'''
      (function() {
        function selectMaxQuality() {
          try {
            if (typeof videojs === 'undefined') return false;
            var players = videojs.getAllPlayers();
            if (!players || players.length === 0) return false;
            var player = players[0];

            // --- API qualityLevels (plugin estándar de video.js) ---
            if (player.qualityLevels) {
              var ql = player.qualityLevels();
              if (ql.length === 0) return false;
              var maxH = 0;
              for (var i = 0; i < ql.length; i++) {
                if (ql[i].height > maxH) maxH = ql[i].height;
              }
              for (var i = 0; i < ql.length; i++) {
                ql[i].enabled = (ql[i].height >= maxH);
              }
              console.log('[HackStream] calidad forzada a ' + maxH + 'p');
              return true;
            }

            // --- API VHS / HLS representations ---
            var tech = player.tech({ IWillNotUseThisInPlugins: true });
            if (tech && tech.vhs) {
              var reps = tech.vhs.representations();
              if (reps.length === 0) return false;
              var heights = reps.map(function(r) { return r.height || 0; });
              var maxH2 = Math.max.apply(null, heights);
              reps.forEach(function(r) { r.enabled(r.height >= maxH2); });
              console.log('[HackStream] VHS calidad forzada a ' + maxH2 + 'p');
              return true;
            }
          } catch(e) {
            console.log('[HackStream] error quality: ' + e);
          }
          return false;
        }

        // Reintentar cada 500 ms hasta 15 segundos (player puede tardar en cargar)
        var tries = 0;
        var iv = setInterval(function() {
          if (selectMaxQuality() || ++tries > 30) clearInterval(iv);
        }, 500);
      })();
    ''');
  }

  Future<void> _injectShortsScript() async {
    await _controller.runJavaScript(r'''
      (function() {
        var s = document.createElement('style');
        s.textContent = `
          html, body {
            margin: 0 !important; padding: 0 !important;
            width: 100vw !important; height: 100vh !important;
            background: #000 !important; overflow: hidden !important;
          }
          video {
            position: fixed !important;
            top: 0 !important; left: 0 !important;
            width: 100vw !important; height: 100vh !important;
            object-fit: cover !important;
          }
          .vjs-control-bar,
          .vjs-big-play-button,
          .vjs-loading-spinner,
          .vjs-error-display,
          .vjs-text-track-display,
          [class*="ControlBar"],
          [class*="control-bar"] {
            display: none !important;
            visibility: hidden !important;
          }
        `;
        document.head.appendChild(s);

        var obs = new MutationObserver(function() {
          document.querySelectorAll(
            '.vjs-control-bar, .vjs-big-play-button, .vjs-loading-spinner'
          ).forEach(function(el) {
            el.style.setProperty('display', 'none', 'important');
          });
          var v = document.querySelector('video');
          if (v) v.style.setProperty('object-fit', 'cover', 'important');
        });
        obs.observe(document.body, { childList: true, subtree: true, attributes: true });

        document.addEventListener('click', function(e) {
          e.stopPropagation();
          var v = document.querySelector('video');
          if (v) { v.paused ? v.play() : v.pause(); }
        }, true);
      })();
    ''');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (_isLoading)
          const Center(
            child: CircularProgressIndicator(color: Color(0xFF00FF88)),
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../models/video.dart';
import 'video_embed.dart';

class ShortPage extends StatefulWidget {
  final Video video;
  final bool isActive;

  const ShortPage({super.key, required this.video, this.isActive = true});

  @override
  State<ShortPage> createState() => _ShortPageState();
}

class _ShortPageState extends State<ShortPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Stack(
      fit: StackFit.expand,
      children: [
        // Video inline
        widget.video.embedUrl.isNotEmpty
            ? VideoEmbed(
                embedUrl: widget.video.embedUrl,
                shortsMode: true,
                isActive: widget.isActive,
              )
            : Container(
                color: Colors.black,
                child: const Icon(Icons.play_circle_outline,
                    color: Colors.white24, size: 64),
              ),

        // Gradient inferior
        const Align(
          alignment: Alignment.bottomCenter,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
                stops: [0.0, 1.0],
              ),
            ),
            child: SizedBox(height: 200),
          ),
        ),

        // Texto inferior izquierda
        Positioned(
          left: 16,
          right: 72,
          bottom: 12 + bottomPad,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.video.creatorDisplayName != null)
                Text(
                  '@${widget.video.creatorDisplayName}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              const SizedBox(height: 4),
              Text(
                widget.video.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
              if (widget.video.categoryName != null) ...[
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00FF88).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xFF00FF88), width: 0.5),
                  ),
                  child: Text(
                    widget.video.categoryName!,
                    style: const TextStyle(color: Color(0xFF00FF88), fontSize: 11),
                  ),
                ),
              ],
            ],
          ),
        ),

        // Botones laterales derecha
        Positioned(
          right: 12,
          bottom: 16 + bottomPad,
          child: Column(
            children: [
              _ActionButton(icon: Icons.thumb_up_outlined, label: _fmt(widget.video.likesCount)),
              const SizedBox(height: 18),
              _ActionButton(icon: Icons.visibility_outlined, label: _fmt(widget.video.views)),
            ],
          ),
        ),
      ],
    );
  }

  String _fmt(int n) {
    if (n >= 1000000) return '${(n / 1000000).toStringAsFixed(1)}M';
    if (n >= 1000) return '${(n / 1000).toStringAsFixed(1)}K';
    return n.toString();
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 26),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
      ],
    );
  }
}

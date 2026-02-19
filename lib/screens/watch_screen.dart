import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/video.dart';
import '../widgets/video_embed.dart';

class WatchScreen extends StatelessWidget {
  final String slug;
  final Video? video;

  const WatchScreen({super.key, required this.slug, this.video});

  @override
  Widget build(BuildContext context) {
    final video = this.video;

    if (video == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          title: const Text('Video'),
        ),
        body: const Center(
          child: Text('Video not found', style: TextStyle(color: Colors.white54)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'HackStream',
          style: TextStyle(color: Color(0xFF00FF88), fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player 16:9
            AspectRatio(
              aspectRatio: 16 / 9,
              child: video.embedUrl.isNotEmpty
                  ? VideoEmbed(embedUrl: video.embedUrl)
                  : Container(
                      color: Colors.black,
                      child: const Center(
                        child: Icon(Icons.play_circle_outline, color: Colors.white24, size: 64),
                      ),
                    ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título
                  Text(
                    video.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Metadata
                  Wrap(
                    spacing: 10,
                    runSpacing: 6,
                    children: [
                      _MetaChip(icon: Icons.visibility_outlined, label: _formatCount(video.views)),
                      if (video.duration.isNotEmpty)
                        _MetaChip(icon: Icons.timer_outlined, label: video.duration),
                      _MetaChip(
                        icon: Icons.calendar_today_outlined,
                        label: _formatDate(video.publishedAt),
                      ),
                      if (video.categoryName != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00FF88).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF00FF88), width: 0.5),
                          ),
                          child: Text(
                            video.categoryName!,
                            style: const TextStyle(color: Color(0xFF00FF88), fontSize: 12),
                          ),
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),
                  const Divider(color: Colors.white12),
                  const SizedBox(height: 12),

                  // Creator
                  if (video.creatorDisplayName != null || video.creatorUsername != null)
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: const Color(0xFF1E1E1E),
                          child: Text(
                            (video.creatorDisplayName ?? video.creatorUsername ?? '?')
                                .substring(0, 1)
                                .toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFF00FF88),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    video.creatorDisplayName ?? video.creatorUsername ?? '',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (video.creatorVerified) ...[
                                    const SizedBox(width: 4),
                                    const Icon(Icons.verified, size: 14, color: Color(0xFF00FF88)),
                                  ],
                                ],
                              ),
                              if (video.creatorUsername != null)
                                Text(
                                  '@${video.creatorUsername}',
                                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),

                  // Descripción completa
                  if (video.description.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const Divider(color: Colors.white12),
                    const SizedBox(height: 8),
                    Text(
                      video.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M views';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K views';
    return '$count views';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: Colors.white54),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }
}

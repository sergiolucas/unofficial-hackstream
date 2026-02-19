import 'package:flutter/material.dart';
import '../models/video.dart';
import 'video_card.dart';

class VideoGrid extends StatelessWidget {
  final List<Video> videos;
  final bool isLoading;
  final bool hasMore;
  final VoidCallback? onLoadMore;
  final void Function(Video) onVideoTap;

  const VideoGrid({
    super.key,
    required this.videos,
    required this.isLoading,
    required this.hasMore,
    this.onLoadMore,
    required this.onVideoTap,
  });

  @override
  Widget build(BuildContext context) {
    if (videos.isEmpty && !isLoading) {
      return const Center(
        child: Text('No videos found', style: TextStyle(color: Colors.white54)),
      );
    }

    final itemCount = videos.length + (isLoading ? 1 : 0);

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.extentAfter < 400 &&
            hasMore &&
            !isLoading) {
          onLoadMore?.call();
        }
        return false;
      },
      child: ListView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          if (index >= videos.length) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: Center(
                child: CircularProgressIndicator(color: Color(0xFF00FF88)),
              ),
            );
          }
          return VideoCard(
            video: videos[index],
            onTap: () => onVideoTap(videos[index]),
          );
        },
      ),
    );
  }
}

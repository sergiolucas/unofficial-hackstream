import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/browse_provider.dart';
import '../widgets/category_filter.dart';
import '../widgets/sort_toggle.dart';
import '../widgets/video_grid.dart';

class BrowseScreen extends StatelessWidget {
  const BrowseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BrowseProvider>(
      builder: (context, provider, child) {
        return Column(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                    child: Text(
                      'Videos',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF00FF88),
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                  CategoryFilter(
                    selectedId: provider.currentCategoryId,
                    onSelected: provider.setCategory,
                  ),
                  const SizedBox(height: 4),
                  SortToggle(
                    currentSort: provider.currentSort,
                    onChanged: provider.setSort,
                  ),
                ],
              ),
            ),
            Expanded(
              child: VideoGrid(
                videos: provider.videos,
                isLoading: provider.isLoading,
                hasMore: provider.hasMore,
                onLoadMore: provider.nextPage,
                onVideoTap: (video) => context.push('/watch/${video.slug}', extra: video),
              ),
            ),
          ],
        );
      },
    );
  }
}

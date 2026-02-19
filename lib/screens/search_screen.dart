import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/search_provider.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/video_grid.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SearchProvider>(
      builder: (context, provider, _) {
        return Column(
          children: [
            SafeArea(
              bottom: false,
              child: SearchBarWidget(
                initialValue: provider.query,
                onChanged: provider.search,
              ),
            ),
            Expanded(
              child: provider.query.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search, size: 64, color: Colors.white12),
                          SizedBox(height: 12),
                          Text(
                            'Search for videos or shorts',
                            style: TextStyle(color: Colors.white38),
                          ),
                        ],
                      ),
                    )
                  : VideoGrid(
                      videos: provider.results,
                      isLoading: provider.isLoading,
                      hasMore: false,
                      onVideoTap: (video) => context.push('/watch/${video.slug}', extra: video),
                    ),
            ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/shorts_provider.dart';
import '../widgets/short_page.dart';

class ShortsScreen extends StatefulWidget {
  const ShortsScreen({super.key});

  @override
  State<ShortsScreen> createState() => _ShortsScreenState();
}

class _ShortsScreenState extends State<ShortsScreen> {
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<ShortsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.shorts.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF00FF88)),
          );
        }

        if (provider.shorts.isEmpty) {
          return const Center(
            child: Text('No shorts available', style: TextStyle(color: Colors.white54)),
          );
        }

        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: provider.shorts.length + (provider.hasMore ? 1 : 0),
          onPageChanged: (index) {
            setState(() => _currentPage = index);
            if (index >= provider.shorts.length - 2) {
              provider.loadMore();
            }
          },
          itemBuilder: (context, index) {
            if (index >= provider.shorts.length) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFF00FF88)),
              );
            }
            return ShortPage(
              video: provider.shorts[index],
              isActive: index == _currentPage,
            );
          },
        );
      },
    );
  }
}

import 'package:flutter/material.dart';

class SortToggle extends StatelessWidget {
  final String currentSort;
  final ValueChanged<String> onChanged;

  const SortToggle({
    super.key,
    required this.currentSort,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Row(
        children: [
          const Text('Sort:', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(width: 8),
          _SortButton(
            label: 'Recientes',
            value: 'recent',
            currentSort: currentSort,
            onChanged: onChanged,
          ),
          const SizedBox(width: 6),
          _SortButton(
            label: 'Populares',
            value: 'popular',
            currentSort: currentSort,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  final String label;
  final String value;
  final String currentSort;
  final ValueChanged<String> onChanged;

  const _SortButton({
    required this.label,
    required this.value,
    required this.currentSort,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = currentSort == value;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF00FF88).withValues(alpha: 0.15) : const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF00FF88) : Colors.transparent,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? const Color(0xFF00FF88) : Colors.white54,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

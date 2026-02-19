import 'package:flutter/material.dart';

class CategoryItem {
  final String label;
  final String? id; // categoryId used by the API

  const CategoryItem({required this.label, this.id});
}

const kCategories = [
  CategoryItem(label: 'Todas', id: null),
  CategoryItem(label: 'Educación',        id: 'cmlmc2kk20006joklvaau9fuu'),
  CategoryItem(label: 'WiFi',             id: 'cmlt5e3sf01g37bklggf7ulr4'),
  CategoryItem(label: 'Móvil',            id: 'cmlte1le3005daxklx28acfzq'),
  CategoryItem(label: 'Hardware',         id: 'cmlt73yqk0000wskln2644hhi'),
  CategoryItem(label: 'Active Directory', id: 'cmltek68e00b6axklkj26utmg'),
  CategoryItem(label: 'GameHack',         id: 'cmltdxsos003waxklj81w5glu'),
  CategoryItem(label: 'Vulnerabilidades', id: 'cmlsms7h300dbt2kl8hro285v'),
  CategoryItem(label: 'Herramientas',     id: 'cmlljzbvb0006yjkljgmjtwm9'),
  CategoryItem(label: 'Forense',          id: 'cmlt5bwzv01fc7bkl0iwob85c'),
  CategoryItem(label: 'Retos',            id: '9e1ce98e-c12f-4c33-99bd-4bce39e4ea3c'),
  CategoryItem(label: 'Noticias',         id: '625b0f0e-470d-41ba-9574-41b9437bb78a'),
  CategoryItem(label: 'Personal',         id: 'cmlmczxzj00006skl43ofrsld'),
];

class CategoryFilter extends StatelessWidget {
  final String? selectedId;
  final ValueChanged<String?> onSelected;

  const CategoryFilter({
    super.key,
    required this.selectedId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: kCategories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = kCategories[index];
          final isSelected = cat.id == selectedId;
          return FilterChip(
            label: Text(cat.label),
            selected: isSelected,
            onSelected: (selected) => onSelected(cat.id),
            selectedColor: const Color(0xFF00FF88).withValues(alpha: 0.2),
            checkmarkColor: const Color(0xFF00FF88),
            labelStyle: TextStyle(
              color: isSelected ? const Color(0xFF00FF88) : Colors.white70,
              fontSize: 12,
            ),
            backgroundColor: const Color(0xFF1E1E1E),
            side: BorderSide(
              color: isSelected ? const Color(0xFF00FF88) : Colors.transparent,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4),
          );
        },
      ),
    );
  }
}

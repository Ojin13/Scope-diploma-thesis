import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class SearchIconPage extends StatefulWidget {
  const SearchIconPage({required this.currentIcon, super.key});

  final HabitIconKey currentIcon;

  @override
  State<SearchIconPage> createState() => _SearchIconPageState();
}

class _SearchIconPageState extends State<SearchIconPage> {
  String _searchQuery = '';
  HabitIconCategory? _selectedCategory;

  List<HabitIconKey> get _filteredIcons {
    return HabitIconService.defaultIcons.where((icon) {
      final matchesSearch =
          _searchQuery.isEmpty ||
          HabitIconService.getIconName(
            icon,
          ).toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory =
          _selectedCategory == null ||
          habitIconCategories[icon] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Search Icon',
      showCancelIcon: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        const SizedBox(height: AppSpacing.sm),
        _buildSearchBar(),
        const SizedBox(height: AppSpacing.md),
        _buildCategoryFilterChips(),
        const SizedBox(height: AppSpacing.md),
        _buildIconGrid(),
      ],
    );
  }

  Widget _buildCategoryFilterChips() {
    const categories = HabitIconCategory.values;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length + 1,
        separatorBuilder: (context, index) =>
            const SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildCategoryChip(
              label: 'All',
              isSelected: _selectedCategory == null,
              onTap: () {
                setState(() {
                  _selectedCategory = null;
                });
              },
            );
          }

          final category = categories[index - 1];
          return _buildCategoryChip(
            label: habitIconCategoryNames[category]!,
            isSelected: _selectedCategory == category,
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
          );
        },
      ),
    );
  }

  Widget _buildCategoryChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return AppContainer(
      onTap: onTap,
      backgroundColor: isSelected
          ? AppColorType.primaryTransparent
          : AppColorType.containerDark,
      showBorder: true,
      borderColor: isSelected
          ? AppColorType.primary
          : AppColorType.containerDecoration,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      child: Center(
        child: AppText.medium(
          label,
          colorType: isSelected
              ? AppColorType.textPrimary
              : AppColorType.textLight,
        ),
      ),
    );
  }

  Widget _buildIconGrid() {
    final icons = _filteredIcons;

    if (icons.isEmpty) {
      return _buildNoIconsFound();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
      ),
      itemCount: icons.length,
      itemBuilder: (context, index) {
        return _buildIconButton(icons[index]);
      },
    );
  }

  Widget _buildIconButton(HabitIconKey icon) {
    return AppContainer(
      key: ValueKey(icon),
      onTap: () {
        context.pop<HabitIconKey>(icon);
      },
      largeRadius: true,
      borderColor: AppColorType.primary,
      borderWidth: 2,
      showBorder: widget.currentIcon == icon,
      backgroundColor: AppColorType.containerDark,
      child: Center(
        child: AppIcon(
          icon: HabitIconService.getIconData(icon),
          size: 32,
          color: AppColorType.ternary,
        ),
      ),
    );
  }

  Widget _buildNoIconsFound() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.6,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppIcon(
              icon: Icons.search_off_rounded,
              size: 64,
              color: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.body(
              'No icons with similar name found',
              colorType: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return AppTextField(
      showSearchIcon: true,
      labelText: 'Search icons',
      customFillColorType: AppColorType.inputColor,
      showConstantBorder: true,
      constantBorderColor: AppColorType.containerDecoration,
      onChanged: (value) {
        setState(() {
          _searchQuery = value;
        });
      },
    );
  }
}

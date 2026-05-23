import 'package:flutter/material.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class AppTabBarData {
  AppTabBarData({required this.title, this.tabContent});
  final String title;
  final Widget? tabContent;
}

class AppTabBar extends StatefulWidget {
  const AppTabBar({
    required this.tabs,
    super.key,
    this.initialIndex = 0,
    this.currentIndex,
    this.bellowContent,
    this.onTabChanged,
    this.hasContent = true,
    this.isShort = false,
  });

  // Matches Flutter kTabScrollDuration so outside animations like a parent
  // PageView can stay in sync without repeating the magic number.
  static const Duration tabSwitchDuration = Duration(milliseconds: 300);

  final int initialIndex;
  final int? currentIndex;
  final List<AppTabBarData> tabs;
  final Widget? bellowContent;
  final ValueChanged<int>? onTabChanged;
  final bool hasContent;
  final bool isShort;
  @override
  State<AppTabBar> createState() => _AppTabBarState();
}

class _AppTabBarState extends State<AppTabBar>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _previousIndex = 0;
  bool _isUpdatingFromExternal = false;

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.initialIndex;
    _tabController = TabController(
      length: widget.tabs.length,
      vsync: this,
      initialIndex: widget.initialIndex,
    );
    _tabController.addListener(() {
      setState(() {});
      if (widget.onTabChanged != null && !_isUpdatingFromExternal) {
        final currentIndex = _tabController.index;
        // With no content, fire on index change. With content, wait for
        // the animation to finish.
        if (!widget.hasContent) {
          if (currentIndex != _previousIndex) {
            _previousIndex = currentIndex;
            widget.onTabChanged!(currentIndex);
          }
        } else if (!_tabController.indexIsChanging) {
          _previousIndex = currentIndex;
          widget.onTabChanged!(currentIndex);
        }
      }
      if (_isUpdatingFromExternal && !_tabController.indexIsChanging) {
        _isUpdatingFromExternal = false;
      }
    });
  }

  // TODO(dev): Does not work - rewrite later, also causes lags in the UI
  @override
  void didUpdateWidget(AppTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.currentIndex != null &&
        widget.currentIndex != oldWidget.currentIndex &&
        widget.currentIndex != _tabController.index) {
      _isUpdatingFromExternal = true;
      // Track the destination, not the old index. Otherwise tapping back to
      // the previous tab looks like no change and onTabChanged never fires.
      _previousIndex = widget.currentIndex!;
      _tabController.animateTo(widget.currentIndex!);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final tabBarHeight = widget.isShort ? 28.0 : 38.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppContainer(
          padding: const EdgeInsets.all(6),
          backgroundColor: AppColorType.containerDark,
          largeRadius: true,
          child: TabBar(
            controller: _tabController,
            dividerColor: Colors.transparent,
            indicator: BoxDecoration(
              color: colors.primaryDark,
              borderRadius: BorderRadius.circular(AppRadius.smallRadius),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: colors.textPrimary,
            unselectedLabelColor: colors.textPrimary,
            enableFeedback: true,

            tabs: widget.tabs
                .asMap()
                .entries
                .map(
                  (entry) => Tab(
                    height: tabBarHeight,
                    child: _buildAnimatedLabel(entry),
                  ),
                )
                .toList(),
          ),
        ),

        if (widget.bellowContent != null) ...[
          widget.bellowContent!,
          const SizedBox(height: AppSpacing.md),
        ],

        if (widget.hasContent) ...[
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: widget.tabs
                  .map((tab) => tab.tabContent ?? const SizedBox.shrink())
                  .toList(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildAnimatedLabel(MapEntry<int, AppTabBarData> entry) {
    const boldValue = 700.0;
    const normalValue = 400.0;
    final isSelected = _tabController.index == entry.key;

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      tween: Tween<double>(
        begin: isSelected ? boldValue : normalValue,
        end: isSelected ? boldValue : normalValue,
      ),
      builder: (context, fontWeightValue, child) {
        return AppText.medium(
          entry.value.title,
          colorType: isSelected ? AppColorType.white : AppColorType.textPrimary,
          fontWeight: FontWeight.lerp(
            FontWeight.normal,
            FontWeight.bold,
            (fontWeightValue - normalValue) / 300,
          ),
        );
      },
    );
  }
}

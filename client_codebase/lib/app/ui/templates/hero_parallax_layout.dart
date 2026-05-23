import 'package:flutter/material.dart';

// Hero (image + text) behind a sliver list. Hero fades as user scrolls.
// Use inside a PageRoot body for the parallax fade effect.
class HeroParallaxLayout extends StatefulWidget {
  const HeroParallaxLayout({
    required this.heroHeight,
    required this.heroChild,
    required this.slivers,
    this.scrollController,
    super.key,
  });

  final double heroHeight;

  final Widget heroChild;

  final List<Widget> slivers;

  final ScrollController? scrollController;

  @override
  State<HeroParallaxLayout> createState() => HeroParallaxLayoutState();
}

class HeroParallaxLayoutState extends State<HeroParallaxLayout> {
  ScrollController? _internalScrollController;
  final ValueNotifier<double> _heroOpacity = ValueNotifier(1);

  ScrollController get scrollController =>
      widget.scrollController ?? _internalScrollController!;

  @override
  void initState() {
    super.initState();
    if (widget.scrollController == null) {
      _internalScrollController = ScrollController();
    }
    scrollController.addListener(_updateHeroOpacity);
  }

  @override
  void didUpdateWidget(covariant HeroParallaxLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollController != widget.scrollController) {
      oldWidget.scrollController?.removeListener(_updateHeroOpacity);
      _internalScrollController?.removeListener(_updateHeroOpacity);

      if (widget.scrollController == null &&
          _internalScrollController == null) {
        _internalScrollController = ScrollController();
      } else if (widget.scrollController != null) {
        _internalScrollController?.dispose();
        _internalScrollController = null;
      }

      scrollController.addListener(_updateHeroOpacity);
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(_updateHeroOpacity);
    _internalScrollController?.dispose();
    _heroOpacity.dispose();
    super.dispose();
  }

  // Call after programmatic scroll (jumpTo) that doesn't fire the listener.
  void updateHeroOpacity() => _updateHeroOpacity();

  void _updateHeroOpacity() {
    final offset = scrollController.hasClients ? scrollController.offset : 0.0;
    _heroOpacity.value = (1.0 - offset / widget.heroHeight).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Hero section behind the scroll view
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: ValueListenableBuilder<double>(
            valueListenable: _heroOpacity,
            builder: (context, opacity, child) {
              return Opacity(opacity: opacity, child: child);
            },
            child: widget.heroChild,
          ),
        ),

        // Scrollable content that overlaps the hero.
        // The spacer uses HitTestBehavior.translucent so taps on the
        // hero area pass through to the hero buttons underneath.
        CustomScrollView(
          controller: scrollController,
          hitTestBehavior: HitTestBehavior.translucent,
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(height: widget.heroHeight),
            ),

            ...widget.slivers,
          ],
        ),
      ],
    );
  }
}

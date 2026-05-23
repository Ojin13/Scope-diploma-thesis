import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:scope/app/services/connectivity/connectivity_bloc.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/whats_new/domain/models/whats_new_item.dart';
import 'package:scope/features/whats_new/presentation/pages/whats_new_page/bloc/whats_new_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_type.dart';
import 'package:scope_design/scope_design.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsNewPage extends StatefulWidget {
  const WhatsNewPage({super.key});

  @override
  State<WhatsNewPage> createState() => _WhatsNewPageState();
}

class _WhatsNewPageState extends State<WhatsNewPage> {
  @override
  void initState() {
    super.initState();
    // refresh on each visit, offline is handled by the connectivity gate below
    context.read<WhatsNewBloc>()
      ..add(const WhatsNewBlocEvent.load())
      ..add(const WhatsNewBlocEvent.markAsSeen());
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: "What's new",
      body: _buildBody(context),
    );
  }

  Widget _buildBody(BuildContext context) {
    final isConnected = context.watch<ConnectivityBloc>().state.isConnected;
    if (!isConnected) {
      return const _OfflinePlaceholder();
    }

    return BlocBuilder<WhatsNewBloc, WhatsNewBlocState>(
      builder: (context, state) {
        switch (state.status) {
          case WhatsNewBlocStatus.initial:
          case WhatsNewBlocStatus.loading:
            return const Center(
              child: AppLoader(loadingMessage: 'Loading...'),
            );
          case WhatsNewBlocStatus.error:
            return Center(
              child: TryAgainPlaceholder(
                message: "Failed to load what's new items.",
                onTryAgain: () => context.read<WhatsNewBloc>().add(
                  const WhatsNewBlocEvent.load(),
                ),
              ),
            );
          case WhatsNewBlocStatus.loaded:
            if (state.items.isEmpty) {
              return Center(
                child: AppText.body(
                  'No updates yet. Check back soon!',
                  colorType: AppColorType.textLight,
                ),
              );
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                itemCount: state.items.length,
                separatorBuilder: (_, _) => const Divider(
                  height: AppSpacing.xxl,
                ),
                itemBuilder: (_, index) =>
                    _WhatsNewCard(item: state.items[index]),
              ),
            );
        }
      },
    );
  }
}

class _WhatsNewCard extends StatelessWidget {
  const _WhatsNewCard({required this.item});

  final WhatsNewItem item;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _TypeBadge(type: item.type),
              const Spacer(),
              AppText.small(
                item.publishedAt.toShortReadableDate(),
                colorType: AppColorType.textLight,
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),
          AppText.title(item.title),
          const SizedBox(height: AppSpacing.sm),
          Builder(
            builder: (context) {
              final colors = Theme.of(context).extension<AppColors>()!;
              final bodyColor = colors.getColor(AppColorType.textLight);
              final linkColor = colors.getColor(AppColorType.primary);
              final base = MarkdownStyleSheet.fromTheme(Theme.of(context));
              return MarkdownBody(
                data: item.body,
                styleSheet: base.copyWith(
                  p: base.p?.copyWith(color: bodyColor),
                  strong: base.strong?.copyWith(color: bodyColor),
                  em: base.em?.copyWith(color: bodyColor),
                  listBullet: base.listBullet?.copyWith(color: bodyColor),
                  a: base.a?.copyWith(
                    color: linkColor,
                    decorationColor: linkColor,
                  ),
                ),
                onTapLink: (_, href, _) {
                  if (href == null) {
                    return;
                  }
                  final uri = Uri.tryParse(href);
                  if (uri != null) {
                    launchUrl(uri, mode: LaunchMode.externalApplication);
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final WhatsNewType type;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (type) {
      WhatsNewType.promo => ('News', AppColorType.secondaryTransparent),
      WhatsNewType.changelog => (
        'New version',
        AppColorType.primaryTransparent,
      ),
    };
    return AppContainer(
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.smx,
        vertical: AppSpacing.xs,
      ),
      child: AppText.small(
        label,
        boldText: true,
        colorType: type == WhatsNewType.promo
            ? AppColorType.secondary
            : AppColorType.primary,
      ),
    );
  }
}

class _OfflinePlaceholder extends StatelessWidget {
  const _OfflinePlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.title('No Connection'),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              "What's new is available only when online.",
              colorType: AppColorType.textLight,
            ),
          ],
        ),
      ),
    );
  }
}

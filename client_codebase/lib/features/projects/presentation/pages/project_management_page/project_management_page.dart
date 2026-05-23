import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/presentation/global_bloc/project_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ProjectManagementPage extends StatefulWidget {
  const ProjectManagementPage({super.key});

  @override
  State<ProjectManagementPage> createState() => _ProjectManagementPageState();
}

class _ProjectManagementPageState extends State<ProjectManagementPage> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: 'Projects',
      includePadding: false,
      body: BlocBuilder<ProjectBloc, ProjectBlocState>(
        builder: _buildContent,
      ),
    );
  }

  Widget _buildContent(BuildContext context, ProjectBlocState state) {
    switch (state.status) {
      case ProjectBlocStatus.loading:
        return const Center(
          child: AppLoader(loadingMessage: 'Loading projects'),
        );
      case ProjectBlocStatus.error:
        return Center(
          child: TryAgainPlaceholder(
            message: 'Error loading projects',
            onTryAgain: () {
              context.read<ProjectBloc>().add(
                const ProjectBlocEvent.watchProjects(),
              );
            },
          ),
        );
      case ProjectBlocStatus.loaded:
        return _buildLoaded(context, state);
    }
  }

  Widget _buildLoaded(BuildContext context, ProjectBlocState state) {
    final query = _searchQuery.trim().toLowerCase();
    final projects = [...state.allProjects]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    final filtered = query.isEmpty
        ? projects
        : projects
              .where(
                (p) =>
                    p.name.toLowerCase().contains(query) ||
                    p.description.toLowerCase().contains(query),
              )
              .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.sm),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.medium(
                'Organize your tasks into projects',
                colorType: AppColorType.textLight,
                textAlign: TextAlign.left,
                boldText: true,
              ),
              const SizedBox(height: AppSpacing.xxs),
              AppText.medium(
                'Projects let you group related tasks together so they dont get mixed up between tasks from your goals and your daily personal tasks...',
                colorType: AppColorType.textDark,
                textAlign: TextAlign.left,
              ),
            ],
          ),
        ),
        if (projects.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.smx),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            child: AppTextField(
              showSearchIcon: true,
              labelText: 'Search projects',
              customFillColorType: AppColorType.inputColor,
              showConstantBorder: true,
              constantBorderColor: AppColorType.containerDecoration,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: projects.isEmpty
                      ? _buildEmptyState()
                      : _buildNoSearchResults(),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md,
                    AppSpacing.xs,
                    AppSpacing.md,
                    AppSpacing.xxl * 2,
                  ),
                  itemCount: filtered.length + 1,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    if (index == filtered.length) {
                      return AppButton.largePrimary(
                        text: 'Create new project',
                        onPressed: () {
                          const ModifyProjectRoute().push<void>(context);
                        },
                      );
                    }
                    return _ProjectCard(project: filtered[index]);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.xxl),
        const AppIcon(
          icon: Icons.folder_open_rounded,
          size: 64,
          color: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body(
            "You don't have any projects yet.",
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        AppButton.largePrimary(
          text: 'Create new project',
          onPressed: () {
            const ModifyProjectRoute().push<void>(context);
          },
        ),
      ],
    );
  }

  Widget _buildNoSearchResults() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: AppSpacing.xxl),
        const AppIcon(
          icon: Icons.search_off_rounded,
          size: 64,
          color: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: AppText.body(
            'No projects match "$_searchQuery".',
            colorType: AppColorType.textLight,
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final description = project.description.trim();

    return AppContainer(
      padding: EdgeInsets.zero,
      backgroundColor: AppColorType.container,
      onTap: () {
        ModifyProjectRoute(projectId: project.id).push<void>(context);
      },
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AppContainer(
              minWidth: 50,
              height: double.infinity,
              padding: EdgeInsets.all(AppSpacing.sm),
              backgroundColor: AppColorType.black,
              roundBR: false,
              roundTR: false,
              child: Center(
                child: AppIcon(
                  icon: Icons.folder_outlined,
                  size: 32,
                  color: AppColorType.ternary,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppText.body(
                      project.name,
                      bigBody: true,
                      boldText: true,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (description.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      AppText.small(
                        description,
                        colorType: AppColorType.textLight,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/features/admin/categories/categories_cubit.dart';
import 'package:hello_ensia/features/admin/categories/categories_repository.dart';
import 'package:hello_ensia/features/admin/categories/categories_state.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'admin_dashboard.dart';
import 'categories/category_model.dart';
import 'mock_data.dart';

// ---------------------------------------------------------------------------
// Categories
// ---------------------------------------------------------------------------

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoriesCubit(CategoriesRepository())..loadCategories(),
      child: const _CategoriesView(),
    );
  }
}

class _CategoriesView extends StatelessWidget {
  const _CategoriesView();

  Future<void> _openForm(
    BuildContext context, {
    CategoryModel? existing,
  }) async {
    final cubit = context.read<CategoriesCubit>();
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _CategoryDialog(existing: existing?.name),
    );

    if (name == null) return;

    if (existing == null) {
      await cubit.createCategory(name);
    } else {
      await cubit.renameCategory(existing.id, name);
    }
  }

  Future<void> _delete(BuildContext context, CategoryModel category) async {
    final cubit = context.read<CategoriesCubit>();
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.deleteCategoryQuestion,
      message: l10n.categoryRemovedMessage(category.name),
      confirmLabel: l10n.delete,
    );

    if (ok) {
      await cubit.deleteCategory(category.id);
    }
  }

  String _failureMessage(
    AppLocalizations l10n,
    CategoriesRepositoryFailure failure,
  ) {
    return switch (failure) {
      CategoriesRepositoryFailure.duplicate => l10n.categoryAlreadyExists,
      CategoriesRepositoryFailure.permissionDenied =>
        l10n.categoriesPermissionDenied,
      _ => l10n.categoriesActionError,
    };
  }

  String _successMessage(
    AppLocalizations l10n,
    CategoriesOperationSuccess success,
  ) {
    return switch (success) {
      CategoriesOperationSuccess.created => l10n.categoryCreatedSuccessfully,
      CategoriesOperationSuccess.updated => l10n.categoryUpdatedSuccessfully,
      CategoriesOperationSuccess.deleted => l10n.categoryDeletedSuccessfully,
      CategoriesOperationSuccess.statusChanged =>
        l10n.categoryStatusUpdatedSuccessfully,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocListener<CategoriesCubit, CategoriesState>(
      listenWhen: (previous, current) =>
          previous.success != current.success ||
          previous.operationFailure != current.operationFailure,
      listener: (context, state) {
        final failure = state.operationFailure;
        final message = failure != null
            ? _failureMessage(l10n, failure)
            : state.success == null
            ? null
            : _successMessage(l10n, state.success!);

        if (message != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: failure == null
                  ? FindyColors.greenFor(context)
                  : FindyColors.redFor(context),
            ),
          );
        }
        context.read<CategoriesCubit>().clearFeedback();
      },
      child: BlocBuilder<CategoriesCubit, CategoriesState>(
        builder: (context, state) {
          final cubit = context.read<CategoriesCubit>();
          final categories = state.categories;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              PageHeader(
                title: l10n.categories,
                subtitle: l10n.categoriesCount(categories.length),
                action: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: l10n.retry,
                      onPressed:
                          state.isWorking ||
                              state.status == CategoriesStatus.loading
                          ? null
                          : cubit.refreshCategories,
                      icon: const Icon(Icons.refresh),
                    ),
                    FilledButton.icon(
                      onPressed:
                          state.isWorking ||
                              state.status == CategoriesStatus.loading
                          ? null
                          : () => _openForm(context),
                      icon: state.isWorking
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.add),
                      label: Text(l10n.add),
                    ),
                  ],
                ),
              ),
              if (state.status == CategoriesStatus.initial ||
                  state.status == CategoriesStatus.loading)
                const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (state.status == CategoriesStatus.error)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: FindyColors.redFor(context),
                        size: 36,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        state.loadFailure ==
                                CategoriesRepositoryFailure.permissionDenied
                            ? l10n.categoriesPermissionDenied
                            : l10n.categoriesLoadError,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: cubit.refreshCategories,
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                )
              else if (state.status == CategoriesStatus.empty)
                Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      l10n.noCategoriesYet,
                      style: TextStyle(color: FindyColors.mutedFor(context)),
                    ),
                  ),
                )
              else
                for (final category in categories)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: FindyCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            categoryIcon(category.name),
                            color: FindyColors.accentFor(context),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              category.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            category.isActive
                                ? l10n.categoryActive
                                : l10n.categoryInactive,
                            style: TextStyle(
                              color: category.isActive
                                  ? FindyColors.greenFor(context)
                                  : FindyColors.mutedFor(context),
                              fontSize: 12,
                            ),
                          ),
                          Switch.adaptive(
                            value: category.isActive,
                            onChanged: state.isWorking
                                ? null
                                : (isActive) => cubit.setCategoryActive(
                                    category.id,
                                    isActive,
                                  ),
                          ),
                          IconButton(
                            tooltip: l10n.edit,
                            onPressed: state.isWorking
                                ? null
                                : () => _openForm(context, existing: category),
                            icon: const Icon(Icons.edit_outlined),
                          ),
                          IconButton(
                            tooltip: l10n.delete,
                            onPressed: state.isWorking
                                ? null
                                : () => _delete(context, category),
                            icon: Icon(
                              Icons.delete_outline,
                              color: FindyColors.redFor(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryDialog extends StatefulWidget {
  const _CategoryDialog({this.existing});

  final String? existing;

  @override
  State<_CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<_CategoryDialog> {
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.existing ?? '',
  );

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String? _validate(String? value, AppLocalizations l10n) {
    final t = (value ?? '').trim();

    if (t.isEmpty) return l10n.nameRequired;

    return null;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, _ctrl.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      backgroundColor: FindyColors.cardFor(context),
      title: Text(
        widget.existing == null ? l10n.addCategory : l10n.editCategory,
      ),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _ctrl,
          autofocus: true,
          decoration: InputDecoration(labelText: l10n.categoryName),
          validator: (value) => _validate(value, l10n),
          onFieldSubmitted: (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.save)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Communities
// ---------------------------------------------------------------------------

class CommunitiesPage extends StatefulWidget {
  const CommunitiesPage({super.key});

  @override
  State<CommunitiesPage> createState() => _CommunitiesPageState();
}

class _CommunitiesPageState extends State<CommunitiesPage> {
  RequestStatus? _filter; // null = all

  Color _color(BuildContext context, RequestStatus s) {
    switch (s) {
      case RequestStatus.pending:
        return FindyColors.amberFor(context);
      case RequestStatus.accepted:
        return FindyColors.greenFor(context);
      case RequestStatus.rejected:
        return FindyColors.redFor(context);
    }
  }

  String _label(RequestStatus s, AppLocalizations l10n) {
    switch (s) {
      case RequestStatus.pending:
        return l10n.pending;
      case RequestStatus.accepted:
        return l10n.accepted;
      case RequestStatus.rejected:
        return l10n.rejected;
    }
  }

  Future<void> _changeStatus(
    BuildContext context,
    Community c,
    RequestStatus status,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (c.status == status) return;

    final ok = await confirmDialog(
      context,
      title: l10n.changeCommunityStatusQuestion,
      message: l10n.communityStatusChangeMessage(c.name, _label(status, l10n)),
      confirmLabel: l10n.changeStatus,
    );

    if (ok) {
      AppData.instance.setCommunityStatus(c, status);
    }
  }

  Widget _filterChip(String label, RequestStatus? value) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == value,
      selectedColor: FindyColors.primaryFor(context),
      onSelected: (_) => setState(() => _filter = value),
    );
  }

  void _openCommunityDetails(BuildContext context, Community c) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return _CommunityDetailsDialog(
          community: c,
          color: (status) => _color(context, status),
          label: (status) => _label(status, l10n),
          onChangeStatus: (status) => _changeStatus(dialogContext, c, status),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final all = AppData.instance.communities;

        final list = _filter == null
            ? all
            : all.where((c) => c.status == _filter).toList();

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PageHeader(
              title: l10n.communities,
              subtitle: l10n.communitiesCount(all.length),
            ),

            // Status filters
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _filterChip(l10n.all, null),
                _filterChip(l10n.pending, RequestStatus.pending),
                _filterChip(l10n.accepted, RequestStatus.accepted),
                _filterChip(l10n.rejected, RequestStatus.rejected),
              ],
            ),

            const SizedBox(height: 16),

            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    l10n.noCommunitiesHere,
                    style: TextStyle(color: FindyColors.mutedFor(context)),
                  ),
                ),
              ),

            // Community cards
            for (final c in list)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FindyCard(
                  onTap: () => _openCommunityDetails(context, c),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              c.name,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusChip(
                            _label(c.status, l10n),
                            _color(context, c.status),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Directionality.of(context) == TextDirection.rtl
                                ? Icons.chevron_left
                                : Icons.chevron_right,
                            color: FindyColors.mutedFor(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.createdByDate(
                          c.creator,
                          MaterialLocalizations.of(
                            context,
                          ).formatMediumDate(c.requestDate),
                        ),
                        style: TextStyle(
                          color: FindyColors.mutedFor(context),
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        c.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.clickToViewCommunityDetails,
                        style: TextStyle(
                          color: FindyColors.accentFor(context),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Community details popup
// ---------------------------------------------------------------------------

class _CommunityDetailsDialog extends StatelessWidget {
  const _CommunityDetailsDialog({
    required this.community,
    required this.color,
    required this.label,
    required this.onChangeStatus,
  });

  final Community community;
  final Color Function(RequestStatus) color;
  final String Function(RequestStatus) label;
  final ValueChanged<RequestStatus> onChangeStatus;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final data = AppData.instance;

        final memberCount = data.members
            .where((m) => m.communities.contains(community.name))
            .length;

        final lostCount = data.lostItems
            .where((item) => item.community == community.name)
            .length;

        final foundCount = data.items
            .where((item) => item.community == community.name)
            .length;

        return AlertDialog(
          backgroundColor: FindyColors.cardFor(context),
          title: Row(
            children: [
              Icon(Icons.groups, color: FindyColors.accentFor(context), size: 26),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  community.name,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 420,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    community.description,
                    style: TextStyle(color: FindyColors.mutedFor(context)),
                  ),
                  const SizedBox(height: 18),

                  // Community information
                  SectionTitle(l10n.communityInformation),
                  InfoRow(l10n.creator, community.creator),
                  InfoRow(
                    l10n.requestDate,
                    MaterialLocalizations.of(
                      context,
                    ).formatMediumDate(community.requestDate),
                  ),
                  Row(
                    children: [
                      SizedBox(
                        width: 110,
                        child: Text(
                          l10n.currentStatus,
                          style: TextStyle(color: FindyColors.mutedFor(context)),
                        ),
                      ),
                      StatusChip(
                        label(community.status),
                        color(community.status),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Community statistics
                  SectionTitle(l10n.communityStatistics),
                  Row(
                    children: [
                      Expanded(
                        child: _CommunityStat(
                          icon: Icons.people_outline,
                          label: l10n.members,
                          value: memberCount,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _CommunityStat(
                          icon: Icons.search_off,
                          label: l10n.lostItems,
                          value: lostCount,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _CommunityStat(
                          icon: Icons.inventory_2_outlined,
                          label: l10n.foundItems,
                          value: foundCount,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Change status
                  SectionTitle(l10n.changeCommunityStatus),
                  Text(
                    l10n.communityStatusChangeHelp,
                    style: TextStyle(color: FindyColors.mutedFor(context), fontSize: 12),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _statusButton(
                        RequestStatus.pending,
                        Icons.hourglass_empty,
                      ),
                      _statusButton(
                        RequestStatus.accepted,
                        Icons.check_circle_outline,
                      ),
                      _statusButton(
                        RequestStatus.rejected,
                        Icons.cancel_outlined,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(l10n.close),
            ),

            // TODO: Connect this button when the user-facing Community Page
            // has been created.
            FilledButton.icon(
              onPressed: null,
              icon: const Icon(Icons.open_in_new),
              label: Text(l10n.viewCommunityPage),
            ),

            /*
            When the user-facing community page exists, replace the
            onPressed: null above with navigation similar to this:

            onPressed: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CommunityPage(community: community),
                ),
              );
            },
            */
          ],
        );
      },
    );
  }

  Widget _statusButton(RequestStatus status, IconData icon) {
    final isSelected = community.status == status;

    return OutlinedButton.icon(
      onPressed: isSelected ? null : () => onChangeStatus(status),
      icon: Icon(icon, size: 16),
      label: Text(label(status)),
      style: OutlinedButton.styleFrom(
        foregroundColor: color(status),
        side: BorderSide(
          color: isSelected ? color(status) : color(status).withAlpha(100),
        ),
        backgroundColor: isSelected
            ? color(status).withAlpha(30)
            : Colors.transparent,
      ),
    );
  }
}

class _CommunityStat extends StatelessWidget {
  const _CommunityStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
      decoration: BoxDecoration(
        color: FindyColors.bgFor(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: FindyColors.borderFor(context)),
      ),
      child: Column(
        children: [
          Icon(icon, color: FindyColors.accentFor(context), size: 20),
          const SizedBox(height: 6),
          Text(
            '$value',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(color: FindyColors.mutedFor(context), fontSize: 11),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Members
// ---------------------------------------------------------------------------

class MembersPage extends StatelessWidget {
  const MembersPage({super.key});

  void _openDetails(BuildContext context, Member m) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: FindyColors.cardFor(context),
        title: Row(
          children: [
            Avatar(m.name),
            const SizedBox(width: 12),
            Expanded(child: Text(m.name)),
          ],
        ),
        content: SizedBox(
          width: 380,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoRow(l10n.phone, m.phone),
              InfoRow(
                l10n.registered,
                MaterialLocalizations.of(ctx).formatMediumDate(m.registered),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.communitiesJoined,
                style: TextStyle(color: FindyColors.mutedFor(context)),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final c in m.communities)
                    StatusChip(c, FindyColors.accentFor(context)),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.close),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final members = AppData.instance.members;

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PageHeader(
              title: l10n.members,
              subtitle: l10n.membersCount(members.length),
            ),
            for (final m in members)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FindyCard(
                  onTap: () => _openDetails(context, m),
                  child: Row(
                    children: [
                      Avatar(m.name),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              m.phone,
                              style: TextStyle(color: FindyColors.mutedFor(context)),
                            ),
                            Text(
                              l10n.registeredDate(
                                MaterialLocalizations.of(
                                  context,
                                ).formatMediumDate(m.registered),
                              ),
                              style: TextStyle(
                                color: FindyColors.mutedFor(context),
                                fontSize: 12.5,
                              ),
                            ),
                            Text(
                              l10n.communitiesList(m.communities.join(', ')),
                              style: TextStyle(
                                color: FindyColors.mutedFor(context),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Directionality.of(context) == TextDirection.rtl
                            ? Icons.chevron_left
                            : Icons.chevron_right,
                        color: FindyColors.mutedFor(context),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

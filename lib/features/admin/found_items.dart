import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'admin_dashboard.dart';
import 'mock_data.dart';

// ---------------- CLAIM STATUS CHIP ----------------

Widget _claimChip(BuildContext context, ClaimStatus s, AppLocalizations l10n) =>
    StatusChip(
      s == ClaimStatus.claimed ? l10n.statusClaimed : l10n.statusUnclaimed,
      s == ClaimStatus.claimed ? FindyColors.greenFor(context) : FindyColors.amberFor(context),
    );

// ---------------- ITEMS PAGE ----------------

class FoundItemsPage extends StatefulWidget {
  const FoundItemsPage({super.key});

  @override
  State<FoundItemsPage> createState() => _FoundItemsPageState();
}

class _FoundItemsPageState extends State<FoundItemsPage> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedCategory = 'All categories';
  String _selectedType = 'All';
  String _selectedClaimStatus = 'All';
  String _selectedLocation = 'All locations';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final data = AppData.instance;

        final locations = <String>{
          ...data.items.map((item) => item.location),
          ...data.lostItems.map((item) => item.location),
        }.toList()..sort();

        final categories = ['All categories', ...data.categories];

        final allItems = <Widget>[];

        final search = _searchController.text.toLowerCase().trim();

        // Filter Found items.
        if (_selectedType == 'All' || _selectedType == 'Found') {
          for (final item in data.items) {
            final matchesSearch =
                item.name.toLowerCase().contains(search) ||
                item.location.toLowerCase().contains(search);

            final matchesCategory =
                _selectedCategory == 'All categories' ||
                item.category == _selectedCategory;

            final matchesLocation =
                _selectedLocation == 'All locations' ||
                item.location == _selectedLocation;

            final matchesClaim =
                _selectedClaimStatus == 'All' ||
                (_selectedClaimStatus == 'Claimed' &&
                    item.claim == ClaimStatus.claimed) ||
                (_selectedClaimStatus == 'Unclaimed' &&
                    item.claim == ClaimStatus.unclaimed);

            if (matchesSearch &&
                matchesCategory &&
                matchesLocation &&
                matchesClaim) {
              allItems.add(_buildFoundCard(context, item));
            }
          }
        }

        // Filter Lost items.
        if (_selectedType == 'All' || _selectedType == 'Lost') {
          for (final item in data.lostItems) {
            final matchesSearch =
                item.name.toLowerCase().contains(search) ||
                item.location.toLowerCase().contains(search);

            final matchesCategory =
                _selectedCategory == 'All categories' ||
                item.category == _selectedCategory;

            final matchesLocation =
                _selectedLocation == 'All locations' ||
                item.location == _selectedLocation;

            // Claim status applies only to Found items.
            final matchesClaim = _selectedClaimStatus == 'All';

            if (matchesSearch &&
                matchesCategory &&
                matchesLocation &&
                matchesClaim) {
              allItems.add(_buildLostCard(context, item));
            }
          }
        }

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PageHeader(
              title: l10n.itemsManagement,
              subtitle: l10n.totalItemsCount(data.totalItemsCount),
            ),

            const SizedBox(height: 20),

            // SEARCH
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: l10n.searchItemOrPlace,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() {});
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // FILTERS
            LayoutBuilder(
              builder: (context, constraints) {
                final isSmall = constraints.maxWidth < 600;

                final filters = [
                  _buildDropdown(l10n.category, _selectedCategory, categories, (
                    value,
                  ) {
                    setState(() {
                      _selectedCategory = value!;
                    });
                  }),
                  _buildDropdown(
                    l10n.type,
                    _selectedType,
                    ['All', 'Lost', 'Found'],
                    (value) {
                      setState(() {
                        _selectedType = value!;
                      });
                    },
                  ),
                  _buildDropdown(
                    l10n.claimStatus,
                    _selectedClaimStatus,
                    ['All', 'Claimed', 'Unclaimed'],
                    (value) {
                      setState(() {
                        _selectedClaimStatus = value!;
                      });
                    },
                  ),
                  _buildDropdown(
                    l10n.location,
                    _selectedLocation,
                    ['All locations', ...locations],
                    (value) {
                      setState(() {
                        _selectedLocation = value!;
                      });
                    },
                  ),
                ];

                return Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: filters.map((filter) {
                    return SizedBox(
                      width: isSmall
                          ? constraints.maxWidth
                          : (constraints.maxWidth - 12) / 2,
                      child: filter,
                    );
                  }).toList(),
                );
              },
            ),

            const SizedBox(height: 12),

            // RESET FILTERS
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () {
                  _searchController.clear();

                  setState(() {
                    _selectedCategory = 'All categories';
                    _selectedType = 'All';
                    _selectedClaimStatus = 'All';
                    _selectedLocation = 'All locations';
                  });
                },
                icon: const Icon(Icons.refresh),
                label: Text(l10n.resetFilters),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              l10n.resultsFound(allItems.length),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: FindyColors.mutedFor(context),
              ),
            ),

            const SizedBox(height: 12),

            if (allItems.isEmpty)
              Padding(
                padding: const EdgeInsets.all(30),
                child: Center(child: Text(l10n.noItemsMatchFilters)),
              )
            else
              ...allItems,
          ],
        );
      },
    );
  }

  // ---------------- DROPDOWN ----------------

  Widget _buildDropdown(
    String label,
    String value,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    final l10n = AppLocalizations.of(context);
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(labelText: label),
      items: options.map((option) {
        return DropdownMenuItem<String>(
          value: option,
          child: Text(
            _filterOptionLabel(option, l10n),
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  String _filterOptionLabel(String option, AppLocalizations l10n) =>
      switch (option) {
        'All categories' => l10n.allCategories,
        'All locations' => l10n.allLocations,
        'All' => l10n.all,
        'Lost' => l10n.lost,
        'Found' => l10n.found,
        'Claimed' => l10n.statusClaimed,
        'Unclaimed' => l10n.statusUnclaimed,
        _ => option,
      };

  // ---------------- FOUND CARD ----------------

  Widget _buildFoundCard(BuildContext context, FoundItem item) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FindyCard(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => FoundItemDetailPage(item: item),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ItemThumb(item.category, size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      StatusChip(l10n.found, FindyColors.greenFor(context)),
                      const SizedBox(width: 6),
                      _claimChip(context, item.claim, l10n),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      _Meta(Icons.label_outline, item.category),
                      _Meta(
                        Icons.event,
                        MaterialLocalizations.of(
                          context,
                        ).formatMediumDate(item.dateFound),
                      ),
                      _Meta(Icons.place_outlined, item.location),
                      _Meta(Icons.person_outline, item.finderName),
                      if (item.claimedBy != null)
                        _Meta(
                          Icons.how_to_reg_outlined,
                          l10n.claimedBy(item.claimedBy!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- LOST CARD ----------------

  Widget _buildLostCard(BuildContext context, LostItem item) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: FindyCard(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => LostItemDetailPage(item: item),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ItemThumb(item.category, size: 56),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      StatusChip(l10n.lost, FindyColors.redFor(context)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    children: [
                      _Meta(Icons.label_outline, item.category),
                      _Meta(
                        Icons.event,
                        MaterialLocalizations.of(
                          context,
                        ).formatMediumDate(item.dateLost),
                      ),
                      _Meta(Icons.place_outlined, item.location),
                      _Meta(Icons.person_outline, item.reporterName),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- META INFORMATION ----------------

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: FindyColors.mutedFor(context)),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: FindyColors.mutedFor(context), fontSize: 12.5)),
      ],
    );
  }
}

// ---------------- CLAIM DIALOG ----------------

class _ClaimDialog extends StatefulWidget {
  const _ClaimDialog({required this.itemName});

  final String itemName;

  @override
  State<_ClaimDialog> createState() => _ClaimDialogState();
}

class _ClaimDialogState extends State<_ClaimDialog> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  DateTime _claimedOn = DateTime.now();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final l10n = AppLocalizations.of(context);
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: _claimedOn,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: l10n.selectClaimDate,
    );

    if (selectedDate != null) {
      setState(() {
        _claimedOn = selectedDate;
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(context, {
        'name': _name.text.trim(),
        'phone': _phone.text.trim(),
        'date': _claimedOn,
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      backgroundColor: FindyColors.cardFor(context),
      title: Text(l10n.whoTookThisItem),
      content: SizedBox(
        width: 380,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.recordRecoveredPerson(widget.itemName),
                style: TextStyle(color: FindyColors.mutedFor(context)),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _name,
                autofocus: true,
                decoration: InputDecoration(labelText: l10n.fullName),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? l10n.nameRequired : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: l10n.phoneOptional),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.claimDate,
                  style: TextStyle(color: FindyColors.mutedFor(context), fontSize: 13),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _selectDate,
                  icon: const Icon(Icons.calendar_month),
                  label: Text(
                    MaterialLocalizations.of(
                      context,
                    ).formatMediumDate(_claimedOn),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.markAsClaimed)),
      ],
    );
  }
}

// ---------------- FOUND ITEM DETAILS ----------------

class FoundItemDetailPage extends StatelessWidget {
  const FoundItemDetailPage({super.key, required this.item});

  final FoundItem item;

  Future<void> _toggleClaim(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    if (item.claim == ClaimStatus.claimed) {
      final ok = await confirmDialog(
        context,
        title: l10n.markAsUnclaimedQuestion,
        message: l10n.removeRecordedClaimerMessage(item.claimedBy ?? ''),
      );

      if (ok) {
        AppData.instance.unclaimItem(item);
      }

      return;
    }

    final who = await showDialog<Map<String, Object>>(
      context: context,
      builder: (_) => _ClaimDialog(itemName: item.name),
    );

    if (who != null) {
      AppData.instance.claimItem(
        item,
        who['name'] as String,
        who['phone'] as String,
        who['date'] as DateTime,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.itemDetails)),
      body: ListenableBuilder(
        listenable: AppData.instance,
        builder: (context, _) {
          final claimed = item.claim == ClaimStatus.claimed;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    height: 170,
                    decoration: BoxDecoration(
                      color: FindyColors.primaryFor(context).withAlpha(60),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: FindyColors.borderFor(context)),
                    ),
                    child: Icon(
                      categoryIcon(item.category),
                      size: 72,
                      color: FindyColors.accentFor(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      _claimChip(
                        context,
                        item.claim,
                        AppLocalizations.of(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  FindyCard(
                    child: Column(
                      children: [
                        InfoRow(l10n.categoryLabel, item.category),
                        InfoRow(
                          l10n.dateFound,
                          MaterialLocalizations.of(
                            context,
                          ).formatMediumDate(item.dateFound),
                        ),
                        InfoRow(l10n.location, item.location),
                        InfoRow(l10n.finder, item.finderName),
                        InfoRow(l10n.finderPhone, item.finderPhone),
                        InfoRow(l10n.communityLabel, item.community),
                        InfoRow(l10n.descriptionLabel, item.description),
                      ],
                    ),
                  ),
                  if (claimed) ...[
                    const SizedBox(height: 12),
                    FindyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.claimedByLabel,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InfoRow(l10n.name, item.claimedBy ?? '-'),
                          InfoRow(l10n.phone, item.claimedByPhone ?? '-'),
                          InfoRow(
                            l10n.claimedOn,
                            item.claimedOn == null
                                ? '-'
                                : MaterialLocalizations.of(
                                    context,
                                  ).formatMediumDate(item.claimedOn!),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => _toggleClaim(context),
                    icon: Icon(claimed ? Icons.undo : Icons.check_circle),
                    label: Text(
                      claimed ? l10n.markAsUnclaimed : l10n.markAsClaimed,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ---------------- LOST ITEM DETAILS ----------------

class LostItemDetailPage extends StatelessWidget {
  const LostItemDetailPage({super.key, required this.item});

  final LostItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.lostItemDetails)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                height: 170,
                decoration: BoxDecoration(
                  color: FindyColors.primaryFor(context).withAlpha(60),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: FindyColors.borderFor(context)),
                ),
                child: Icon(
                  categoryIcon(item.category),
                  size: 72,
                  color: FindyColors.accentFor(context),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                item.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              StatusChip(l10n.lost, FindyColors.redFor(context)),
              const SizedBox(height: 12),
              FindyCard(
                child: Column(
                  children: [
                    InfoRow(l10n.categoryLabel, item.category),
                    InfoRow(
                      l10n.dateLost,
                      MaterialLocalizations.of(
                        context,
                      ).formatMediumDate(item.dateLost),
                    ),
                    InfoRow(l10n.location, item.location),
                    InfoRow(l10n.reportedBy, item.reporterName),
                    InfoRow(l10n.phone, item.reporterPhone),
                    InfoRow(l10n.communityLabel, item.community),
                    InfoRow(l10n.descriptionLabel, item.description),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

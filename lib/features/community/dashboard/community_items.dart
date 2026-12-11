import 'package:flutter/material.dart';
import 'package:hello_ensia/core/theme/findy_colors.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'mock_data.dart';
import 'community_home.dart';

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  String _query = '';
  ReportType? _filter;

  Widget _filterChip(String label, ReportType? value) {
    return ChoiceChip(
      label: Text(label),
      selected: _filter == value,
      selectedColor: FindyColors.primaryFor(context),
      onSelected: (_) => setState(() => _filter = value),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final q = _query.trim().toLowerCase();

        final list = AppData.instance.sortedReports.where((r) {
          if (_filter != null && r.type != _filter) return false;
          if (q.isEmpty) return true;

          return r.name.toLowerCase().contains(q) ||
              r.category.toLowerCase().contains(q) ||
              r.location.toLowerCase().contains(q) ||
              r.reporter.toLowerCase().contains(q) ||
              r.reporterPhone.toLowerCase().contains(q);
        }).toList();

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PageHeader(
              title: l10n.lostAndFoundItems,
              subtitle: l10n.browseItemsSubtitle,
            ),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: l10n.searchItems,
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _filterChip(l10n.all, null),
                _filterChip(l10n.lost, ReportType.lost),
                _filterChip(l10n.found, ReportType.found),
              ],
            ),
            const SizedBox(height: 16),
            SectionTitle(l10n.itemsCount(list.length)),
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.all(32),
                child: Center(
                  child: Text(
                    l10n.noItemsMatch,
                    style: TextStyle(color: FindyColors.mutedFor(context)),
                  ),
                ),
              ),
            for (final r in list)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FindyCard(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ReportDetailPage(report: r),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ItemThumb(r.category, size: 56, photoPath: r.photoPath),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                if (r.pinned)
                                  Padding(
                                    padding: EdgeInsetsDirectional.only(end: 6),
                                    child: Icon(
                                      Icons.push_pin,
                                      size: 16,
                                      color: FindyColors.accentFor(context),
                                    ),
                                  ),
                                Expanded(
                                  child: Text(
                                    r.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                typeChip(context, r.type),
                                statusChip(context, r),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${r.category} • ${r.location}',
                              style: TextStyle(
                                color: FindyColors.mutedFor(context),
                                fontSize: 12.5,
                              ),
                            ),
                            Text(
                              l10n.reportedByWithName(r.reporter),
                              style: TextStyle(
                                color: FindyColors.mutedFor(context),
                                fontSize: 12.5,
                              ),
                            ),
                            if (r.reporterPhone.isNotEmpty)
                              Text(
                                l10n.reporterPhoneLabel(r.reporterPhone),
                                style: TextStyle(
                                  color: FindyColors.mutedFor(context),
                                  fontSize: 12.5,
                                ),
                              ),
                            Text(
                              l10n.reportedOn(fmtDate(context, r.date)),
                              style: TextStyle(
                                color: FindyColors.mutedFor(context),
                                fontSize: 12.5,
                              ),
                            ),
                            if (r.type == ReportType.found &&
                                r.handedOverTo != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: Text(
                                  l10n.handoverInformationRecorded,
                                  style: TextStyle(
                                    color: FindyColors.accentFor(context),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                          ],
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
// Resolve / handover dialog
// ---------------------------------------------------------------------------

class ResolveInfo {
  const ResolveInfo(this.name, this.phone, this.date);

  final String name;
  final String phone;
  final DateTime date;
}

class _ResolveDialog extends StatefulWidget {
  const _ResolveDialog({
    required this.report,
    this.initialName = '',
    this.initialPhone = '',
  });

  final Report report;
  final String initialName;
  final String initialPhone;

  @override
  State<_ResolveDialog> createState() => _ResolveDialogState();
}

class _ResolveDialogState extends State<_ResolveDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.initialName,
  );

  late final TextEditingController _phone = TextEditingController(
    text: widget.initialPhone,
  );

  final _formKey = GlobalKey<FormState>();

  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      Navigator.pop(
        context,
        ResolveInfo(_name.text.trim(), _phone.text.trim(), _date),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final found = widget.report.type == ReportType.found;
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: FindyColors.cardFor(context),
      title: Text(found ? l10n.whoTookThisItem : l10n.whoRecoveredThisItem),
      content: SizedBox(
        width: 380,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                found
                    ? l10n.recordWhoReceived(widget.report.name)
                    : l10n.recordRecoveredItemPerson(widget.report.name),
                style: TextStyle(color: FindyColors.mutedFor(context)),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _name,
                autofocus: true,
                decoration: InputDecoration(
                  labelText: found
                      ? l10n.returnReceiverFullName
                      : l10n.fullName,
                ),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? l10n.nameIsRequired : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: l10n.phoneNumber),
                validator: (v) =>
                    (v ?? '').trim().isEmpty ? l10n.phoneIsRequired : null,
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.event, size: 18),
                label: Text(l10n.dateLabel(fmtDate(context, _date))),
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
        FilledButton(
          onPressed: _submit,
          child: Text(found ? l10n.recordHandover : l10n.markAsResolved),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Report details
// ---------------------------------------------------------------------------

class ReportDetailPage extends StatelessWidget {
  const ReportDetailPage({super.key, required this.report});

  final Report report;

  /// Lost: resolve the report.
  /// Found: record the receiver without changing report status.
  Future<void> _resolve(
    BuildContext context, {
    String initialName = '',
    String initialPhone = '',
  }) async {
    final info = await showDialog<ResolveInfo>(
      context: context,
      builder: (_) => _ResolveDialog(
        report: report,
        initialName: initialName,
        initialPhone: initialPhone,
      ),
    );

    if (info == null) return;

    if (report.type == ReportType.lost) {
      AppData.instance.resolveReport(report, info.name, info.phone, info.date);
    } else {
      AppData.instance.recordHandover(report, info.name, info.phone, info.date);
    }
  }

  Future<void> _rejectReturn(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.rejectReturnReportQuestion,
      message: l10n.rejectReturnDescription(
        report.returnReportedBy ?? l10n.theMember,
      ),
      confirmLabel: l10n.reject,
    );

    if (ok) {
      AppData.instance.rejectReturnReport(report);
    }
  }

  Future<void> _remove(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.removeThisReportQuestion,
      message: l10n.removeReportDescription(report.name),
      confirmLabel: l10n.remove,
    );

    if (ok) {
      AppData.instance.removeReport(report);

      if (context.mounted) {
        Navigator.of(context).pop();
      }
    }
  }

  Future<void> _addPhoto(BuildContext context) async {
    final photo = await pickPhoto(context);

    if (photo != null) {
      AppData.instance.setReportPhoto(report, photo);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reportDetails)),
      body: ListenableBuilder(
        listenable: AppData.instance,
        builder: (context, _) {
          final found = report.type == ReportType.found;
          final open = report.status == ReportStatus.open;
          final review = report.status == ReportStatus.pendingReview;
          final resolved = report.status == ReportStatus.resolved;

          final photo = report.photoPath;

          final hasHandover = found && report.handedOverTo != null;

          final placeholder = Center(
            child: Icon(
              categoryIcon(report.category),
              size: 72,
              color: FindyColors.accentFor(context),
            ),
          );

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    height: 200,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: FindyColors.primaryFor(context).withAlpha(60),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: FindyColors.borderFor(context)),
                    ),
                    child: photo == null
                        ? placeholder
                        : Image.memory(
                            photo,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => placeholder,
                          ),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      onPressed: () => _addPhoto(context),
                      icon: const Icon(Icons.add_a_photo_outlined, size: 18),
                      label: Text(
                        photo == null ? l10n.addPhoto : l10n.changePhoto,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      if (report.pinned)
                        Padding(
                          padding: EdgeInsetsDirectional.only(end: 8),
                          child: Icon(
                            Icons.push_pin,
                            color: FindyColors.accentFor(context),
                          ),
                        ),
                      Expanded(
                        child: Text(
                          report.name,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      typeChip(context, report.type),
                      statusChip(context, report),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Original report information
                  FindyCard(
                    child: Column(
                      children: [
                        InfoRow(l10n.category, report.category),
                        InfoRow(l10n.reportDate, fmtDate(context, report.date)),
                        InfoRow(l10n.location, report.location),
                        InfoRow(l10n.reportedBy, report.reporter),
                        InfoRow(
                          l10n.reporterPhone,
                          report.reporterPhone.isEmpty
                              ? '-'
                              : report.reporterPhone,
                        ),
                        InfoRow(l10n.description, report.description),
                        InfoRow(l10n.status, statusLabel(context, report)),
                      ],
                    ),
                  ),

                  // Member says the lost item was recovered.
                  if (review) ...[
                    const SizedBox(height: 12),
                    FindyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.returnReportedByMember,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InfoRow(l10n.member, report.returnReportedBy ?? '-'),
                          InfoRow(l10n.note, report.returnNote ?? '-'),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _rejectReturn(context),
                                  child: Text(l10n.reject),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FilledButton(
                                  onPressed: () => _resolve(
                                    context,
                                    initialName: report.returnReportedBy ?? '',
                                  ),
                                  child: Text(l10n.verify),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Recovery information for LOST reports.
                  if (resolved && !found) ...[
                    const SizedBox(height: 12),
                    FindyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.recoveryInformation,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InfoRow(l10n.recoveredBy, report.resolvedBy ?? '-'),
                          InfoRow(
                            l10n.phoneNumber,
                            report.resolvedByPhone ?? '-',
                          ),
                          InfoRow(
                            l10n.recoveryDate,
                            report.resolvedOn == null
                                ? '-'
                                : fmtDate(context, report.resolvedOn!),
                          ),
                        ],
                      ),
                    ),
                  ],

                  // Handover information for FOUND reports.
                  if (hasHandover) ...[
                    const SizedBox(height: 12),
                    FindyCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.handoverInformation,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InfoRow(l10n.receivedBy, report.handedOverTo ?? '-'),
                          InfoRow(
                            l10n.receiverPhone,
                            report.handedOverToPhone ?? '-',
                          ),
                          InfoRow(
                            l10n.handoverDate,
                            report.handedOverOn == null
                                ? '-'
                                : fmtDate(context, report.handedOverOn!),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // LOST: only open lost reports can be resolved.
                  if (open && !found) ...[
                    FilledButton.icon(
                      onPressed: () => _resolve(context),
                      icon: const Icon(Icons.check_circle),
                      label: Text(l10n.markAsResolved),
                    ),
                    const SizedBox(height: 10),
                  ],

                  // FOUND: record the person who received it.
                  // Its status remains Open.
                  if (open && found) ...[
                    FilledButton.icon(
                      onPressed: () => _resolve(
                        context,
                        initialName: report.handedOverTo ?? '',
                        initialPhone: report.handedOverToPhone ?? '',
                      ),
                      icon: const Icon(Icons.handshake),
                      label: Text(
                        hasHandover
                            ? l10n.updateHandoverInformation
                            : l10n.recordWhoTookThisItem,
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],

                  OutlinedButton.icon(
                    onPressed: () => AppData.instance.togglePin(report),
                    icon: Icon(
                      report.pinned ? Icons.push_pin : Icons.push_pin_outlined,
                    ),
                    label: Text(report.pinned ? l10n.unpin : l10n.pinToTop),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () => _remove(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: FindyColors.redFor(context),
                    ),
                    icon: const Icon(Icons.delete_outline),
                    label: Text(l10n.removeReport),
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

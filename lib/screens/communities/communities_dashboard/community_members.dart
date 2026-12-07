import 'package:flutter/material.dart';
import 'package:hello_ensia/l10n/generated/app_localizations.dart';

import 'community_home.dart';
import 'mock_data.dart';

// ---------------------------------------------------------------------------
// Members
// ---------------------------------------------------------------------------

class MembersPage extends StatefulWidget {
  const MembersPage({super.key});

  @override
  State<MembersPage> createState() => _MembersPageState();
}

class _MembersPageState extends State<MembersPage> {
  String _query = '';
  bool _showRequests = false;

  Future<void> _remove(Member m) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.removeMemberQuestion,
      message: l10n.removeMemberConfirmation(m.name),
      confirmLabel: l10n.remove,
    );
    if (ok) AppData.instance.removeMember(m);
  }

  Future<void> _decide(JoinRequest q, {required bool approve}) async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: approve ? l10n.approveRequestQuestion : l10n.rejectRequestQuestion,
      message: approve
          ? l10n.approveRequestConfirmation(q.name)
          : l10n.rejectRequestConfirmation(q.name),
      confirmLabel: approve ? l10n.approve : l10n.reject,
    );
    if (!ok) return;
    if (approve) {
      AppData.instance.approveRequest(q);
    } else {
      AppData.instance.rejectRequest(q);
    }
  }

  void _openDetails(Member m) {
    final l10n = AppLocalizations.of(context);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: FindyColors.card,
        title: Row(
          children: [
            Avatar(m.name),
            const SizedBox(width: 12),
            Expanded(child: Text(m.name)),
          ],
        ),
        content: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // The phone number is only shown here (details), not in the list,
              // so the admin sees it only when they open a member on purpose.
              InfoRow(l10n.phoneNumber, m.phone),
              InfoRow(l10n.joined, fmtDate(context, m.joined)),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.close),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: FindyColors.red),
            onPressed: () {
              Navigator.pop(ctx);
              _remove(m);
            },
            child: Text(l10n.remove),
          ),
        ],
      ),
    );
  }

  Widget _tabChip(String label, bool requests) {
    return ChoiceChip(
      label: Text(label),
      selected: _showRequests == requests,
      selectedColor: FindyColors.primary,
      onSelected: (_) => setState(() => _showRequests = requests),
    );
  }

  Widget _memberList(BuildContext context, AppData d) {
    final l10n = AppLocalizations.of(context);
    final q = _query.trim().toLowerCase();
    final list = d.members
        .where((m) => q.isEmpty || m.name.toLowerCase().contains(q))
        .toList();
    return Column(
      children: [
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: InputDecoration(
            hintText: l10n.searchMembers,
            prefixIcon: Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              l10n.noMembersFound,
              style: TextStyle(color: FindyColors.muted),
            ),
          ),
        for (final m in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FindyCard(
              onTap: () => _openDetails(m),
              padding: const EdgeInsets.fromLTRB(16, 12, 6, 12),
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
                        Text(
                          l10n.joinedDate(fmtDate(context, m.joined)),
                          style: const TextStyle(
                            color: FindyColors.muted,
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.removeMemberAction,
                    onPressed: () => _remove(m),
                    icon: const Icon(
                      Icons.person_remove_outlined,
                      color: FindyColors.red,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _requestList(BuildContext context, AppData d) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        if (!d.requiresApproval)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.publicCommunityApprovalHint,
              style: TextStyle(color: FindyColors.muted, fontSize: 12.5),
            ),
          ),
        if (d.requests.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              l10n.noPendingRequests,
              style: TextStyle(color: FindyColors.muted),
            ),
          ),
        for (final r in d.requests)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: FindyCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Avatar(r.name),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              l10n.requestedDate(
                                fmtDate(context, r.requestedOn),
                              ),
                              style: const TextStyle(
                                color: FindyColors.muted,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusChip(l10n.pending, FindyColors.amber),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => _decide(r, approve: false),
                        child: Text(l10n.reject),
                      ),
                      const SizedBox(width: 10),
                      FilledButton(
                        onPressed: () => _decide(r, approve: true),
                        child: Text(l10n.approve),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppData.instance,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final d = AppData.instance;
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            PageHeader(
              title: l10n.members,
              subtitle: l10n.communityMembersCount(d.members.length),
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _tabChip(l10n.memberCountTab(d.members.length), false),
                _tabChip(l10n.requestCountTab(d.requests.length), true),
              ],
            ),
            const SizedBox(height: 16),
            if (_showRequests)
              _requestList(context, d)
            else
              _memberList(context, d),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Settings
// ---------------------------------------------------------------------------

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final _d = AppData.instance;
  late final TextEditingController _name = TextEditingController(text: _d.name);
  late final TextEditingController _description = TextEditingController(
    text: _d.description,
  );
  late final TextEditingController _phone = TextEditingController(
    text: _d.phone,
  );
  late final TextEditingController _address = TextEditingController(
    text: _d.address,
  );
  late final TextEditingController _guidelines = TextEditingController(
    text: _d.guidelines,
  );
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    _phone.dispose();
    _address.dispose();
    _guidelines.dispose();
    super.dispose();
  }

  void _save() {
    final l10n = AppLocalizations.of(context);
    if (!_formKey.currentState!.validate()) return;
    _d.updateInfo(
      newName: _name.text.trim(),
      newDescription: _description.text.trim(),
      newPhone: _phone.text.trim(),
      newAddress: _address.text.trim(),
      newGuidelines: _guidelines.text.trim(),
    );
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.communityInformationSaved)));
  }

  // The selected photo is now Uint8List data, not a file path.
  Future<void> _choosePhoto() async {
    final photo = await pickPhoto(context);
    if (photo != null) {
      setState(() => _d.setCommunityPhoto(photo));
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final ok = await confirmDialog(
      context,
      title: l10n.deleteCommunityQuestion,
      message: l10n.deleteCommunityConfirmation(_d.name),
      confirmLabel: l10n.delete,
    );
    if (ok) _d.deleteCommunity();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final d = _d;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        PageHeader(title: l10n.communitySettings, subtitle: l10n.manage),
        FindyCard(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.communityPhoto,
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    CommunityImage(d.communityPhoto, size: 72),
                    const SizedBox(width: 14),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: _choosePhoto,
                          icon: const Icon(
                            Icons.add_a_photo_outlined,
                            size: 18,
                          ),
                          label: Text(
                            d.communityPhoto == null
                                ? l10n.addPhoto
                                : l10n.changePhoto,
                          ),
                        ),
                        if (d.communityPhoto != null)
                          TextButton(
                            onPressed: () =>
                                setState(() => d.setCommunityPhoto(null)),
                            child: Text(l10n.remove),
                          ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(labelText: l10n.communityName),
                  validator: (v) =>
                      (v ?? '').trim().isEmpty ? l10n.nameIsRequired : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _description,
                  maxLines: 3,
                  decoration: InputDecoration(labelText: l10n.description),
                  validator: (v) => (v ?? '').trim().isEmpty
                      ? l10n.descriptionIsRequired
                      : null,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phone,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: l10n.phoneNumber,
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _address,
                  decoration: InputDecoration(
                    labelText: l10n.address,
                    prefixIcon: Icon(Icons.place_outlined),
                  ),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _guidelines,
                  maxLines: 6,
                  decoration: InputDecoration(
                    labelText: l10n.communityGuidelines,
                    helperText: l10n.communityGuidelinesHelper,
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save_outlined),
                  label: Text(l10n.saveChanges),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        FindyCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.membership,
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.requireApprovalToJoin),
                subtitle: Text(
                  d.requiresApproval
                      ? l10n.privateApprovalDescription
                      : l10n.publicJoinDescription,
                  style: const TextStyle(color: FindyColors.muted),
                ),
                value: d.requiresApproval,
                onChanged: (v) => setState(() => d.setRequiresApproval(v)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FindyCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l10n.communityStatus,
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  StatusChip(d.status, FindyColors.green),
                ],
              ),
              const SizedBox(height: 6),
              InfoRow(l10n.admin, d.creator),
              InfoRow(l10n.created, fmtDate(context, d.createdOn)),
              Text(
                l10n.approvedByFindyAdmin,
                style: TextStyle(color: FindyColors.muted, fontSize: 12.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FindyCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.dangerZone,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: FindyColors.red,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.deletingCommunityDescription,
                style: TextStyle(color: FindyColors.muted, fontSize: 12.5),
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _delete,
                style: OutlinedButton.styleFrom(
                  foregroundColor: FindyColors.red,
                ),
                icon: const Icon(Icons.delete_forever_outlined),
                label: Text(l10n.delete),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

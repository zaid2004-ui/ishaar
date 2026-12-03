import 'package:flutter/material.dart';
import 'package:ishaar/core/utils/theme/app_icons.dart';
import 'package:ishaar/model/approval/data/respons_data_approval.dart';

/// features/approval/view/widget/approval_card.dart
class ApprovalCard extends StatelessWidget {
  const ApprovalCard({
    super.key,
    required this.item,
    required this.onApprove,
    required this.onReject,
    required this.onTap,
  });

  final ResponsDataApproval item;
  final VoidCallback onApprove;
  final VoidCallback onReject;
  final VoidCallback onTap;

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return const Color(0xFF146C2E);
      case 'rejected':
      case 'overdue':
        return const Color(0xFFB3261E);
      default: // pending
        return const Color(0xFFBF6800);
    }
  }

  String _statusText(String status) {
    final s = status.toLowerCase();
    return s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
  }

  String _formatDate(DateTime date) {
    final d = date.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year}  ${two(d.hour)}:${two(d.minute)}';
  }

  Widget _info(BuildContext context, IconData icon, String text) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: onPrimary),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall!
              .copyWith(color: onPrimary),
        ),
      ],
    );
  }

  Widget _tag(BuildContext context, String text) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: onPrimary.withAlpha(120)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodySmall!
            .copyWith(color: onPrimary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final scheduled = item.timeline.scheduledAt;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        decoration: BoxDecoration(
          color: colorScheme.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // title + status
            Row(
              children: [
                Icon(AppIcons.notification, color: colorScheme.onPrimary),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item.title,
                    style: textTheme.bodyMedium!.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: _statusColor(item.status.approval),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _statusText(item.status.approval),
                    style: textTheme.bodySmall!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // message preview
            Text(
              item.template.message.raw.trim(),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: textTheme.bodySmall!.copyWith(
                color: colorScheme.onPrimary,
              ),
            ),
            const SizedBox(height: 12),

            // channel • scope + tags
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  '${item.channel} • ${item.scope}',
                  style: textTheme.bodySmall!.copyWith(
                    color: colorScheme.onPrimary,
                  ),
                ),
                if (item.testMode.enabled) _tag(context, 'Test'),
                if (item.sendMode.isRecurring)
                  _tag(context, item.sendMode.recurringPattern ?? 'Recurring'),
              ],
            ),
            const SizedBox(height: 10),

            // recipients + date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _info(
                  context,
                  Icons.people_outline,
                  '${item.audience.estimatedRecipients}',
                ),
                _info(
                  context,
                  Icons.access_time,
                  _formatDate(scheduled ?? item.timeline.createdAt),
                ),
              ],
            ),

            // actions: only when the backend allows it
            if (item.canTakeAction) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onReject,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colorScheme.onPrimary,
                        side: BorderSide(color: colorScheme.onPrimary),
                        minimumSize: const Size.fromHeight(46),
                      ),
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: onApprove,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorScheme.onPrimary,
                        foregroundColor: colorScheme.primary,
                        minimumSize: const Size.fromHeight(46),
                      ),
                      child: const Text('Approve'),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

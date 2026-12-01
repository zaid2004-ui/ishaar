import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/core/utils/theme/app_icons.dart';
import 'package:ishaar/features/scheduled_notifications/view_model/cubit.dart';

class ListviewScheduled extends StatelessWidget {
  const ListviewScheduled({super.key});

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

  Color _statusColor(String status) {
    switch (status) {
      case 'Sent':
      case 'Approved':
        return const Color(0xFF146C2E); // أخضر
      case 'Failed':
      case 'Rejected':
      case 'Overdue for Approval':
        return const Color(0xFFB3261E); // أحمر
      default:
        return const Color(0xFFBF6800); // برتقالي (Pending وغيره)
    }
  }

  String _formatDate(DateTime date) {
    final d = date.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year}  ${two(d.hour)}:${two(d.minute)}';
  }

  // monthly -> Monthly
  String _capitalize(String text) =>
      '${text[0].toUpperCase()}${text.substring(1)}';

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CubitScheduledNotifications>();

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView.builder(
      itemCount: cubit.dataScheduledNotification.length,
      itemBuilder: (context, index) {
        final item = cubit.dataScheduledNotification[index];

        final String status = item.status;
        final bool isRecurring = item.isRecurring;
        final String? pattern = item.recurringPattern;
        final bool isEnabled = item.isEnabled;
        final DateTime date = item.nextScheduledAt ?? item.scheduledAt;

        return Container(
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
                      textAlign: TextAlign.start,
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
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _statusColor(status),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      status,
                      style: textTheme.bodySmall!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // message type + scope (+ Paused إذا الجدولة موقوفة)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.messageType} • ${item.scope}',
                      style: textTheme.bodySmall!.copyWith(
                        color: colorScheme.onPrimary,
                      ),
                    ),
                  ),
                  if (!isEnabled)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(40),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Paused',
                        style: textTheme.bodySmall!.copyWith(
                          color: colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),

              // recipients + repeat + date
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _info(
                    context,
                    Icons.people_outline,
                    '${item.recipientCount}',
                  ),
                  _info(
                    context,
                    Icons.repeat,
                    isRecurring && pattern != null
                        ? _capitalize(pattern)
                        : 'One-time',
                  ),
                  _info(context, Icons.access_time, _formatDate(date)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

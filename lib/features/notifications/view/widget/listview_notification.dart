import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/core/utils/theme/app_icons.dart';
import 'package:ishaar/features/notifications/view_model/cubit.dart';

class ListviewNotification extends StatelessWidget {
  const ListviewNotification({super.key});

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
        return const Color(0xFF146C2E);
      case 'Failed':
      case 'Rejected':
        return const Color(0xFFB3261E);
      default:
        return const Color(0xFFBF6800);
    }
  }

  //date
  String _formatDate(DateTime date) {
    final d = date.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.day}/${d.month}/${d.year}  ${two(d.hour)}:${two(d.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CubitNotification>();
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView.builder(
      controller: cubit.scrollController, // ضروري للـ pagination
      itemCount: cubit.dataNotification.length + (cubit.hasNext ? 1 : 0),
      itemBuilder: (context, index) {
        // آخر عنصر = spinner تبع "تحميل المزيد"
        if (index >= cubit.dataNotification.length) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final item = cubit.dataNotification[index];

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
                      color: _statusColor(item.status),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      item.status,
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

              // message type + scope
              Text(
                '${item.messageType} • ${item.scope}',
                style: textTheme.bodySmall!.copyWith(
                  color: colorScheme.onPrimary,
                ),
              ),
              const SizedBox(height: 10),

              // recipients + date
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
                    Icons.access_time,
                    _formatDate(
                      item.sentAt ?? item.scheduledAt ?? item.createdAt,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

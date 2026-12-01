import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/notifications/view_model/cubit.dart';

class Category extends StatelessWidget {
  const Category({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CubitNotification>();
    final colorScheme = Theme.of(context).colorScheme;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 3,

      itemBuilder: (context, index) {
        final data = cubit.dataNotification[index].status;

        final selected = index == 0;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: ChoiceChip(
            label: Text(data),
            selected: selected,
            showCheckmark: false,
            selectedColor: colorScheme.primary,
            labelStyle: TextStyle(
              color: selected ? colorScheme.onPrimary : colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            onSelected: (_) {},
          ),
        );
      },
    );
  }
}

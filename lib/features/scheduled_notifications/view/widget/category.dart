import 'package:flutter/material.dart';

class CategoryScheduled extends StatelessWidget {
  const CategoryScheduled({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 3,

      itemBuilder: (context, index) {
        final selected = index == 0;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: ChoiceChip(
            label: Text('data'),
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

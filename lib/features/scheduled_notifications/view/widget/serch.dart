import 'package:flutter/material.dart';
import 'package:ishaar/core/utils/theme/app_icons.dart';

class SearchScheduled extends StatelessWidget {
  const SearchScheduled({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      constraints: const BoxConstraints(minHeight: 40, maxHeight: 40),
      controller: null,
      leading: Icon(AppIcons.search),
      hintText: 'Search ',
      onChanged: (value) {},
    );
  }
}

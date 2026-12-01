import 'package:flutter/material.dart';
import 'package:ishaar/core/routes/app_pages.dart';
import 'package:ishaar/core/routes/app_routes.dart';
import 'package:ishaar/core/utils/theme/app_icons.dart';
import 'package:ishaar/core/utils/widgets/custom_appbar.dart';
import 'package:ishaar/core/utils/widgets/custom_nav_tile.dart';
import 'package:ishaar/core/utils/widgets/custom_row_title_subtitle.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: Text('Setting')),
      body: Padding(
        padding: EdgeInsetsGeometry.all(10),

        child: Column(
          children: [
            NavTile(
              icon: Icons.palette,
              title: 'Theme',
              onTap: () => AppRoutes.pushNamed(AppPages.themeScreen),
            ),
            SizedBox(height: 10),
            NavTile(
              icon: Icons.language,
              title: 'language',
              onTap: () => AppRoutes.pushNamed(AppPages.languageScreen),
            ),
          ],
        ),
      ),
    );
  }
}

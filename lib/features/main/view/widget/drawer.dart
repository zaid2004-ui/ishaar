import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ishaar/core/routes/app_pages.dart';
import 'package:ishaar/core/routes/app_routes.dart';
import 'package:ishaar/core/utils/images/app_images.dart';
import 'package:ishaar/core/utils/widgets/custom_listtile_drawer.dart';
import 'package:ishaar/l10n/app_localizations.dart';

class DreaweWidget extends StatelessWidget {
  const DreaweWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.asset(AppImages.iconImage, width: 100),
              Text(
                'Ishaar',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 40,
                  fontWeight: FontWeight.w200,
                  letterSpacing: 4,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 50),

              Divider(
                height: 1,
                thickness: 0.4,
                color: Theme.of(context).colorScheme.onSurface,
              ),
              const SizedBox(height: 50),
              InkWell(
                onTap: () => AppRoutes.pushNamed(AppPages.settingScreen),
                child: CustomListTileDrawer(
                  iconData: Icons.settings_outlined,
                  title: 'Settings',
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 20),
              CustomListTileDrawer(
                iconData: Icons.info_outline,
                title: 'About',
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

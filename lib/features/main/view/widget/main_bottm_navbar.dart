import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ishaar/features/main/view_model/cubit.dart';
import 'package:ishaar/features/main/view_model/state.dart';

class MainBottomNavBar extends StatelessWidget {
  const MainBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CubitMain, MainState>(
      builder: (BuildContext context, state) {
        final cubit = context.read<CubitMain>();
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Divider(
              height: 1,
              thickness: 0.4,
              color: Theme.of(context).colorScheme.onSurface,
            ),

            NavigationBarTheme(
              data: NavigationBarThemeData(
                iconTheme: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return IconThemeData(
                      color: Theme.of(context).colorScheme.onPrimary,
                    );
                  }

                  return IconThemeData(
                    color: Theme.of(context).colorScheme.primary,
                  );
                }),
                labelTextStyle: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                    );
                  }

                  return TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                  );
                }),
              ),
              child: NavigationBar(
                backgroundColor: Theme.of(context).colorScheme.surface,
                selectedIndex: cubit.navBarIndex,
                onDestinationSelected: (index) {
                  cubit.changeNavBarIndex(index: index);
                },
                indicatorColor: Theme.of(context).colorScheme.primary,
                indicatorShape: CircleBorder(),
                destinations: [
                  NavigationDestination(
                    icon: Icon(Icons.schedule),
                    selectedIcon: Icon(Icons.schedule_outlined),
                    label: 'Scheduled',
                  ),

                  NavigationDestination(
                    icon: Icon(Icons.notifications_active),
                    selectedIcon: Icon(Icons.notifications_active_outlined),
                    label: 'Notification',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.approval),
                    selectedIcon: Icon(Icons.approval_outlined),
                    label: 'Approval',
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

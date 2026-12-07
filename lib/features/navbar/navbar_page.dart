import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:note_app/features/notes/presentation/pages/home_page.dart';
import 'package:note_app/features/notes/presentation/pages/settings_page.dart';
import 'package:note_app/features/notes/presentation/providers/navbar_provider.dart';

class NavbarPage extends ConsumerWidget {
  const NavbarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentindex = ref.watch(navbarProvider);
    return Scaffold(
      body: IndexedStack(
        index: currentindex,
        children: [HomePage(), SettingsPage()],
      ),

      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          ref.read(navbarProvider.notifier).currentIndex(value);
        },

        currentIndex: currentindex,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

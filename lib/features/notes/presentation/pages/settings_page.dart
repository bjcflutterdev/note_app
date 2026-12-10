import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:note_app/features/auth/presentation/pages/login_page.dart';
import 'package:note_app/features/notes/presentation/pages/profile_image.dart';
import 'package:note_app/features/notes/presentation/providers/navbar_provider.dart';
import 'package:note_app/features/notes/presentation/providers/theme_mode_provider.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_listile.dart';
import 'package:note_app/features/notes/presentation/widgets/custom_text.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: CustomText(text: 'Settings')),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                border: Border.all(width: 0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage('assets/images/pro4.jpg'),
                ),
                title: CustomText(text: 'bjc dev'),
                subtitle: CustomText(text: 'flutter dev'),
                trailing: Icon(Icons.chevron_right_outlined, size: 30),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomText(text: 'Other Settings'),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: ListView(
                  children: [
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.person),
                        title: 'Profile details',
                        trailing: Icon(Icons.chevron_right),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ProfileImage()),
                        ),
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.lock),
                        title: 'Password',
                        trailing: Icon(Icons.chevron_right),
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.notifications),
                        title: 'Notification',
                        trailing: Icon(Icons.chevron_right),
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.dark_mode),
                        title: 'Dark mode',
                        trailing: Switch.adaptive(
                          value: themeMode == ThemeMode.dark,
                          onChanged: (value) {
                            ref
                                .read(themeModeProvider.notifier)
                                .toggleTheme(value);
                          },
                        ),
                      ),
                    ),

                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.info),
                        title: 'about Note app',
                        trailing: Icon(Icons.chevron_right),
                        onTap: () {},
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.sms),
                        title: 'Help/FAQ',
                        trailing: Icon(Icons.chevron_right),
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.delete),
                        title: 'Deactivate my account',
                        trailing: Icon(Icons.chevron_right),
                        //textColor: Colors.red,
                        iconColor: Colors.red,
                        titleStyle: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Card(
                      child: CustomListile(
                        leading: Icon(Icons.logout),
                        title: 'Sign out',
                        trailing: Icon(Icons.chevron_right),
                        iconColor: Colors.red,
                        titleStyle: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                        onTap: () async {
                          final shouldSignOut = await showDialog<bool>(
                            context: context,
                            builder: (dialogContext) => AlertDialog(
                              title: const Text('Sign out'),
                              content: const Text(
                                'Are you sure you want to sign out?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(dialogContext, false),
                                  child: const Text('Cancel'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(dialogContext, true),
                                  child: const Text(
                                    'Sign out',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          );

                          if (shouldSignOut == true && context.mounted) {
                            ref.read(navbarProvider.notifier).currentIndex(0);
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const LoginPage(),
                              ),
                              (route) => false,
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

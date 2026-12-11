import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/user_provider.dart';
import '../../../../l10n/app_localizations.dart';

class FarmerDrawer extends ConsumerWidget {
  const FarmerDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(userProvider);

    return Drawer(
      backgroundColor: const Color(0xFFF3F4F6),
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1D4ED8), Color(0xFF2563EB), Color(0xFF0EA5E9)],
                    ),
                  ),
                  accountName: Text(user.fullName, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  accountEmail: Text(user.email, style: const TextStyle(color: Colors.white70)),
                  currentAccountPicture: const CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, color: Color(0xFF2563EB), size: 32),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.settings_outlined, color: Colors.black87),
                  title: Text(l10n.settings, style: const TextStyle(color: Colors.black87)),
                  onTap: () {
                    context.push('/settings');
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(border: Border(top: BorderSide(color: Colors.black12)), color: Colors.white),
            child: InkWell(
              onTap: () {
                ref.read(userProvider.notifier).updateUser(
                      fullName: 'Guest User',
                      email: 'guest@example.com',
                      phone: '',
                      role: 'Livestock Owner',
                    );
                context.go('/login');
              },
              borderRadius: BorderRadius.circular(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.logout, color: Colors.red, size: 22),
                  const SizedBox(width: 10),
                  Text(l10n.logout, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

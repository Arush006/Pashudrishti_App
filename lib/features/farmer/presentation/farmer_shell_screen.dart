import 'package:flutter/material.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/glass_container.dart';
import '../../../shared/widgets/main_background.dart';
import 'farmer_cases_screen.dart';
import 'farmer_doctors_screen.dart';
import 'farmer_home_screen.dart';
import 'farmer_profile_screen.dart';
import 'submit_case_screen.dart';

class FarmerShellScreen extends StatefulWidget {
  const FarmerShellScreen({super.key});

  @override
  State<FarmerShellScreen> createState() => _FarmerShellScreenState();
}

class _FarmerShellScreenState extends State<FarmerShellScreen> {
  int _currentIndex = 0;

  void _navigateToTab(int index) {
    setState(() => _currentIndex = index);
  }

  late final List<Widget> _screens = [
    FarmerHomeScreen(onNavigateToTab: _navigateToTab),
    const FarmerCasesScreen(),
    const SubmitCaseScreen(),
    const FarmerDoctorsScreen(),
    const FarmerProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBody: true,
      body: MainBackground(
        child: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: GlassContainer(
            borderRadius: BorderRadius.circular(28),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home_rounded, l10n.home, 0),
                _buildNavItem(Icons.list_alt_rounded, l10n.cases, 1),
                _buildNavItem(Icons.auto_awesome, l10n.aiAssistant, 2),
                _buildNavItem(Icons.medical_services_outlined, l10n.doctors, 3),
                _buildNavItem(Icons.person_rounded, l10n.profile, 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isActive = _currentIndex == index;
    final color = isActive ? const Color(0xFF2563EB) : const Color(0xFF64748B);

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => _currentIndex = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF2563EB).withValues(alpha: 0.12) : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: isActive ? 1.12 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

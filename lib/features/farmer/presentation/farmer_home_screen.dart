import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/services/api_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/case_summary_card.dart';
import '../../../shared/widgets/glass_container.dart';
import 'widgets/farmer_drawer.dart';

class FarmerHomeScreen extends ConsumerStatefulWidget {
  final void Function(int index)? onNavigateToTab;

  const FarmerHomeScreen({super.key, this.onNavigateToTab});

  @override
  ConsumerState<FarmerHomeScreen> createState() => _FarmerHomeScreenState();
}

class _FarmerHomeScreenState extends ConsumerState<FarmerHomeScreen> {
  bool _isLoading = true;
  Map<String, dynamic> _dashboard = {};
  List<dynamic> _recentCases = [];

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    final token = ref.read(userProvider).token;
    if (token.isEmpty) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final results = await Future.wait([
        ApiService.getUserDashboard(token),
        ApiService.getMyCases(token),
      ]);
      if (!mounted) return;
      setState(() {
        _dashboard = results[0] as Map<String, dynamic>;
        _recentCases = (results[1] as List<dynamic>).take(2).toList();
        _isLoading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(userProvider);
    final totalCases = (_dashboard['totalCases'] ?? 0) as num;
    final pendingCases = (_dashboard['pendingCases'] ?? 0) as num;
    final resolvedCases = (_dashboard['resolvedCases'] ?? 0) as num;
    final nearbyDoctors = ((_dashboard['nearbyDoctors'] as List?) ?? []).length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text('Pashudrishti', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: const FarmerDrawer(),
      body: RefreshIndicator(
        onRefresh: _loadDashboard,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) => Opacity(
            opacity: value,
            child: Transform.translate(offset: Offset(0, 14 * (1 - value)), child: child),
          ),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(left: 20, right: 20, bottom: 110),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, ${user.fullName}',
                  style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                const SizedBox(height: 6),
                Text(
                  'Track your animal health and connect with expert veterinarians',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 13.5),
                ),
                const SizedBox(height: 20),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.25,
                  children: [
                    _buildSummaryCard(l10n.totalCases, _isLoading ? '...' : '$totalCases', Icons.pets, const Color(0xFFEC4899)),
                    _buildSummaryCard(l10n.pendingCases, _isLoading ? '...' : '$pendingCases', Icons.pending_actions, const Color(0xFFF59E0B)),
                    _buildSummaryCard(l10n.resolvedCases, _isLoading ? '...' : '$resolvedCases', Icons.verified_outlined, const Color(0xFF2563EB)),
                    _buildSummaryCard(l10n.nearbyDoctors, _isLoading ? '...' : '$nearbyDoctors', Icons.medical_services_outlined, const Color(0xFF8B5CF6)),
                  ],
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildQuickAction('+ ${l10n.newHealthCase}', const Color(0xFF2563EB), Colors.white, () {
                        widget.onNavigateToTab?.call(2);
                      }),
                      const SizedBox(width: 10),
                      _buildQuickAction(l10n.nearbyDoctors, Colors.green, Colors.white, () {
                        widget.onNavigateToTab?.call(3);
                      }),
                      const SizedBox(width: 10),
                      _buildGlassQuickAction(l10n.aiAssistant, () {
                        widget.onNavigateToTab?.call(2);
                      }),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(l10n.recentCases, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                    TextButton(onPressed: () => widget.onNavigateToTab?.call(1), child: Text(l10n.viewAll)),
                  ],
                ),
                const SizedBox(height: 8),
                if (_recentCases.isEmpty && !_isLoading)
                  GlassContainer(
                    padding: const EdgeInsets.all(20),
                    borderRadius: BorderRadius.circular(20),
                    child: Center(
                      child: Text(l10n.noCasesFound, style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.w500)),
                    ),
                  )
                else
                  ..._recentCases.map((item) {
                    final map = item as Map<String, dynamic>;
                    final created = map['created_at']?.toString() ?? '';
                    return CaseSummaryCard(
                      caseId: '#${map['id'] ?? 0}',
                      date: created.isEmpty ? 'N/A' : created.split('T').first,
                      animalAndLocation: '${map['animal_type'] ?? 'Animal'} - ${map['location'] ?? 'Unknown'}',
                      status: (map['status'] ?? l10n.pending).toString(),
                      diseaseStatus: (map['disease_name'] ?? 'Pending Review').toString(),
                    );
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, IconData icon, Color iconColor) {
    return GlassContainer(
      padding: const EdgeInsets.all(14),
      borderRadius: BorderRadius.circular(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
          Text(title, style: const TextStyle(color: Color(0xFF64748B), fontSize: 12, fontWeight: FontWeight.w500), overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildQuickAction(String title, Color bgColor, Color textColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [BoxShadow(color: bgColor.withValues(alpha: 0.28), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        alignment: Alignment.center,
        child: Text(title, style: TextStyle(color: textColor, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildGlassQuickAction(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: GlassContainer(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        borderRadius: BorderRadius.circular(24),
        child: Center(child: Text(title, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold))),
      ),
    );
  }
}

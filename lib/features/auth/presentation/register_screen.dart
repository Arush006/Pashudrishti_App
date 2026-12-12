import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/providers/user_provider.dart';
import '../../../core/services/api_service.dart';
import '../../../shared/widgets/glass_container.dart';
import '../../../shared/widgets/main_background.dart';
import '../../../shared/widgets/mock_captcha.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  late final AnimationController _animController;
  late final Animation<double> _fade;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String _accountType = 'Livestock Owner';
  bool _isCaptchaVerified = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 550))..forward();
    _fade = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _animController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _showSnack(String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: color));
  }

  Future<void> _handleRegister() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      _showSnack('Passwords do not match', Colors.redAccent);
      return;
    }
    if (!_isCaptchaVerified) {
      _showSnack('Please complete the captcha', Colors.redAccent);
      return;
    }
    setState(() => _isLoading = true);
    try {
      final response = await ApiService.register(
        name: _nameController.text, email: _emailController.text,
        password: _passwordController.text, role: _accountType, phone: _phoneController.text,
      );
      final userData = response['user'] as Map<String, dynamic>? ?? {};
      final token = response['token']?.toString() ?? '';
      final role = ApiService.roleForUi(userData['role']?.toString());
      ref.read(userProvider.notifier).updateUser(
            fullName: userData['name']?.toString() ?? _nameController.text,
            email: userData['email']?.toString() ?? _emailController.text,
            phone: _phoneController.text, role: role, token: token,
          );
      if (!mounted) return;
      FocusScope.of(context).unfocus();
      ScaffoldMessenger.of(context).clearSnackBars();
      _showSnack('Registration successful!', Colors.green);
      await Future.delayed(const Duration(milliseconds: 600));
      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      if (context.canPop()) { context.pop(); } else { context.go('/login'); }
    } catch (error) {
      if (mounted) _showSnack(error.toString().replaceFirst('Exception: ', ''), Colors.redAccent);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildRoleCard(String title, IconData icon) {
    final selected = _accountType == title;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _accountType = title),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF2563EB).withValues(alpha: 0.14) : Colors.white.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? const Color(0xFF2563EB) : Colors.white.withValues(alpha: 0.8),
              width: selected ? 1.8 : 1.2,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, size: 22, color: selected ? const Color(0xFF2563EB) : const Color(0xFF64748B)),
              const SizedBox(height: 6),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  color: selected ? const Color(0xFF1D4ED8) : const Color(0xFF334155),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: MainBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: FadeTransition(
            opacity: _fade,
            child: GlassContainer(
              padding: const EdgeInsets.all(24.0),
              borderRadius: BorderRadius.circular(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Join Pashudrishti for livestock health care',
                    style: TextStyle(fontSize: 13, color: Color(0xFF64748B)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      _buildRoleCard('Livestock Owner', Icons.agriculture),
                      const SizedBox(width: 12),
                      _buildRoleCard('Veterinarian', Icons.medical_services_outlined),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline, color: Color(0xFF2563EB))),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _emailController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(Icons.mail_outline, color: Color(0xFF2563EB))),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _phoneController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Phone Number', prefixIcon: Icon(Icons.phone_outlined, color: Color(0xFF2563EB))),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      labelText: 'Create Password',
                      prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF2563EB)),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: const Color(0xFF64748B)),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _confirmPasswordController,
                    obscureText: _obscureConfirmPassword,
                    decoration: InputDecoration(
                      labelText: 'Re-enter Password',
                      prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFF2563EB)),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureConfirmPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: const Color(0xFF64748B)),
                        onPressed: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  MockCaptcha(
                    onVerificationChanged: (isVerified) => setState(() => _isCaptchaVerified = isVerified),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleRegister,
                    child: _isLoading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white))
                        : const Text('Register', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../widgets/common_widgets.dart';
import 'main_nav_screen.dart';

/// MAHMOOTH Login Screen
/// Implements "The Digital Atelier" quiet luxury aesthetic
class LoginScreen extends StatefulWidget {
  final VoidCallback? onLoginSuccess;
  
  const LoginScreen({super.key, this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  // Login fields
  final _loginEmailCtrl = TextEditingController();
  final _loginPasswordCtrl = TextEditingController();
  bool _loginPasswordVisible = false;
  final _loginFormKey = GlobalKey<FormState>();

  // Register fields
  final _regNameCtrl = TextEditingController();
  final _regEmailCtrl = TextEditingController();
  final _regPasswordCtrl = TextEditingController();
  final _regConfirmCtrl = TextEditingController();
  bool _regPasswordVisible = false;
  final _regFormKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmailCtrl.dispose();
    _loginPasswordCtrl.dispose();
    _regNameCtrl.dispose();
    _regEmailCtrl.dispose();
    _regPasswordCtrl.dispose();
    _regConfirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_loginFormKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.login(
      _loginEmailCtrl.text.trim(),
      _loginPasswordCtrl.text,
    );
    if (ok && mounted) {
      if (widget.onLoginSuccess != null) {
        widget.onLoginSuccess!();
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainNavScreen()),
        );
      }
    }
  }

  Future<void> _register() async {
    if (!_regFormKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      name: _regNameCtrl.text.trim(),
      email: _regEmailCtrl.text.trim(),
      password: _regPasswordCtrl.text,
    );
    if (ok && mounted) {
      if (widget.onLoginSuccess != null) {
        widget.onLoginSuccess!();
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainNavScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Editorial Header ──────────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: Column(
                children: [
                  Text('MAHMOOTH', style: AppTextStyles.logoText.copyWith(fontSize: 32)),
                  const SizedBox(height: 8),
                  Text(
                    "ESTABLISHED IN THE NOCTURNAL ATELIER",
                    style: AppTextStyles.labelCaps.copyWith(color: AppColors.outline),
                  ),
                ],
              ),
            ),

            // ── Minimalist Tab Bar ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: TabBar(
                controller: _tabController,
                indicatorWeight: 1,
                tabs: const [
                  Tab(text: 'SIGN IN'),
                  Tab(text: 'JOIN US'),
                ],
              ),
            ),

            // ── Tab Content ───────────────────────────────────────────────
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildLoginTab(),
                  _buildRegisterTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginTab() {
    return Consumer<AuthProvider>(
      builder: (_, auth, __) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(40, 40, 40, 40),
        child: Form(
          key: _loginFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome back.', style: AppTextStyles.h1),
              const SizedBox(height: 32),
              TextFormField(
                controller: _loginEmailCtrl,
                decoration: const InputDecoration(
                  labelText: 'EMAIL ADDRESS',
                  hintText: 'name@atelier.com',
                ),
                validator: (v) => v == null || v.isEmpty ? 'Email is required' : null,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _loginPasswordCtrl,
                obscureText: !_loginPasswordVisible,
                decoration: InputDecoration(
                  labelText: 'PASSWORD',
                  suffixIcon: IconButton(
                    icon: Icon(
                      _loginPasswordVisible
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 18,
                    ),
                    onPressed: () => setState(() => _loginPasswordVisible = !_loginPasswordVisible),
                  ),
                ),
                validator: (v) => v == null || v.isEmpty ? 'Password is required' : null,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text('FORGOT PASSWORD?'),
                ),
              ),
              if (auth.errorMessage != null) ...[
                const SizedBox(height: 16),
                Text(auth.errorMessage!,
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.error)),
              ],
              const SizedBox(height: 48),
              GoldButton(
                label: 'SIGN IN',
                onPressed: _login,
                isLoading: auth.isLoading,
              ),
              const SizedBox(height: 40),
              Center(child: Text('OR CONTINUE WITH', style: AppTextStyles.labelCaps)),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: _socialButton(
                      label: 'GOOGLE',
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _socialButton(
                      label: 'GUEST',
                      onTap: () {
                        context.read<AuthProvider>().loginAsGuest();
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const MainNavScreen()));
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRegisterTab() {
    return Consumer<AuthProvider>(
      builder: (_, auth, __) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(40, 40, 40, 40),
        child: Form(
          key: _regFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Create Account.', style: AppTextStyles.h1),
              const SizedBox(height: 32),
              TextFormField(
                controller: _regNameCtrl,
                decoration: const InputDecoration(labelText: 'FULL NAME'),
                validator: (v) => v == null || v.isEmpty ? 'Name is required' : null,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _regEmailCtrl,
                decoration: const InputDecoration(labelText: 'EMAIL ADDRESS'),
                validator: (v) => v == null || v.isEmpty ? 'Email is required' : null,
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _regPasswordCtrl,
                obscureText: !_regPasswordVisible,
                decoration: InputDecoration(
                  labelText: 'PASSWORD',
                  suffixIcon: IconButton(
                    icon: Icon(_regPasswordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 18),
                    onPressed: () => setState(() => _regPasswordVisible = !_regPasswordVisible),
                  ),
                ),
                validator: (v) => v == null || v.length < 6 ? 'Min 6 characters' : null,
              ),
              const SizedBox(height: 48),
              GoldButton(
                label: 'JOIN NOW',
                onPressed: _register,
                isLoading: auth.isLoading,
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'BY JOINING YOU AGREE TO OUR TERMS',
                  style: AppTextStyles.labelCaps,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialButton({
    required String label,
    required VoidCallback onTap,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      child: Text(label),
    );
  }
}

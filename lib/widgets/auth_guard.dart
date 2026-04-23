import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import '../utils/app_constants.dart';
import '../screens/login_screen.dart';

class AuthGuard {
  /// Ensures the user is authenticated before performing an action.
  /// If logged in, it executes [onAuthenticated].
  /// If guest, it shows an interruptive modal bottom sheet asking to sign in.
  static void requireAuth(BuildContext context, VoidCallback onAuthenticated) {
    final auth = context.read<AuthProvider>();
    
    if (auth.isLoggedIn) {
      onAuthenticated();
    } else {
      _showAuthPrompt(context, onAuthenticated);
    }
  }

  static void _showAuthPrompt(BuildContext context, VoidCallback onSuccessAction) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _AuthPromptModal(onSuccessAction: onSuccessAction),
    );
  }
}

class _AuthPromptModal extends StatefulWidget {
  final VoidCallback onSuccessAction;
  
  const _AuthPromptModal({required this.onSuccessAction});

  @override
  State<_AuthPromptModal> createState() => _AuthPromptModalState();
}

class _AuthPromptModalState extends State<_AuthPromptModal> {
  bool _isLoading = false;

  void _handleGoogleLogin() async {
    setState(() => _isLoading = true);
    final auth = context.read<AuthProvider>();
    final success = await auth.loginWithGoogle();
    
    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        Navigator.pop(context); // Close modal
        widget.onSuccessAction(); // Perform original action
      }
    }
  }

  void _navigateToLogin() {
    Navigator.pop(context); // Close modal
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoginScreen(onLoginSuccess: () {
          Navigator.pop(context); // Return from login screen
          widget.onSuccessAction(); // Perform original action
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.spacingLG),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppConstants.radiusXL),
          topRight: Radius.circular(AppConstants.radiusXL),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            
            const Icon(Icons.lock_outline_rounded, size: 48, color: AppColors.accent),
            const SizedBox(height: 16),
            
            Text(
              'Sign In Required',
              style: AppTextStyles.h2,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            
            Text(
              'You must be signed in to perform this action. Join Mahmooth today for a seamless shopping experience.',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            // Google Button
            _isLoading 
              ? const Center(child: CircularProgressIndicator(color: AppColors.accent))
              : OutlinedButton.icon(
                  onPressed: _handleGoogleLogin,
                  icon: const Icon(Icons.g_mobiledata_rounded, size: 28, color: AppColors.textPrimary),
                  label: Text('Continue with Google', style: AppTextStyles.buttonMedium.copyWith(color: AppColors.textPrimary)),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.radiusMD)),
                  ),
                ),
                
            const SizedBox(height: 16),
            
            // Email Button
            ElevatedButton(
              onPressed: _isLoading ? null : _navigateToLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: AppColors.textDark,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppConstants.radiusMD)),
              ),
              child: Text('Sign In or Register', style: AppTextStyles.buttonMedium.copyWith(color: AppColors.textDark)),
            ),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

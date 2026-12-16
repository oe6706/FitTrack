import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../app_constants.dart';
import '../models/user_model.dart';
import '../providers/user_provider.dart';
import '../utils/validators.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  // Create a new account.
  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final user = UserModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        height: Validators.parseNumber(_heightController.text)!,
        weight: Validators.parseNumber(_weightController.text)!,
      );

      await ref.read(userProvider.notifier).saveUser(user);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('حدث خطأ أثناء التسجيل: $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  // Select an existing account and log in.
  Future<void> _loginSavedUser() async {
    setState(() => _isSaving = true);

    try {
      final users = await ref.read(userProvider.notifier).getSavedUsers();

      if (!mounted) return;

      if (users.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('لا توجد حسابات محفوظة على هذا الجهاز')),
        );
        return;
      }

      final selectedUser = await showDialog<UserModel>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            backgroundColor: cardColor,
            title: const Text(
              'اختار حسابك',
              style: TextStyle(color: Colors.white),
            ),
            content: SizedBox(
              width: double.maxFinite,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];

                  return ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: background,
                      child: Icon(Icons.person, color: orange),
                    ),
                    title: Text(
                      user.name,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      'الوزن: ${user.weight.toStringAsFixed(1)} كجم',
                      style: const TextStyle(color: Colors.white60),
                    ),
                    onTap: () {
                      Navigator.pop(dialogContext, user);
                    },
                  );
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('إلغاء', style: TextStyle(color: orange)),
              ),
            ],
          );
        },
      );

      if (selectedUser == null || !mounted) return;

      final success = await ref
          .read(userProvider.notifier)
          .loginUser(selectedUser.id);

      if (!success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر تسجيل الدخول لهذا الحساب')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ أثناء تسجيل الدخول: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _OnboardingHeader(),

                      const SizedBox(height: 32),

                      _OnboardingField(
                        controller: _nameController,
                        label: 'الاسم',
                        icon: Icons.person_outline,
                        validator: Validators.name,
                        keyboardType: TextInputType.name,
                      ),

                      const SizedBox(height: 16),

                      _OnboardingField(
                        controller: _heightController,
                        label: 'الطول',
                        suffix: 'سم',
                        icon: Icons.height,
                        validator: Validators.height,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 16),

                      _OnboardingField(
                        controller: _weightController,
                        label: 'الوزن',
                        suffix: 'كجم',
                        icon: Icons.monitor_weight_outlined,
                        validator: Validators.weight,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: _submit,
                      ),

                      const SizedBox(height: 28),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: orange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        onPressed: _isSaving ? null : _submit,
                        child: _isSaving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text(
                                'ابدأ رحلتك',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                      ),

                      const SizedBox(height: 18),

                      TextButton.icon(
                        onPressed: _isSaving ? null : _loginSavedUser,
                        icon: const Icon(Icons.login, color: orange),
                        label: const Text(
                          'لدي حساب بالفعل - تسجيل الدخول',
                          style: TextStyle(color: orange),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OnboardingHeader extends StatelessWidget {
  const _OnboardingHeader();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.fitness_center, color: orange, size: 64),
        const SizedBox(height: 16),
        const Text(
          'FitTrack',
          style: TextStyle(
            color: orange,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'ابدأ رحلتك نحو جسم أقوى وحياة صحية',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.7),
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class _OnboardingField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? suffix;
  final IconData icon;
  final String? Function(String?) validator;
  final TextInputType keyboardType;
  final TextInputAction textInputAction;
  final VoidCallback? onSubmitted;

  const _OnboardingField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.validator,
    required this.keyboardType,
    this.suffix,
    this.textInputAction = TextInputAction.next,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onFieldSubmitted: (_) => onSubmitted?.call(),
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        suffixText: suffix,
        prefixIcon: Icon(icon, color: orange),
        labelStyle: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
        suffixStyle: const TextStyle(color: orange),
        filled: true,
        fillColor: cardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: orange, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }
}

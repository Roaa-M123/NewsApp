import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../core/localization/helpers/l10n_extensions.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../../../core/validator/auth.dart';
import '../../controllers/auth_cubit/auth_cubit.dart';
import '../../widgets/auth_widgets/auth_card.dart';
import '../../widgets/auth_widgets/auth_header.dart';
import '../../widgets/auth_widgets/auth_result_listener.dart';
import '../../widgets/auth_widgets/auth_submit_button.dart';
import '../../widgets/auth_widgets/auth_switch_row.dart';
import '../../widgets/auth_widgets/form_field_label.dart';
import '../../widgets/auth_widgets/custom_text_form_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignupPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signup(
        name: _nameController.text,
        email: _emailController.text,
        password: _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AuthResultListener(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AuthHeader(
                  title: l10n.signupTitle,
                  subtitle: l10n.signupSubtitle,
                ),
                AuthCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FormFieldLabel(l10n.labelName),
                      CustomTextFormField(
                        hintText: l10n.hintName,
                        controller: _nameController,
                        validator: (value) =>
                            AuthValidator.validateName(value)?.message(l10n),
                      ),
                      FormFieldLabel(l10n.labelEmail),
                      CustomTextFormField(
                        hintText: l10n.hintEmail,
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) =>
                            AuthValidator.validateEmail(value)?.message(l10n),
                      ),
                      FormFieldLabel(l10n.labelPassword),
                      CustomTextFormField(
                        hintText: l10n.hintPassword,
                        controller: _passwordController,
                        isPassword: true,
                        obscureText: _obscurePassword,
                        validator: (value) =>
                            AuthValidator.validatePassword(value)?.message(l10n),
                        onTogglePassword: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      FormFieldLabel(l10n.labelConfirmPassword),
                      CustomTextFormField(
                        hintText: l10n.hintConfirmPassword,
                        controller: _confirmPasswordController,
                        isPassword: true,
                        obscureText: _obscureConfirmPassword,
                        textInputAction: TextInputAction.done,
                        validator: (value) => AuthValidator.validateConfirmPassword(
                          value,
                          _passwordController.text,
                        )?.message(l10n),
                        onTogglePassword: () => setState(
                              () => _obscureConfirmPassword =
                          !_obscureConfirmPassword,
                        ),
                      ),
                      const SizedBox(height: 24),
                      AuthSubmitButton(
                        label: l10n.signUp,
                        onPressed: _onSignupPressed,
                      ),
                      const SizedBox(height: 8),
                      AuthSwitchRow(
                        question: l10n.haveAccount,
                        actionLabel: l10n.logIn,
                        onPressed: () => context.go(ScreensName.loginScreen),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

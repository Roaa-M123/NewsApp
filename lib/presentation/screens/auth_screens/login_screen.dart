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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _rememberMe = false;

  @override
  void initState() {
    super.initState();
    final rememberedEmail = context.read<AuthCubit>().rememberedEmail;
    if (rememberedEmail != null) {
      _emailController.text = rememberedEmail;
      _rememberMe = true;
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().login(
        email: _emailController.text,
        password: _passwordController.text,
        rememberMe: _rememberMe,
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
                  title: l10n.loginTitle,
                  subtitle: l10n.loginSubtitle,
                ),
                AuthCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        textInputAction: TextInputAction.done,
                        validator: (value) =>
                            AuthValidator.validatePassword(value)?.message(l10n),
                        onTogglePassword: () => setState(
                              () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: Text(l10n.rememberMe),
                        value: _rememberMe,
                        onChanged: (value) =>
                            setState(() => _rememberMe = value ?? false),
                      ),
                      const SizedBox(height: 16),
                      AuthSubmitButton(
                        label: l10n.logIn,
                        onPressed: _onLoginPressed,
                      ),
                      const SizedBox(height: 8),
                      AuthSwitchRow(
                        question: l10n.noAccount,
                        actionLabel: l10n.signUp,
                        onPressed: () => context.go(ScreensName.signupScreen),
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

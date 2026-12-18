import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/app_router/screens_name.dart';
import '../../../domain/entity/auth_entity/auth_failure_type.dart';
import '../../../domain/base_repository/auth_base_repository/auth_base_repository.dart';
import '../../../domain/base_repository/settings_base_repository/settings_base_repository.dart';
part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repository, this._settings) : super(AuthInitial());

  final AuthBaseRepository _repository;
  final SettingsBaseRepository _settings;

  String? get rememberedEmail => _settings.rememberedEmail;

  void resolveStartRoute() {
    if (!_settings.hasSeenOnBoarding) {
      emit(AuthRouteResolved(ScreensName.onBoardingScreen));
    } else if (_repository.isLoggedIn) {
      emit(AuthRouteResolved(ScreensName.appLayout));
    } else {
      emit(AuthRouteResolved(ScreensName.loginScreen));
    }
  }

  Future<void> finishOnBoarding() async {
    await _settings.setOnBoardingSeen();
    emit(OnBoardingFinished());
  }

  Future<void> login({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    emit(AuthLoading());
    final cleanEmail = email.trim();
    final result = await _repository.signIn(
      email: cleanEmail,
      password: password,
    );
    if (isClosed) return;

    await result.fold((type) async => emit(AuthFailure(type)), (_) async {
      await _settings.setRememberedEmail(rememberMe ? cleanEmail : null);
      emit(AuthSuccess());
    });
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    final result = await _repository.signUp(
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
    if (isClosed) return;

    result.fold((type) => emit(AuthFailure(type)), (_) => emit(AuthSuccess()));
  }

  Future<void> logout() async {
    await _repository.signOut();
    emit(AuthInitial());
  }
}

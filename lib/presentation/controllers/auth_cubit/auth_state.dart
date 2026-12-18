part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthRouteResolved extends AuthState {
  final String route;
  AuthRouteResolved(this.route);
}


final class OnBoardingFinished extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthSuccess extends AuthState {}

final class AuthFailure extends AuthState {
  final AuthFailureType type;
  AuthFailure(this.type);
}

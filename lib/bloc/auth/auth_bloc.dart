import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pradhul_test/bloc/auth/auth_event.dart';
import 'package:pradhul_test/bloc/auth/auth_state.dart';
import 'package:pradhul_test/service/google_auth_service.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(this._service) : super(const AuthState()) {
    on<GoogleSignInEvent>(_onGoogleSignIn);
    on<SignOutEvent>(_onSignOut);
  }

  final GoogleAuthService _service;

  Future<void> _onGoogleSignIn(
    GoogleSignInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      final user = await _service.signInWithGoogle();
      if (user != null) {
        emit(state.copyWith(status: AuthStatus.authenticated, user: user));
      } else {
        emit(state.copyWith(status: AuthStatus.unauthenticated));
      }
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onSignOut(
    SignOutEvent event,
    Emitter<AuthState> emit,
  ) async {
    await _service.signOut();
    emit(state.copyWith(status: AuthStatus.unauthenticated, clearUser: true));
  }
}

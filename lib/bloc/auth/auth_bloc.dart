import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repository/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(AuthLoading());

      try {
        final response = await authRepository.login(
          event.username,
          event.password,
        );

        if (response['status'] == true) {
          emit(AuthSuccess(response['token']));
        } else {
          emit(AuthFailure(response['message']));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}
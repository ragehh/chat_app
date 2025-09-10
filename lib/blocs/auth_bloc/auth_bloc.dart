import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_states.dart';

class AuthBloc extends Bloc<AuthEvent, AuthStates> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthEvent>((event, emit) async {
      if (event is LoginEvent) {
        emit(LoginLoading());
        try {
          UserCredential user = await FirebaseAuth.instance
              .signInWithEmailAndPassword(
                  email: event.email, password: event.password);
          emit(LoginSuccess());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'invalid-email') {
            emit(LoginFailure(errorMessage: 'Invalid Email'));
          } else if (e.code == 'invalid-credential') {
            emit(LoginFailure(errorMessage: 'Incorrect email or password.'));
          }
        } on Exception catch (e) {
          emit(LoginFailure(errorMessage: 'Something went wrong, try again.'));
        }
      } else if (event is RegisterEvent) {
        emit(RegisterLoading());
        try {
          UserCredential user = await FirebaseAuth.instance
              .createUserWithEmailAndPassword(
                  email: event.email, password: event.password);
          emit(RegisterSuccess());
        } on FirebaseAuthException catch (e) {
          if (e.code == 'weak-password') {
            emit(RegisterFailure(
                errorMessage: 'The password provided is too weak.'));
          } else if (e.code == 'email-already-in-use') {
            emit(RegisterFailure(
                errorMessage: 'The account already exists for that email.'));
          }
        } on Exception catch (e) {
          emit(RegisterFailure(
              errorMessage: 'Something went wrong, try again.'));
        }
      }
    });
  }
}

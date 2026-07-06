import 'package:supabase_flutter/supabase_flutter.dart';

class LoginService {
  SupabaseClient supabaseClient;
  LoginService(this.supabaseClient);

  Future<AuthResponse> loginService(String email, String password) async {
    final AuthResponse response = await supabaseClient.auth.signInWithPassword(
      password: password,
      email: email,
    );
    return response;
  }
}

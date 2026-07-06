import 'package:supabase_flutter/supabase_flutter.dart';

class SingInService {
  final SupabaseClient supabaseClient;
  SingInService(this.supabaseClient);

  Future<AuthResponse> singInService(
    String password,
    String email,
    String fastName,
    String lastName,
    String image,
  ) async {
    final responce = await supabaseClient.auth.signUp(
      password: password,
      email: email,
      data: {"firstName": fastName, "lastName": lastName, "image": image},
    );
    return responce;
  }

  Future<void> singOut() async {
    await supabaseClient.auth.signOut();
  }
}

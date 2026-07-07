import 'package:supabase_flutter/supabase_flutter.dart';

class AdminAddProductService {
  final SupabaseClient supabaseClient;
  AdminAddProductService(this.supabaseClient);

  Future<void> productService(Map<String, dynamic> body) async {
    await supabaseClient.from("allProduct").insert(body).select();
  }
}

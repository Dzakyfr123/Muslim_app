import '../../core/api_service.dart';
import '../models/doa_model.dart';

class DoaRepository {
  final ApiService apiService = ApiService();

  Future<List<Doa>> getDoa() async {
    final response = await apiService.get(
      'https://doa-doa-api-ahmadramadhan.fly.dev/api',
    );

    // ⬇️ response SUDAH LIST
    final List<dynamic> list = response as List<dynamic>;

    return list.map((e) => Doa.fromJson(e)).toList();
  }
}

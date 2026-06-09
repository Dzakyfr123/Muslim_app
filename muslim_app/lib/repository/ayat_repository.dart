import '../../core/api_service.dart';
import '../models/ayat_model.dart';

class AyatRepository {
  final ApiService apiService = ApiService();

  Future<List<Ayat>> getAyat(int nomor) async {
    final response =
        await apiService.get('https://equran.id/api/v2/surat/$nomor');

    final List data = response['data']['ayat'];

    return data.map((e) => Ayat.fromJson(e)).toList();
  }
}

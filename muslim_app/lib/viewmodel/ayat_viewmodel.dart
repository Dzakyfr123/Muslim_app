import 'package:flutter/material.dart';
import '../models/ayat_model.dart';
import '../repository/ayat_repository.dart';

class AyatViewModel extends ChangeNotifier {
  final AyatRepository repository = AyatRepository();

  List<Ayat> ayatList = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchAyat(int nomor) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      ayatList = await repository.getAyat(nomor);
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
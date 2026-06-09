import 'package:flutter/material.dart';
import '../models/surat_model.dart';
import '../repository/quran_repository.dart';

class QuranViewModel extends ChangeNotifier {
  final QuranRepository repository = QuranRepository();

  List<Surat> suratList = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchSurat() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      suratList = await repository.getSurat();
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
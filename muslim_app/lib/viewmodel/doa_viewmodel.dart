import 'package:flutter/material.dart';
import '../models/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final DoaRepository repository = DoaRepository();

  List<Doa> doaList = [];
  bool isLoading = false;
  String? error;

  Future<void> fetchDoa() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      doaList = await repository.getDoa();
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
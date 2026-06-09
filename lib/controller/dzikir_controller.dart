import 'package:get/get.dart';

class DzikirModel {
  final String arabic;
  final String latin;
  final String arti;
  final int target;

  DzikirModel({
    required this.arabic,
    required this.latin,
    required this.arti,
    this.target = 33,
  });
}

class DzikirController extends GetxController {
  final count = 0.obs;
  final selectedIndex = 0.obs;
  final totalCount = 0.obs;

  final dzikirList = [
    DzikirModel(
      arabic: 'سُبْحَانَ ٱللَّهِ',
      latin: 'Subhanallah',
      arti: 'Maha Suci Allah',
      target: 33,
    ),
    DzikirModel(
      arabic: 'ٱلْحَمْدُ لِلَّهِ',
      latin: 'Alhamdulillah',
      arti: 'Segala Puji bagi Allah',
      target: 33,
    ),
    DzikirModel(
      arabic: 'ٱللَّهُ أَكْبَرُ',
      latin: 'Allahu Akbar',
      arti: 'Allah Maha Besar',
      target: 33,
    ),
    DzikirModel(
      arabic: 'لَا إِلَٰهَ إِلَّا ٱللَّهُ',
      latin: 'Laa Ilaaha Illallah',
      arti: 'Tiada Tuhan selain Allah',
      target: 100,
    ),
    DzikirModel(
      arabic: 'أَسْتَغْفِرُ ٱللَّهَ',
      latin: 'Astaghfirullah',
      arti: 'Aku memohon ampun kepada Allah',
      target: 100,
    ),
    DzikirModel(
      arabic: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِٱللَّهِ',
      latin: 'La Hawla Wala Quwwata Illa Billah',
      arti: 'Tiada daya dan kekuatan kecuali dengan Allah',
      target: 33,
    ),
    DzikirModel(
      arabic: 'سُبْحَانَ ٱللَّهِ وَبِحَمْدِهِ',
      latin: 'Subhanallahi Wabihamdihi',
      arti: 'Maha Suci Allah dan segala puji bagi-Nya',
      target: 100,
    ),
    DzikirModel(
      arabic: 'صَلَّى ٱللَّهُ عَلَيْهِ وَسَلَّمَ',
      latin: 'Shallallahu Alaihi Wasallam',
      arti: 'Shalawat Nabi',
      target: 100,
    ),
  ];

  DzikirModel get currentDzikir => dzikirList[selectedIndex.value];

  void increment() {
    count.value++;
    totalCount.value++;
  }

  void reset() {
    count.value = 0;
  }

  void selectDzikir(int index) {
    selectedIndex.value = index;
    count.value = 0;
  }

  double get progress {
    if (currentDzikir.target == 0) return 0;
    return (count.value / currentDzikir.target).clamp(0.0, 1.0);
  }

  bool get isTargetReached => count.value >= currentDzikir.target;
}

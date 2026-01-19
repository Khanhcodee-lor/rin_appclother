import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class BannerController extends StateNotifier<int> {
  BannerController() : super(0);

  Timer? _timer;
  int _totalItems = 0;

  // begin
  void init(int totalItems) {
    _totalItems = totalItems;
    state = 0;
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_totalItems > 0) {
        state = (state + 1) % _totalItems;
      }
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  void updateIndex(int newIndex) {
    state = newIndex;
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final bannerProvider = StateNotifierProvider.autoDispose<BannerController, int>(
  (ref) {
    return BannerController();
  },
);

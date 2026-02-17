import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constansts/image_manager.dart';
import '../model/onboard_model.dart';

final onboadingProvider = NotifierProvider<OnboadRiverpod, OnboadModel>(
  OnboadRiverpod.new,
);

class OnboadRiverpod extends Notifier<OnboadModel> {
  @override
  OnboadModel build() {
    return OnboadModel();
  }

  List<OnboadContentModel> onboadDataList = [
    OnboadContentModel(
      img: ImageManager.onBoarding1,
      subTitle:
          "Beauty, creativity, and event services brought together to make planning effortless.",
      title: 'Everything You Need, In One Place',
    ),
    OnboadContentModel(
      img: ImageManager.onBoarding2,
      subTitle:
          'Find trusted professionals, explore real work, and book with confidence.',
      title: 'Discover. Book. Create.',
    ),
    OnboadContentModel(
      img: ImageManager.onBoarding3,
      subTitle:
          "Clear pricing, secure deposits, and simple communication — so everyone’s time is respected.",
      title: 'Built on Trust and Ease',
    ),
    OnboadContentModel(
      img: ImageManager.onBoarding4,
      subTitle:
          "From everyday services to unforgettable events — everything you need to make it happen.",
      title: 'Bring Your Vision to Life',
    ),
  ];

  void indexChange(int value) {
    state = state.copyWith(index: value); //  update state
  }
}

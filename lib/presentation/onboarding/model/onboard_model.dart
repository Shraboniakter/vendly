class OnboadModel {
  int ?index;
  OnboadContentModel? onboardContent;
  OnboadModel({this.index=0,this.onboardContent});
  OnboadModel copyWith({int? index,OnboadContentModel? onboardContent}) {
    return OnboadModel(
      index: index ?? this.index,
      onboardContent: onboardContent??this.onboardContent
    );
  }
}

class OnboadContentModel {
  String title;
  String subTitle;
  String img;
  OnboadContentModel({
    required this.title,
    required this.subTitle,
    required this.img,
  });
}
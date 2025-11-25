class CoverModel {
  final String image;
  final String text;

  CoverModel({required this.image,required this.text});

  static List<CoverModel>covers=[
    CoverModel(
      image: "assets/cover/Rectangle 440.png", 
      text: "Black collection"
    ),
    CoverModel(
      image: "assets/cover/image 20.png", 
      text: "HAE BY HAEKIM"
    ),
    CoverModel(
      image: "assets/cover/Rectangle 441.png", 
      text: "HAE BY HAEKIM"
    ),
  ];
}

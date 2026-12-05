class FavouriteModel {
  String image;
  String title;
  String subTitle;
  String price;
  FavouriteModel({
    required this.image,
    required this.price,
    required this.subTitle,
    required this.title,
  });
}

List<FavouriteModel> allFavourites = [

FavouriteModel(image: "assets/Sprite can.png", price: "\$1.50", subTitle: "325ml, Price", title: "Sprite Can"),
FavouriteModel(image: "assets/Diet Coke.png", price: "\$1.99", subTitle: "355ml, Price", title: "Diet Coke"),
FavouriteModel(image: "assets/apple juice.png", price:"\$15.5", subTitle:"2L,Price", title: "Apple Grape Juice"
),
FavouriteModel(image: "assets/coca cola.png", price: "\$4.99", subTitle: "325ml, Price", title: "Coca Cola Can"),
FavouriteModel(image: "assets/pepsi.png", price: "\$4.99", subTitle: "330ml, Price", title: "Pepsi Can ")

];
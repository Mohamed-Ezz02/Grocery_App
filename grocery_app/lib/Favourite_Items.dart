class FavouriteItems {
  String image;
  String title;
  String subTitle;
  String price;
  FavouriteItems({
    required this.image,
    required this.price,
    required this.subTitle,
    required this.title,
  });
}

List<FavouriteItems> allFavourites = [

FavouriteItems(image: "assets/Sprite can.png", price: "\$1.50", subTitle: "325ml, Price", title: "Sprite Can"),
FavouriteItems(image: "assets/Diet Coke.png", price: "\$1.99", subTitle: "355ml, Price", title: "Diet Coke"),
FavouriteItems(image: "assets/apple juice.png", price:"\$15.5", subTitle:"2L,Price", title: "Apple Grape Juice"
),
FavouriteItems(image: "assets/coca cola.png", price: "\$4.99", subTitle: "325ml, Price", title: "Coca Cola Can"),
FavouriteItems(image: "assets/pepsi.png", price: "\$4.99", subTitle: "330ml, Price", title: "Pepsi Can ")

];
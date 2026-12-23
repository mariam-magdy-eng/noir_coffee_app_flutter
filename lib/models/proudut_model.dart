class ProudctModel {
  String image;
  String titel;
  String subtitel;
  int? count;
  double price;
   double? rating;

  ProudctModel({
    required this.image,
    required this.price,
    required this.titel,
    required this.subtitel,
    required this.count,
    this.rating,

  });
}

List<ProudctModel> favproudct = [
  ProudctModel(
    image: "assets/images/products/Velvet Caramel Macchiato.png",
    price: 6.50,
    titel: "Velvet Caramel",
    subtitel: "Medium • Oat Milk",
    count: 1,
    rating: 4.9,
  ),

  ProudctModel(
    image: "assets/images/products/Noir Espresso.png",
    price: 4.75,
    titel: "Noir Espresso",
    subtitel: "Double Ristretto",
    count: 1,
    rating: 4.8,
  ),

  ProudctModel(
    image: "assets/images/products/Oat Cortado.png",
    price: 5.50,
    titel: "Oat Cortado",
    subtitel: "Small • Barista Oat",
    count: 1,
    rating: 4.9,
  ),
ProudctModel(
    image: "assets/images/products/Noir Mocha.png",
    price: 6.25,
    titel: "Noir Mocha",
    subtitel: "72% Dark Cacao",
    count: 1,
    rating: 4.7,
  ),
  

 
];
import 'package:flutter/material.dart';
import 'package:fruit_salad_app/data_model.dart';



class ProductProvider extends ChangeNotifier {

   List <AllProduct> favlist= [];
   List <AllProduct> basketList = [];


  List <AllProduct> products= [
    
  AllProduct( name: "Honey lime combo", image: "assets/images/Honey_Lime.png", price: 800, isRecomended: true),
  AllProduct( name: "Berry mango combo", image: "assets/images/Glowing_Berry.png", price: 800, isRecomended: true),
  AllProduct(  name: "Quinoa fruit salad", image: "assets/images/breakfast_quinoa.png", price: 800),
  AllProduct( name: "Tropical fruit salad", image: "assets/images/Best_Ever.png", price: 800),
  AllProduct( name: "Melon fruit salad", image: "assets/images/BerryWorld.png", price: 800 ),
];

  List<AllProduct> get recommendedProducts =>
    products.where((item) => item.isRecomended).toList();


  void toggleFavorite (AllProduct products){

    if (favlist.contains(products)){
      favlist.remove(products);
    } else {
      favlist.add(products);
    }
       notifyListeners();
  }

  bool isFavorite (AllProduct product){
      return favlist.contains(product);
  }

  // void addToCart (AllProduct products , int quantity){
  //   final isAvailableIndex = basketList.indexWhere(
  //     (iteam) => iteam.name == products.name 
  //     );

  //   if (isAvailableIndex >= 0){
  //     basketList[isAvailableIndex].quantity += quantity ;
  //   }

  // }

  void addToCart (AllProduct products){
    basketList.add(products);
    notifyListeners();
  }

  void removeFromCart (AllProduct products){
    basketList.remove(products);
    notifyListeners();
  }

  int get totalAmount{
      int total = 0;

      for (var product in basketList){
        total += product.price ;
      }

      return total;
  }




  }
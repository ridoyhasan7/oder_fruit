// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/favoriteButton.dart';


 List <AllProduct> basketList = [];

  List <AllProduct> favlist= [];

class AllProduct {
  final String name ;
  final String image;
  final String price ;
  bool isFavorite;

  AllProduct({required this.name, required this.image, required this.price, this.isFavorite = false});

}

List <AllProduct> allProducts = [
  AllProduct(name: "Honey lime combo", image: "assets/images/Honey_Lime.png", price: "800 TK"),
  AllProduct(name: "Berry mango combo", image: "assets/images/Glowing_Berry.png", price: "800 TK"),
  AllProduct(name: "Quinoa fruit salad", image: "assets/images/breakfast_quinoa.png", price: "800 TK"),
  AllProduct(name: "Tropical fruit salad", image: "assets/images/Best_Ever.png", price: "800 TK"),
  AllProduct(name: "Melon fruit salad", image: "assets/images/BerryWorld.png", price: "800 TK"),
];



class Alliteams extends StatelessWidget {

   int index;
  final String name;
  final String image;
  final String price;

   Alliteams({
    super.key,
    required this.name,
    required this.image,
    required this.price,
    required this.index,
  });

   List <Color> colors =[Color(0xffFFFAEB), Color(0xffFEF0F0),Color(0xffF1EFF6)];

  @override
  Widget build(BuildContext context) {

    return Stack(children: [
       Card(
          child: Container(
           width: 150,
          padding: EdgeInsets.only(top: 15,left: 10,right: 10,bottom: 5),

          color: colors[index % colors.length],  //All Iteam Product COlor
          child: Column(
           children: [
             Image.asset(image),
             Spacer(),
             Text(
               name,                 //All Iteam Product Name
             style: TextStyle(
               fontWeight: FontWeight.bold
             ),),
             Spacer(),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Text(
                   price,              //All Iteam Product Price
                 style: TextStyle(
                   fontWeight: FontWeight.bold
                   ),),
                 IconButton(
                  
                  onPressed: (){
                        basketList.add(allProducts[index]);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${allProducts[index].name} Added in Basket '))
                        );
                       },
                   icon: Icon(Icons.add),
                       color: Color(0xffF08626),
                     iconSize: 25,style: ButtonStyle(
                       backgroundColor: WidgetStatePropertyAll(Color(0xffFFF2E7)))
                       )
               ],
             )
           ],
                     ),
                   ),
        ),
        Positioned(
          right: 5,
          child:Favoritebutton(onPressed: (){
            Favoritebutton.
          },)
        )
    ]);
  }
}





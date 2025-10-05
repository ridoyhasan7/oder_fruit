import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';

class TabBarIteam extends StatelessWidget {

  AllProduct products ;

   TabBarIteam({
    super.key,
    required this.products
  });

  @override
  Widget build(BuildContext context) {

final size = MediaQuery.of(context).size;

    return SizedBox(
     height: size.height * 0.18,
      child: ListView.builder(
       scrollDirection: Axis.horizontal,
       itemCount: allProducts.length,
       itemBuilder:(context, index) {
       final product = products[index] ;
        return Alliteams(
         name: allProducts[index].name,
         image: allProducts[index].image,
         price:allProducts[index].price ,
         index: index,);
      },),
    );
  }
}
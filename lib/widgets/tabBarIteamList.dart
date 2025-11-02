import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';
import 'package:provider/provider.dart';

class TabBarIteam extends StatelessWidget {

  // AllProduct products ;

   const TabBarIteam({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

final size = MediaQuery.of(context).size;

    return Consumer<ProductProvider>(
      builder: (context, productprovider, child) {
        
      return SizedBox(
       height: size.height * 0.18,
        child: ListView.builder(
         scrollDirection: Axis.horizontal,
         itemCount: productprovider.products.length,
         itemBuilder:(context, index) {
          final product = productprovider.products[index];
          return Alliteams(product: product,);
        },),
      );
      },
    );
  }
}
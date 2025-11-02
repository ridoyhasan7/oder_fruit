import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/data_model.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';
import 'package:provider/provider.dart';


class IteamWidgetCard extends StatelessWidget {

  final AllProduct products;

   const IteamWidgetCard({
    super.key, required this.products

  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, productprovider, child) {
      return Stack(
        children: [
         Card(
          child: Container(
              //padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              width: 160,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 Image.asset(products.image),
                 Spacer(),
                 Text(
                  products.name,
                  style: TextStyle(
                     fontWeight: FontWeight.bold 
                     )
                     ),
      
                     Spacer(),
                     
                     Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                       children: [
                         Text(
                          products.price.toString(),
                          style: TextStyle(
                            color: Color(0xffFFA451),
                            fontSize: 18
                            ),),
      
                         IconButton(onPressed: (){
                          productprovider.addToCart(products);
                         }, icon: Icon(Icons.add),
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
              top: 2,
              right: 2,
              child:IconButton(onPressed: (){
                  productprovider.toggleFavorite(products);
                },
                 icon: Icon(
                  productprovider.isFavorite(products)
                  ? Icons.favorite
                  : Icons.favorite_border,
                  color: Color(0xffFFA451),
                 )
                
                )
              ),
              
            ]);
  });
  }
}
// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/data_model.dart';
import 'package:fruit_salad_app/detailsPage.dart';
import 'package:provider/provider.dart';

class Alliteams extends StatelessWidget {

  final AllProduct product ;


   Alliteams({super.key, required this.product,});

   List <Color> colors =[Color(0xffFFFAEB), Color(0xffFEF0F0),Color(0xffF1EFF6)];

  @override
  Widget build(BuildContext context) {

    return Consumer<ProductProvider>(
      builder: (context, productprovider, child) {
        
      return InkWell(
      
        onTap: () => Navigator.push(
          context,
           MaterialPageRoute(
            builder: (context)=> DetailsPage(product: product,))),
      
      
        child: Stack(children: [
           Card(
              child: Container(

               width: 150,
              padding: EdgeInsets.only(top: 15,left: 10,right: 10,bottom: 5),
        
             // color: colors[index % colors.length],  //All Iteam Product COlor
              child: Column(
               children: [
                 Image.asset(product.image),
                 Spacer(),
                 Text(
                   product.name,                 //All Iteam Product Name
                 style: TextStyle(
                   fontWeight: FontWeight.bold
                 ),),
                 Spacer(),
                 Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Text(
                       product.price.toString(),              //All Iteam Product Price
                     style: TextStyle(
                       fontWeight: FontWeight.bold
                       ),),
                     IconButton(
                      
                      onPressed: (){
                            productprovider.addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} Added in Basket '))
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
              child:IconButton(onPressed: (){
                productprovider.toggleFavorite(product);
              },
               icon: Icon(
                productprovider.isFavorite(product)
                ? Icons.favorite
                : Icons.favorite_border,
                color: Color(0xffFFA451),
               )
              
              )
              ),
        ]),
      );
      },
    );
  }
}





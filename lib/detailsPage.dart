import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/data_model.dart';
import 'package:fruit_salad_app/widgets/backButton.dart';
import 'package:provider/provider.dart';

class DetailsPage extends StatelessWidget {

  final AllProduct product;

   const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final iteamProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: Color(0xffFFA451),

      body: Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60,),
      
            BackButtonWidget(),
      
      
        
            Expanded(
              flex: 1,
              child: SizedBox(
                height: size.height * 0.2,
                width: double.infinity,
                child: Center(
                  child: SizedBox(
                    height: 150,
                    width: 150,
                    child: Image.asset(
                      fit: BoxFit.fill,
                      product.image,),
                  ),
                ),
      
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     Text(
                      product.name ,
                     style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 32,
                     ),),
      
                     Row(
                      children: [
                        IconButton(onPressed: (){}, icon: Icon(Icons.remove_circle_outline),iconSize: 32,),
                        SizedBox(width:10,),
                        Text("1",style: TextStyle(
                          fontSize: 22
                        ),),
                        SizedBox(width: 10),
                        IconButton(onPressed: (){}, icon: Icon(Icons.add_circle_outline),color: Color(0xffFFA451),iconSize: 32,),
                        Spacer(),
                        Text(
                          product.price.toString(),
                          style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold
                        ),)
                      ],
                     ),
      
                     Divider(),


                     SizedBox(height: 24,),
      
                     IntrinsicWidth(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'One Pack Contains:',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Container(
                                    height: 2,
                                    color: Color(0xffFFA451),
                                  ),],)),

                                  Spacer(),

                    Text("Red Quinoa, Lime, Honey, Blueberries, Strawberries, Mango, Fresh mint."),

                    Divider(),
                    Spacer(),
                  

                    Text("If you are looking for a new fruit salad to eat today, ${product.name} is the perfect brunch for you. make"),

                    Spacer(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        
                        IconButton(onPressed: (){
                          iteamProvider.toggleFavorite(product);},

                        icon: Icon(
                                iteamProvider.isFavorite(product)
                                ? Icons.favorite
                                : Icons.favorite_border,
                                color: Color(0xffFFA451),
                              ),
              
              ),

                        SizedBox(
                          height: 50,
                          width: 220,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffFFA451),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)
                              )
                            ),
                            onPressed: (){
                          iteamProvider.addToCart(product);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${product.name} Added in Basket ')));
                         },
                          
                           child: Text("Add to Basket",style: TextStyle(
                            color: Colors.white
                           ),)),
                        )
                      ],
                    )
      
      
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),

    );
  }
}


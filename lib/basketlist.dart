import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/widgets/backButton.dart';
import 'package:fruit_salad_app/widgets/checkout.dart';
import 'package:provider/provider.dart';

class MyBasketPage extends StatefulWidget {
   const MyBasketPage({
    super.key,
  });

  @override
  State<MyBasketPage> createState() => _MyBasketPageState();
}

class _MyBasketPageState extends State<MyBasketPage> {
  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<ProductProvider>(context);
    return Scaffold(

       appBar: AppBar(
        backgroundColor: Color(0xffFFA451),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BackButtonWidget(),
            SizedBox(width: 50,),
            Text("My Basket",style: TextStyle(color: Colors.white))
          ],
        ),
        automaticallyImplyLeading: false,
        toolbarHeight: 100,
        ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
             
            Expanded(
              child: cartProvider.basketList.isEmpty
              ? Center(
                child: Text('Your Basket is Empty \n Please Add somthing 🙂'))
              : ListView.builder(
              itemCount: cartProvider.basketList.length,
              itemBuilder: (context , index){
               final product = cartProvider.basketList[index];
                return ListTile(
                  leading: Image.asset(product.image,height: 40,width: 40,),
                  title: Text(product.name),
                  subtitle: Text("2 packs"),
                  trailing: IconButton(onPressed: (){
                    cartProvider.removeFromCart(product);
                  }, icon: Icon(
                    Icons.delete
                  )),
                );
                
              }),
            ),
        
            Spacer(),
        
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total"),
                          Text(
                            "${cartProvider.totalAmount} Tk",
                          style: TextStyle(
                            fontSize: 24
                          ),)
                        ],
                      ),
                      
                      SizedBox(
                    height: 50,
                    width: 200,
                    child: ElevatedButton(
                       style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xffFFA451),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)
                              )
                            ),
                      onPressed: (){
                        showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const CheckoutPage(),
                      );
                      },
                     child: Text("Checkout")),
                  )
                    ],
                  ),
            ),
        
        
        
          ],
        ),
      )
       );
  }
}
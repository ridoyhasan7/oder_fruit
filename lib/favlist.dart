import 'package:flutter/material.dart';
import 'package:fruit_salad_app/Providers/allProduct_provider.dart';
import 'package:fruit_salad_app/widgets/backButton.dart';
import 'package:provider/provider.dart';

class FavListPage extends StatefulWidget {
  const FavListPage({super.key});


  @override
  State<FavListPage> createState() => _FavListPageState();
}

class _FavListPageState extends State<FavListPage> {
  @override
  Widget build(BuildContext context) {

    final iteamProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
     appBar: AppBar(
        backgroundColor: Color(0xffFFA451),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BackButtonWidget(),
            SizedBox(width: 50,),
            Text("My Favorite",style: TextStyle(color: Colors.white))
          ],
        ),
        automaticallyImplyLeading: false,
        toolbarHeight: 100,
        ),
      
      body: iteamProvider.favlist.isEmpty 
            ? Center(child: Text('Your Favorite List is Empty \n Please Love somthing 🙂'),)
            : ListView.builder(
              itemCount: iteamProvider.favlist.length,
              itemBuilder: (context , index){
                final product = iteamProvider.products[index];
                return ListTile(
                  leading: Image.asset(product.image,height: 40,width: 40,),
                  title: Text(product.name),
                  subtitle: Text("2 packs"),
                  trailing: IconButton(onPressed: (){
                iteamProvider.toggleFavorite(product);
              },
               icon: Icon(
                iteamProvider.isFavorite(product)
                ? Icons.favorite
                : Icons.favorite_border,
                color: Color(0xffFFA451),
               )
              
              )
                );

              })
    );
  }
}
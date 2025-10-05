import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/alliteamsCard.dart';

class Favoritebutton extends StatefulWidget {
   Favoritebutton({
    super.key,
    required onPressed 
    });

  @override
  State<Favoritebutton> createState() => _FavoritebuttonState();
}

class _FavoritebuttonState extends State<Favoritebutton> {

   List <AllProduct> favlist = [];

   bool isFavorite = false;

  @override
  Widget build(BuildContext context) {

    void toggleFavorite(AllProduct product) {
      
    setState(() {
      product.isFavorite = !product.isFavorite;
      if (product.isFavorite) {
        favlist.add(product);
      } else {
        favlist.remove(product);
      }
    });
  }
    return IconButton(onPressed: (){
      setState(() {  
        toggleFavorite()   
      });
    }, icon: Icon(
      color: Color(0xffFFA451),
     isFavorite?Icons.favorite : Icons.favorite_border,
      )
      );
  }}

class AllProduct {

  final String name;
  final String image;
  final int price;
  final bool isRecomended;

   AllProduct({

    required this.name,
    required this.image,
    required this.price,
    this.isRecomended= false 

  });
}


class RecomendedProduct {
  final String name ;
  final String image;
  final String price ;

  RecomendedProduct({required this.name, required this.image, required this.price});

}
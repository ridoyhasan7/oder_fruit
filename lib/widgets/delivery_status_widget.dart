import 'package:flutter/material.dart';

class DeliveryStatusWidget extends StatelessWidget {

  final String title;
  final String image ;
  final String? subtitle ;
  final IconData ;


  const DeliveryStatusWidget({
    super.key, required this.title, required this.image, this.subtitle, this.IconData,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title,
      style: TextStyle(fontWeight: FontWeight.bold),),
     // subtitle: Text("SubTitle will be here"),
     trailing: Icon(Icons.done,color: Colors.green,),
     titleAlignment: ListTileTitleAlignment.center,
      leading: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: Color(0xffFFFAEB),
          borderRadius: BorderRadius.circular(12)
        ),
        child: Image.asset(image),
      ),
    );
  }
}
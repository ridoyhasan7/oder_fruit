


import 'package:flutter/material.dart';

class BackButtonWidget extends StatelessWidget {
  const BackButtonWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        height: 30,
        padding: const EdgeInsets.only(right: 20),
        margin: EdgeInsets.only(left: 10),
        decoration: BoxDecoration(
          color: Colors.white, // 🔵 background color
          borderRadius: BorderRadius.circular(16), // 🔸 corner round
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.arrow_back_ios_new,),
            SizedBox(width: 6),
            Text(
              'Back',
              style: TextStyle( fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
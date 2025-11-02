import 'package:flutter/material.dart';
import 'package:fruit_salad_app/widgets/backButton.dart';
import 'package:fruit_salad_app/widgets/delivery_status_widget.dart';

class TrackOrderPage extends StatelessWidget {
  const TrackOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffFFA451),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BackButtonWidget(),
            SizedBox(width: 50,),
            Text("Delivery Status ",style: TextStyle(color: Colors.white))
          ],
        ),
        automaticallyImplyLeading: false,
        toolbarHeight: 100,
        ),

        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            children: [
              DeliveryStatusWidget(
                title: 'Order Taken',
                image: "assets/images/order_delivered.png",
                IconData: Icons.done,
              ),

              DeliveryStatusWidget(
                title: 'Order Prepared',
                image: "assets/images/order_prepared.png",
                IconData: Icons.done,
              ),

              DeliveryStatusWidget(
                title: 'Order Is Being Delivered',
                subtitle: "Your delivery agent is coming",
                image: "assets/images/order_taken.png",
                IconData: Icons.phone_in_talk_rounded,
              ),

            ],
          ),
        ),

    );
  }
}


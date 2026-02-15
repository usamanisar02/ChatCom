import 'package:flutter/material.dart';



class Listt extends StatelessWidget {
  const Listt({super.key});

  @override
  Widget build(BuildContext context) {
        final List<String> gifts = [
      'Jewelry',
      'Perfumes',
      'HandBags',
      'Rings',
      'Custom Shirts',
      'Custom Mug',
      'Watches',
      'Teady Bear',
      'Photo Frame',
      'Leather Wallets',
      'Rings',
      'Choclate Box',
      'Customize Water Bottle',
          'MakeUp Kit',
          'Necklace',
          'Bracelet',
          'Shoes',
          'Caps',
          'Clothes',
          'Customize Pen',
          'Customize Shoes',
          'Pents',
          'Shirts',
          'Earbuds',
          'Mobile Covers',
          'Mobile Phone Stickers',
          'Neck Bands',
          'Kids Tablet',
          'Laptop Stickers',
          'Customize NoteBooks',
          'Customize Female Shirts',
          'Male Shirts',
          'Kids Shirts',
          'Adults Shirts',
          'Gift For Mother',
          'Gift For Father',
          'Gift For Wife',
          'Gift For Brothers'

    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Customize Gifts'),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        itemCount: gifts.length, //
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.wallet_giftcard, color: Colors.orange),
              title: Text(gifts[index]),



            ),
          );
        },
      ),
    );
  }
}

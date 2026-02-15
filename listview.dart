import 'package:flutter/material.dart';



class Listt extends StatelessWidget {
  const Listt({super.key});

  @override
  Widget build(BuildContext context) {
    // Yeh sample data hai jo list me show hoga
    final List<String> items = [
      'Apple',
      'Banana',
      'Mango',
      'Orange',
      'Pineapple',
      'Grapes',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple ListView'),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        itemCount: items.length, // Kitne items list me hain
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.food_bank, color: Colors.orange),
              title: Text(items[index]),
              subtitle: Text('This is ${items[index]}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                // Jab kisi item par click ho
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${items[index]} clicked'),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

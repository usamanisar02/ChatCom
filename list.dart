import 'package:flutter/material.dart';

class Gift extends StatelessWidget {
  const Gift({super.key});

  @override
  Widget build(BuildContext context) {
    // یہ ہمارا dynamic ڈیٹا ہے
    final List<Map<String, String>> giftCards = [
      {
        "name": "Apple Gift Card",
        "subtitle": "For Apple Store & iTunes",
        "image": "assets/apple.png.jpg"
      },
      {
        "name": "Flipkart Gift Card",
        "subtitle": "Shop anything online",
        "image": "assets/flipkart.png.jpg"
      },
      {
        "name": "Amazon Gift Card",
        "subtitle": "Perfect for gifting",
        "image": "assets/abc.png"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Gift Cards Example"),
        backgroundColor: Colors.orange,
      ),

      body: SingleChildScrollView( // پوری اسکرین scrollable
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ************** Static ListView **************
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Static ListView (Fixed Data)",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            // Static ListView (چھوٹا ڈیٹا)
            SizedBox(
              height: 250,
              child: ListView(
                children: [
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.card_giftcard, color: Colors.orange),
                      title: const Text('Amazon Gift Card'),
                      subtitle: const Text('Top rated gift card'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.apple, color: Colors.black),
                      title: const Text('Apple Gift Card'),
                      subtitle: const Text('For Apple Store and iTunes'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                  Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: Icon(Icons.shopping_cart, color: Colors.blue),
                      title: const Text('Flipkart Gift Card'),
                      subtitle: const Text('Best for shopping'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ************** Dynamic ListView.builder **************
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Dynamic ListView.builder",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            // Dynamic ListView.builder
            SizedBox(
              height: 300,
              child: ListView.builder(
                itemCount: giftCards.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: Image.asset(
                        giftCards[index]["image"]!,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(giftCards[index]["name"]!),
                      subtitle: Text(giftCards[index]["subtitle"]!),
                      trailing: const Icon(Icons.arrow_forward_ios),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

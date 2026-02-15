import 'package:flutter/material.dart';

class BgColorExample extends StatefulWidget {
  @override
  State<BgColorExample> createState() => _BgColorExampleState();
}

class _BgColorExampleState extends State<BgColorExample> {
  Color bgColor = Colors.white;

  void changeBackground() {
    setState(() {
      bgColor = bgColor == Colors.white ? Colors.green : Colors.white;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Background Color Example")),
      body: Container(
        color: bgColor,
        child: Center(
          child: ElevatedButton(
            onPressed: changeBackground,
            child: const Text("Change Background"),
          ),
        ),
      ),
    );
  }
}

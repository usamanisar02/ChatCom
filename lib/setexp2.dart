import 'package:flutter/material.dart';

class ToggleExample extends StatefulWidget {
  @override
  State<ToggleExample> createState() => ToggleExampleState();
}

class ToggleExampleState extends State<ToggleExample> {
  bool isOn = false;

  void toggleSwitch() {
    setState(() {
      isOn = !isOn; // flip true/false
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Toggle Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(isOn ? "Switch is ON" : "Switch is OFF",
                style: const TextStyle(fontSize: 22)),
            Switch(value: isOn, onChanged: (value) => toggleSwitch()),
          ],
        ),
      ),
    );
  }
}

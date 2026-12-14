import 'package:flutter/material.dart';

class EvenOddScreen extends StatelessWidget {
  const EvenOddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Even or Odd Drill'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.lightBlue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('01', style: TextStyle(fontWeight: .w500, fontSize: 45)),
            Text('Even'),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: .min,
        children: [
          FloatingActionButton(onPressed: () {}, child: Icon(Icons.add)),
          FloatingActionButton(onPressed: () {}, child: Icon(Icons.remove)),
          FloatingActionButton(onPressed: () {}, child: Icon(Icons.refresh)),
        ],
      ),
    );
  }
}

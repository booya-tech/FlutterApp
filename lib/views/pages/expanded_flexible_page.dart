import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // body: Column(children: [Expanded(child: Container(color: Colors.teal,))]),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.teal,
                  height: 20.0,
                  child: Text('Hello'),
                ),
              ),
              Flexible(
                child: Container(
                  color: Colors.blueAccent,
                  height: 20.0,
                  child: Text('Helloooooooooo'),
                ),
              ),
            ],
          ),
          Divider(),
          Row(
            children: [
              Flexible(
                child: Container(
                  color: Colors.blueAccent,
                  height: 20.0,
                  child: Text('Helloooooooooo'),
                ),
              ),
              Expanded(
                child: Container(
                  color: Colors.teal,
                  height: 20.0,
                  child: Text('Hello'),
                ),
              ),
                            Flexible(
                child: Container(
                  color: Colors.blueAccent,
                  height: 20.0,
                  child: Text('Helloooooooooo'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ignore_for_file: file_names

import 'package:flutter/material.dart';

void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const FirstScreen(),
    );
  }
}

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Screen'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          ColoredBox(
            color: Colors.amber,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text('Row dengan MainAxisAlginment.spaceBetween'),
                  ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.share, size: 50),
                      Icon(Icons.thumb_up),
                      Icon(Icons.thumb_down, size: 30),
                    ]
                ),
              ],
            ),
          ),
          Column(
            children: [
              Column(
                children: [
                  Text('Row dengan MainAxisAlignment.spaceEvenly'),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.share, size: 50),
                  Icon(Icons.thumb_up),
                  Icon(Icons.thumb_down, size: 30),
                ],
              )
            ],
          ),
          ColoredBox(
            color: Colors.purpleAccent,
            child: const Column(
              spacing: 200,
              children: [
                Column(
                  children: [
                    Text('Row dengan MainAxisAlginment.spaceAround'),
                  ],
                ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(Icons.share, size: 50),
                      Icon(Icons.thumb_up),
                      Icon(Icons.thumb_down, size: 30),
                    ]
                ),
              ],
            ),
          ),
          ColoredBox(
            color: Colors.redAccent,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.thumb_down),
                Icon(Icons.share, size: 30),
                Icon(Icons.thumb_up, size: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
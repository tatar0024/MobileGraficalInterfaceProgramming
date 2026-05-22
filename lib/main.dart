import 'package:flutter/material.dart';

void main() {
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
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // ITEM 1: Using var instead of double, initialized to 0.0
  var _counter = 0.0;

  // ITEM 2: myFontSize variable initialized to 30.0
  double myFontSize = 30.0;

  // ITEM 3: Private _myFontStyle variable initialized to a TextStyle using myFontSize
  late TextStyle _myFontStyle = TextStyle(fontSize: myFontSize);

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  // ITEM 5: _setNewValue() updates both myFontSize and _myFontStyle
  void _setNewValue(double newValue) {
    setState(() {
      myFontSize = newValue;           // Update the font size variable
      _myFontStyle = TextStyle(fontSize: myFontSize); // Rebuild the style object
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ITEM 4: Both Text widgets now use _myFontStyle
            // const removed because the widget can change dynamically
            Text(
              'You have pushed the button this many times:',
              style: _myFontStyle,
            ),
            Text(
              '$_counter',
              style: _myFontStyle,
            ),
            // Slider allows the font size to be adjusted between 10 and 100
            Slider(
              min: 10.0,
              max: 100.0,
              value: myFontSize,
              onChanged: (value) => _setNewValue(value),
            ),
            // Helper text showing the current font size value
            Text(
              'Font Size: ${myFontSize.toStringAsFixed(1)}',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
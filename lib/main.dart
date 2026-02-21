import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple Counter App',
      debugShowCheckedModeBanner: false,
      home: CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _count = 0;

  void _incrementCounter() {
    setState(() {
      _count++;
    });
  }

  void _decrementCounter() {
    if (_count > 0) {
      setState(() {
        _count--;
      });
    }
  }

  void _resetCount() {
    setState(() {
      _count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Counter App',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Your current count is:', style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text(
              '$_count',
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 45),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    _decrementCounter();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 251, 239, 203),
                    minimumSize: Size(50, 45),
                  ),
                  child: Icon(Icons.remove, color: Colors.black),
                ),
                SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () {
                    _resetCount();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    minimumSize: Size(50, 45),
                  ),
                  child: Text('Reset', style: TextStyle(color: Colors.white)),
                ),
                SizedBox(width: 15),
                ElevatedButton(
                  onPressed: () {
                    _incrementCounter();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(255, 193, 7, 1),
                    minimumSize: Size(50, 45),
                  ),
                  child: Icon(Icons.add, color: Colors.black),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

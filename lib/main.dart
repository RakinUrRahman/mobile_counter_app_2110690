import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      home: const CounterPage(),
      debugShowCheckedModeBanner: false,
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

  void _increase() {
    setState(() => _count++);
  }

  void _decrease() {
    setState(() {
      if (_count > 0) _count--;
    });
  }

  void _reset() {
    setState(() => _count = 0);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Counter reset')),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color countColor = _count % 2 == 0 ? Colors.blue : Colors.red;

    return Scaffold(
      appBar: AppBar(title: const Text('Counter App 2110690')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('You have pressed the button this many times:'),
            const SizedBox(height: 10),
            Text(
              '$_count',
              style: TextStyle(fontSize: 40, color: countColor),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: _decrease,
                  icon: const Icon(Icons.remove),
                  color: Colors.orange,
                  tooltip: 'Decrement',
                ),
                IconButton(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                  color: Colors.grey,
                  tooltip: 'Reset',
                ),
                IconButton(
                  onPressed: _increase,
                  icon: const Icon(Icons.add),
                  color: Colors.green,
                  tooltip: 'Increment',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

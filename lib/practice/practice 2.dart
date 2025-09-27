import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(CounterApp());
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  Future<void> _settingValue(int counterValue) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt("counter", counterValue);
  }

  Future<void> _gettingValue() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int counter = prefs.getInt("counter") ?? 0;
    setState(() {
      _counter = counter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Counter App",
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "$_counter",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                onPressed: () => _settingValue(_counter),
                child: Text("setting value"),
              ),
              ElevatedButton(
                onPressed: _gettingValue,
                child: Text("getting value"),
              ),
              FloatingActionButton(onPressed: _increment),
            ],
          ),
        ),
      ),
    );
  }
}

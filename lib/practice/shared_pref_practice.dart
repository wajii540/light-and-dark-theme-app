import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyHomePge());
  }
}

class MyHomePge extends StatefulWidget {
  const MyHomePge({super.key});

  @override
  State<MyHomePge> createState() => _MyHomePgeState();
}

class _MyHomePgeState extends State<MyHomePge> {
  final TextEditingController _controller = TextEditingController();
  String _savedValue = "";

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("key", _controller.text);
    setState(() {
      _savedValue = _controller.text;
    });
  }

  Future<void> _getData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedValue = prefs.getString("key") ?? "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("shared prefernce example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _controller),
            ElevatedButton(onPressed: _saveData, child: Text("save data")),
            ElevatedButton(onPressed: _getData, child: Text("get data")),
            Text("saved value : $_savedValue"),
          ],
        ),
      ),
    );
  }
}

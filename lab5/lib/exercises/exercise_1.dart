import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _value = 0;
  final List<int> _history = [];

  void _change(int delta) {
    setState(() {
      _value += delta;
      _history.add(_value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conter with History')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Text('Current value: $_value', style: const TextStyle(fontSize: 24)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () => _change(-1),
                child: const Text('-1'),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () => _change(1),
                child: const Text('+1'),
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: _history.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text('Step ${index + 1}: ${_history[index]}'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

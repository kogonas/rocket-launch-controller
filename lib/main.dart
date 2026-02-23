import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rocket Launch Controller',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const CounterWidget(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  // Counter value (0–100)
  int _counter = 0;

  // Helper: get color based on counter value
  Color _getStatusColor() {
    if (_counter == 0) {
      return Colors.red;
    } else if (_counter >= 1 && _counter <= 50) {
      return Colors.orange;
    } else {
      // 51–100
      return Colors.green;
    }
  }

  // Helper: text to display (number or "LIFTOFF!")
  String _getDisplayText() {
    if (_counter >= 100) {
      return 'LIFTOFF!';
    } else {
      return '$_counter';
    }
  }

  // Helper: handle increment (Ignite)
  void _ignite() {
    setState(() {
      if (_counter < 100) {
        _counter++;
        _checkForLiftoffPopup();
      }
    });
  }

  // Helper: handle decrement (Safety)
  void _decrement() {
    setState(() {
      if (_counter > 0) {
        _counter--;
      }
    });
  }

  // Helper: handle reset
  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  // Bonus: show popup when first reaching 100
  void _checkForLiftoffPopup() {
    if (_counter == 100) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Launch Successful'),
            content: const Text('LIFTOFF! The rocket has successfully launched.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rocket Launch Controller'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Display area
          Center(
            child: Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.blue.shade50,
              child: Text(
                _getDisplayText(),
                style: TextStyle(
                  fontSize: 50.0,
                  fontWeight: FontWeight.bold,
                  color: _getStatusColor(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24.0),

          // Slider (0–100)
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() {
                _counter = value.toInt();
                _checkForLiftoffPopup();
              });
            },
            activeColor: Colors.blue,
            inactiveColor: Colors.red,
          ),

          const SizedBox(height: 24.0),

          // Buttons row: Ignite, Decrement, Reset
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Ignite button
                ElevatedButton(
                  onPressed: _ignite,
                  child: const Text('Ignite'),
                ),

                // Decrement button
                ElevatedButton(
                  onPressed: _decrement,
                  child: const Text('Decrement'),
                ),

                // Reset button
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  onPressed: _reset,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
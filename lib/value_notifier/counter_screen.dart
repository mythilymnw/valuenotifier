import 'package:flutter/material.dart';
import 'counter_notifier.dart' ;
class CounterScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(title: Text("Counter Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // listen to value
            ValueListenableBuilder<int>(
              valueListenable: counterNotifier,
              builder: (context, value, child) {
                return Text(
                  "$value",
                  style: TextStyle(fontSize: 40),
                );
              },
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                counterNotifier.value++; // increment
              },
              child: Text("Increment"),
            ),

            ElevatedButton(
              onPressed: () {
                counterNotifier.value--; // decrement
              },
              child: Text("Decrement"),
            ),
          ],
        ),
      ),
    );
  }
}
    
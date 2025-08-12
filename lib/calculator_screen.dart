// lib/calculator_screen.dart
// This file now only handles the UI. It creates an instance of
// CalculatorLogic and calls its methods to update the state.

import 'package:finalcalculator/button_values.dart';
import 'package:finalcalculator/calculator_logic.dart'; // Import the new logic class
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Create an instance of the logic class to handle all calculations
  final CalculatorLogic _logic = CalculatorLogic();

  // This method now acts as the bridge between the UI tap and the logic class.
  // It tells the logic class what button was pressed and then tells the UI to update.
  void onBtnTap(String value) {
    setState(() {
      _logic.onBtnTap(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor:
          Colors.black, // Added a background color for better contrast
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            //ouptut
            Expanded(
              child: SingleChildScrollView(
                reverse:
                    true, //scrolling by default starts from top to bottom, so we are reversing that so the 0 is in bottom right this time, but before this it was at the top right corner
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(
                    16,
                  ), //making padding const so that it doesn't change in the future w.r.t the paddings of the elements that i might add later in the code
                  child: Text(
                    // The text to display is now read directly from our logic class
                    _logic.displayString,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // Set text color to white
                    ),
                    textAlign: TextAlign.end,
                  ),
                ),
              ),
            ),

            //buttons
            Wrap(
              children: Btn.buttonValues
                  .map(
                    (value) => SizedBox(
                      width: value == Btn.n0
                          ? screenSize.width / 2
                          : screenSize.width /
                                4, //divide by 4 cuz we need 4 button per row
                      height:
                          screenSize.width /
                          5, //divide by 5 cuz we need 5 button per column
                      child: buildButton(value),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ), //we set body to column to allow multiple widgets inside one widget
    );
  }

  Widget buildButton(value) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Material(
        color: getBtnColor(value), //created a separate method for this
        clipBehavior: Clip.hardEdge,
        shape: OutlineInputBorder(
          borderRadius: BorderRadius.circular(100),
          borderSide: const BorderSide(color: Colors.white24),
        ),
        child: InkWell(
          //wrappin it with inkwell to make the buttons have a splash effect when tappin on them
          onTap: () => onBtnTap(value),
          child: Center(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    ); //wrapped it in center so that each button text is aligned to center
  }

  Color getBtnColor(value) {
    return [Btn.del, Btn.clr].contains(value)
        ? Colors
              .blueGrey //if it is delete or clear button then the color would be blueGrey
        : [
            Btn.per,
            Btn.multiply,
            Btn.add,
            Btn.subtract,
            Btn.divide,
            Btn.calculate,
          ].contains(value)
        ? Colors
              .orange //if button is  %,x,+,-,/ or = then color would be orange
        : Colors
              .black87; //else the color would be black (color for the rest of the numbers from 0-9)
  }
}

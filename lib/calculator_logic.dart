import 'package:finalcalculator/button_values.dart';

class CalculatorLogic {
  String number1 = ""; // it will have -> .,0-9
  String operand = ""; // +,-,x,/
  String number2 = ""; // it will have -> .,0-9

  // A "getter" to provide the current display string to the UI
  String get displayString {
    return "$number1$operand$number2".isEmpty
        ? "0"
        : "$number1$operand$number2";
  }

  // #################### LOGIC METHODS ####################

  void onBtnTap(String value) {
    // If there's an error, only allow clearing or starting a new number
    if (number1.contains("Error") || number1.contains("Never Settle")) {
      if (value == Btn.clr) {
        clearAll();
      } else if (int.tryParse(value) != null) {
        clearAll();
        appendValue(value);
      }
      return;
    }

    if (value == Btn.del) {
      delete();
      return;
    }
    if (value == Btn.clr) {
      clearAll();
      return;
    }
    if (value == Btn.per) {
      convertToPercentage();
      return;
    }
    if (value == Btn.calculate) {
      calculate();
      return; // Bug fix: prevent appendValue from running after calculate
    }
    appendValue(value);
  }

  void calculate() {
    // ##### NEW: Easter Egg Check #####
    // Checks for the specific "1" + "=" sequence.
    if (number1 == "1" && operand == "+" && number2.isEmpty) {
      number1 = "Never Settle";
      operand = "";
      number2 = "";
      return; // Exit after setting the Easter egg message
    }

    //base test case
    if (number1.isEmpty || operand.isEmpty || number2.isEmpty) {
      return;
    }

    final double num1 = double.parse(number1);
    final double num2 = double.parse(number2);

    var result = 0.0;

    switch (operand) {
      case Btn.add:
        result = num1 + num2;
        break;
      case Btn.subtract:
        result = num1 - num2;
        break;
      case Btn.multiply:
        result = num1 * num2;
        break;
      case Btn.divide:
        // Handle Division by Zero
        if (num2 == 0) {
          number1 = "Error: Can't divide by 0";
          operand = "";
          number2 = "";
          return;
        }
        result = num1 / num2;
        break;
      default:
    }

    number1 = result.toString();
    if (number1.endsWith(".0")) {
      number1 = number1.substring(0, number1.length - 2);
    }
    operand = "";
    number2 = "";
  }

  void convertToPercentage() {
    if (number1.isNotEmpty && operand.isNotEmpty && number2.isNotEmpty) {
      //calc before conversion
      // final result= number1 operand number2
      // number1 = res;
      calculate();
    }

    if (operand.isNotEmpty) {
      //cannot be converted
      return;
    }

    final number = double.parse(number1);
    number1 = "${(number / 100)}";
    operand = "";
    number2 = "";
  }

  void clearAll() {
    number1 = "";
    operand = "";
    number2 = "";
  }

  void delete() {
    //strating it from number2 because we always delete from the back
    if (number2.isNotEmpty) {
      //1232=>123
      number2 = number2.substring(0, number2.length - 1);
    } else if (operand.isNotEmpty) {
      operand = "";
    } else if (number1.isNotEmpty) {
      number1 = number1.substring(0, number1.length - 1);
    }
  }

  void appendValue(String value) {
    // Handle Negative Numbers
    // If the value is a minus sign
    if (value == Btn.subtract) {
      // and number1 is empty, make it a negative number
      if (number1.isEmpty) {
        number1 = "-";
        return;
      }
      // and number2 is empty (after an operand), make it a negative number
      if (operand.isNotEmpty && number2.isEmpty) {
        number2 = "-";
        return;
      }
    }

    // if is operand and not "."
    if (value != Btn.dot && int.tryParse(value) == null) {
      //operand pressed
      if (operand.isNotEmpty && number2.isNotEmpty) {
        // calculate the equation
        calculate();
      }
      operand = value;
    }
    //assign value to number1 variable
    else if (number1.isEmpty || operand.isEmpty) {
      //check if value is .
      //numbber 1 ="1.2"
      if (value == Btn.dot && number1.contains(Btn.dot)) {
        return;
      } // we do not want another number if there has been a dot already
      if (value == Btn.dot && (number1.isEmpty || number1 == Btn.n0)) {
        // if the first input that the user gives is not a number and just a '.' then the output should be '0.'
        //number1=""|"0"
        value = "0.";
      }
      number1 += value;
    }
    //doing the same for number 2
    else if (number2.isEmpty || operand.isNotEmpty) {
      //numbber 1 ="1.2"
      if (value == Btn.dot && number2.contains(Btn.dot)) {
        return;
      } // we do not want another number if there has been a dot already
      if (value == Btn.dot && (number2.isEmpty || number2 == Btn.n0)) {
        // if the first input that the user gives is not a number and just a '.' then the output should be '0.'
        //number1=""|"0"
        value = "0.";
      }
      number2 += value;
    }
  }
}

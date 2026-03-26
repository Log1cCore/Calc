import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print('\nКалькулятор на Dart');
    print('Доступные операции: +, -, *, /, ~/ , %, pow');
    print('Операторы сравнения: ==, !=, >, <, >=, <=');
    print('Логические операции: &&, ||, !');
    print('exit — выход');
    print('Введите операцию: ');
    
    String? op = stdin.readLineSync();
    if (op == null || op == 'exit') break;
    
    if (op == '!') {
      print('Введите значение (true/false): ');
      String? valStr = stdin.readLineSync();
      if (valStr == null) continue;
      bool val = valStr.toLowerCase() == 'true';
      print('Результат: ${!val}');
      continue;
    }
    
    if (op == '&&' || op == '||') {
      print('Введите первое значение (true/false): ');
      String? aStr = stdin.readLineSync();
      print('Введите второе значение (true/false): ');
      String? bStr = stdin.readLineSync();
      if (aStr == null || bStr == null) continue;
      bool a = aStr.toLowerCase() == 'true';
      bool b = bStr.toLowerCase() == 'true';
      bool result;
      if (op == '&&') {
        result = a && b;
      } else {
        result = a || b;
      }
      print('Результат: $result');
      continue;
    }
    
    print('Введите первое число: ');
    String? aStr = stdin.readLineSync();
    print('Введите второе число: ');
    String? bStr = stdin.readLineSync();
    if (aStr == null || bStr == null) continue;
    
    double? a = double.tryParse(aStr);
    double? b = double.tryParse(bStr);
    
    if (a == null || b == null) {
      print('Ошибка ввода чисел');
      continue;
    }
    
    if (op == '+') {
      print('Результат: ${a + b}');
    } else if (op == '-') {
      print('Результат: ${a - b}');
    } else if (op == '*') {
      print('Результат: ${a * b}');
    } else if (op == '/') {
      if (b == 0) {
        print('Ошибка: деление на ноль');
      } else {
        print('Результат: ${a / b}');
      }
    } else if (op == '~/') {
      if (b == 0) {
        print('Ошибка: деление на ноль');
      } else {
        print('Результат: ${a.toInt() ~/ b.toInt()}');
      }
    } else if (op == '%') {
      if (b == 0) {
        print('Ошибка: деление на ноль');
      } else {
        print('Результат: ${a.toInt() % b.toInt()}');
      }
    } else if (op == 'pow') {
      print('Результат: ${pow(a, b)}');
    } else if (op == '==') {
      print('Результат: ${a == b}');
    } else if (op == '!=') {
      print('Результат: ${a != b}');
    } else if (op == '>') {
      print('Результат: ${a > b}');
    } else if (op == '<') {
      print('Результат: ${a < b}');
    } else if (op == '>=') {
      print('Результат: ${a >= b}');
    } else if (op == '<=') {
      print('Результат: ${a <= b}');
    } else {
      print('Неизвестная операция');
    }
  }
  
  print('Программа завершена');
}
class Memory {
  String _value = '0';
  String _previousValue = '';
  String _atualOperation = '';
  List<String> operations = ['/', 'X', 'x', '-', '+'];

  void applyComand(String comand) {
    if (operations.contains(comand)) {
      _previousValue = _value;
      _value = '0';
      _atualOperation = comand;
      return;
    }
    switch (comand) {
      case 'AC':
        _allClear();
        break;
      case 'C':
        if (_value == '' || _value == '0') return;
        _value = _value.substring(0, _value.length - 1);
        break;
      case '=':
        if (_previousValue != '' && _atualOperation != '') {
          equals();
          _previousValue = '';
          _atualOperation = '';
        }
        break;
      case ',':
        if (_value.contains('.')) return;
        _value += ',';
        break;
      case '%':
        _value = format(double.parse(_value) / 100);
      case '+/-':
        _value = format(double.parse(_value) * (-1));
        break;
      default:
        if (_value == '0') {
          _value = comand;
        } else {
          _value += comand;
        }
        break;
    }
    if (_value == '') _value = '0';
  }

  void _allClear() {
    _value = '0';
  }

  double soma(double num1, double num2) {
    return num1 + num2;
  }

  double subtracao(double num1, double num2) {
    return num1 - num2;
  }

  double divisao(double num1, double num2) {
    return num1 / num2;
  }

  double multiplicacao(double num1, double num2) {
    return num1 * num2;
  }

  void equals() {
    double num1 = double.parse(_previousValue.replaceFirst(',', '.'));
    double num2 = double.parse(_value.replaceFirst(',', '.'));
    double temp = 0;
    switch (_atualOperation) {
      case '+':
        temp = soma(num1, num2);
        _value = format(temp);
        break;
      case '-':
        temp = subtracao(num1, num2);
        _value = format(temp);
        break;
      case '/':
        temp = divisao(num1, num2);
        _value = format(temp);
        break;
      case 'x':
        temp = multiplicacao(num1, num2);
        _value = format(temp);
        break;
      default:
        return;
    }
  }

  String format(double num) {
    String text = num.toStringAsFixed(10);

    if (text.contains('.')) {
      text = text.replaceAll(RegExp(r'0+$'), '');
      text = text.replaceAll(RegExp(r'\.$'), '');
    }
    return text.replaceFirst('.',',');
  }

  String getValue() {
    return _value;
  }
}

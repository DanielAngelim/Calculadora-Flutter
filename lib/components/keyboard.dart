import 'package:material_ui/material_ui.dart';
import 'button.dart';
import 'button_row.dart';

class Keyboard extends StatelessWidget {
  final void Function(String) cb;

  const Keyboard(this.cb, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      child: Column(
        children: [
          ButtonRow([
            Button('C', cb),
            Button('AC', cb),
            Button('%', cb),
            Button.operation('/', cb),
          ]),
          ButtonRow([
            Button.dark('7', cb),
            Button.dark('8', cb),
            Button.dark('9', cb),
            Button.operation('x', cb),
          ]),
          ButtonRow([
            Button.dark('4', cb),
            Button.dark('5', cb),
            Button.dark('6', cb),
            Button.operation('-', cb),
          ]),
          ButtonRow([
            Button.dark('1', cb),
            Button.dark('2', cb),
            Button.dark('3', cb),
            Button.operation('+', cb),
          ]),
          ButtonRow([
            Button.dark('+/-', cb),
            Button.dark('0', cb),
            Button.dark(',', cb),
            Button.operation('=', cb),
          ]),
        ],
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'button.dart';

class ButtonRow extends StatelessWidget{
  final List<Button> buttons;
  const ButtonRow(this.buttons, {super.key});

  @override
  Widget build(BuildContext context){
    return Expanded(
      child: Row(
        crossAxisAlignment: .stretch,
        children:buttons
        ));
  }
}
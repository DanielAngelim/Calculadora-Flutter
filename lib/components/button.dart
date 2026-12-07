import 'package:material_ui/material_ui.dart';

class Button extends StatelessWidget{
  static const darkTheme = Color.fromRGBO(44, 44, 44, 1);
  static const defaultTheme = Color.fromRGBO(112,112,112,1);
  static const operationTheme = Color.fromRGBO(250,138,13,1);

  final String text;
  final bool big;
  final Color color;
  final void Function(String) cb;

  const Button(this.text, this.cb, {this.color=defaultTheme, this.big=false, super.key});
  const Button.dark(this.text,this.cb, {this.color=darkTheme, this.big=false, super.key});
  const Button.operation(this.text,this.cb, {this.color=operationTheme, this.big=false, super.key});

  @override
  Widget build(BuildContext context){
    return Expanded(
      flex: big?2:1,
      child: ElevatedButton(
        onPressed: ()=>cb(text),
        style: ElevatedButton.styleFrom(backgroundColor: color),
        child: Text(text, style: TextStyle(
          fontWeight: .w400,
          fontSize: 40,
          color: Colors.white,
        )))
        );
  }
}
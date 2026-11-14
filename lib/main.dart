import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Flutter page'),
    );
  }
}

class Display extends StatefulWidget {
  const Display({super.key});

  @override
  State<Display> createState() => _DisplayState();
}

class _DisplayState extends State<Display> {
  String _displayText = '0';

  void updateDisplay(String text) {
    setState(() {
      _displayText += text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      color: const Color.fromARGB(255, 238, 238, 238),
      child: Text(
        _displayText,
        style: const TextStyle(fontSize: 100, color: Colors.black),
        textAlign: TextAlign.right,
      ),
    );
  }
}

class Buttons extends StatelessWidget {
  const Buttons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RowButtons(buttonsText: ['AC', '()', '%', '/'], buttonType: 'first'),
        RowButtons(buttonsText: ['7', '8', '9', '*'], buttonType: 'body'),
        RowButtons(buttonsText: ['4', '5', '6', '-'], buttonType: 'body'),
        RowButtons(buttonsText: ['1', '2', '3', '+'], buttonType: 'body'),
        RowButtons(buttonsText: ['0', ',', 'del', '='], buttonType: 'equals'),
      ],
    );
  }
}

class RowButtons extends StatefulWidget {
  final List<String> buttonsText;
  final String buttonType;
  const RowButtons({
    super.key,
    required this.buttonsText,
    required this.buttonType,
  });

  String getButtonText(int index) {
    return buttonsText[index];
  }

  List<Color> getButtonStyle(String buttonType) {
    switch (buttonType) {
      case 'first':
        return [Colors.blue, Colors.lightBlueAccent];
      case 'body':
        return [Colors.grey, Colors.lightBlueAccent];
      case 'equals':
        return [Colors.grey, Colors.blue];
      default:
        return [Colors.blue, Colors.lightBlueAccent];
    }
  }

  @override
  State<RowButtons> createState() => _RowButtonsState();
}

class _RowButtonsState extends State<RowButtons> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.getButtonStyle(widget.buttonType)[0],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            fixedSize: const Size(100, 100),
          ),
          child: Text(
            widget.getButtonText(0),
            style: TextStyle(fontSize: 35, color: Colors.white),
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.getButtonStyle(widget.buttonType)[0],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            fixedSize: const Size(100, 100),
          ),
          child: Text(
            widget.getButtonText(1),
            style: TextStyle(fontSize: 35, color: Colors.white),
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.getButtonStyle(widget.buttonType)[0],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            fixedSize: const Size(100, 100),
          ),
          child: Text(
            widget.getButtonText(2),
            style: TextStyle(fontSize: 35, color: Colors.white),
          ),
        ),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.getButtonStyle(widget.buttonType)[1],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100),
            ),
            fixedSize: const Size(100, 100),
          ),
          child: Text(
            widget.getButtonText(3),
            style: TextStyle(fontSize: 35, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Display(), Buttons()],
      ),
    );
  }
}

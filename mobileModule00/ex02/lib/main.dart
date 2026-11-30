import 'package:material_ui/material_ui.dart';

void main() {
	runApp(MainApp());
}

class MainApp extends StatelessWidget {
	const MainApp({super.key});
	
	@override
	Widget build(BuildContext context) {
		return MaterialApp(
			home: MyApp(),
		);
	}
}

class MyApp extends StatefulWidget {
	const MyApp({super.key});

	@override
	MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {

var userInput = '';
var result = '';

final List<String> buttons = [
	'7', '8', '9', 'C', 'AC',
	'4', '5', '6', '+', '-',
	'1', '2', '3', 'x', '/',
	'0', '.', '00', '=',
];

	void _onButton(String label) {
		debugPrint('button pressed: $label');
	}

///UI
  @override
	Widget build(BuildContext context) {
		const title = 'Calculator';

		return Scaffold(
				appBar: AppBar(title: const Text(title)),
				body: Column(
					children: [
						Expanded(
							child: Container(
								alignment: Alignment.bottomRight,
								padding: const EdgeInsets.all(6),
								child: const Text(
									'0',
									style: TextStyle(fontSize:24),
								)
							),
						),
						Expanded(
							child: Container(
								alignment: Alignment.topRight,
								padding: const EdgeInsets.all(6),
								child: const Text(
									'0',
									style: TextStyle(fontSize:24),
								)
							),
						),
						GridView.builder(
							shrinkWrap: true,
							itemCount: buttons.length,
							gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
								crossAxisCount: 5),
							itemBuilder: (BuildContext context, int index) 
							{
								final label = buttons[index];
								return (CalcButton(label: label, onPressed: () => _onButton(label), color: Colors.white, textColor: Colors.teal));
							},
						),
					],
				),
			);
	}
}

class CalcButton extends StatelessWidget {
	final String label;
	final VoidCallback onPressed;
	final Color? color;
	final Color? textColor;

	const CalcButton({super.key, required this.label, required this.onPressed, this.color, this.textColor});

	
	@override
	Widget build(BuildContext context)  {
		return Padding(
			padding: const EdgeInsets.all(4),
			child: ElevatedButton(
				onPressed: onPressed,
				style: ButtonStyle(
					padding: WidgetStateProperty.all(EdgeInsets.zero),
					textStyle: WidgetStateProperty.all(Theme.of(context).textTheme.headlineSmall),
					foregroundColor: WidgetStateProperty.all(textColor),
					backgroundColor: WidgetStateProperty.resolveWith<Color?>(
						(Set<WidgetState> states) {
							if (states.contains(WidgetState.pressed)) 
							{
								return (Theme.of(context).colorScheme.primary.withValues(alpha: 0.5));
							}
							return (color);
						}
					),
					shape: WidgetStateProperty.all(ContinuousRectangleBorder())),
				child: Text(label, overflow: TextOverflow.visible, textAlign: TextAlign.start, textDirection: TextDirection.ltr, softWrap: false),
			),
		);
	}
}

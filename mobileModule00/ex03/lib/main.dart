import 'package:material_ui/material_ui.dart';
import 'package:math_expressions/math_expressions.dart';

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
var result = '0';

final List<String> buttons = [
	'7', '8', '9', 'C', 'AC',
	'4', '5', '6', '+', '-',
	'1', '2', '3', 'x', '/',
	'0', '.', '00', '=',
];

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
								child: Text(result, style: const TextStyle(fontSize: 24)),
							),
						),
						Expanded(
							child: Container(
								alignment: Alignment.topRight,
								padding: const EdgeInsets.all(6),
								child: Text(userInput, style: const TextStyle(fontSize: 24)),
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
								//return (CalcButton(label: label, onPressed: () => _onButton(label), color: Colors.white, textColor: Colors.teal));
								switch (label) {
									case 'AC':
										return CalcButton(
											label: label,
											color: Colors.orange,
											textColor: Colors.white,
											onPressed: () {
												setState(() {
													userInput = '';
													result = '0';
												});
											},
										);

									case 'C':
										return CalcButton(
											label: label,
											color: Colors.orange,
											textColor: Colors.white,
											onPressed: () {
												setState(() {
													if (userInput.isNotEmpty) {
														userInput = userInput.substring(0, userInput.length - 1);
													}
												});
											},
										);
									
									case '=':
										return CalcButton(
											label: label,
											color: Colors.orange,
											textColor: Colors.white,
											onPressed: () {
												setState(() {
													try {
														final expression = userInput.replaceAll('x', '*');
														final parsed = GrammarParser().parse(expression);
														final eval = parsed.evaluate(EvaluationType.REAL, ContextModel());
															result = eval % 1 == 0 ? eval.toInt().toString() : eval.toString();
													} catch (e) {
															result = 'Error';
													}
												});
											},
										);

									default:
										return CalcButton(
											label: label,
											color: Colors.white,
											textColor: Colors.teal,
											onPressed: () {
												setState(() {
													userInput += label;
												});
											},
										);
								}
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
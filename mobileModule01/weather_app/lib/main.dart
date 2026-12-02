import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const WeatherApp());
}

// responsive
// appbar that includes a textfield and a geolocation button
// bottombar with 3 tabs: currently, today and weekly
// each tab should have its own content, they should have name and icon
// you can chnage between them by tapping or swiping
// for now the content is just the tabs name
// currently tab is on by default

// class MainApp extends StatelessWidget {
//   const MainApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: Scaffold(body: Center(child: Text('Hello World!'))),
//     );
//   }
// }

class WeatherApp extends StatefulWidget {
  const WeatherApp({super.key});

  @override
  State createState() => _WeatherAppState();
}

class _WeatherAppState() extends State<> {
  //vars

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Weather app'),
        ),
        bottomNavigationBar: BottomAppBar(
          color: Colors.white,
          child: IconTheme(
            data: IconThemeData(color: Colors.blue),
            child: Row(
              children: <Widget>[
                IconButton(
                  tooltip: 'Current',
                  icon: const Icon(Icons.sunny),
                  onPressed: () {},
                ),
                IconButton(
                  tooltip: 'Today',
                  icon: const Icon(Icons.calendar_today_rounded),
                  onPressed: () {},
                ),
                IconButton(
                  tooltip: 'Week',
                  icon: const Icon(Icons.calendar_month_rounded),
                  onPressed: () {},
                ),

              ]
            )
          )
        )
        )
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_pract/ui/app_text.dart';
import 'package:flutter_pract/utils/colors.dart';
import 'package:flutter_pract/utils/font.dart';
import 'package:provider/provider.dart';
import 'package:flutter_pract/provider/counter_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  Future<void> settingSpValue(int countervalue) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt("counter", countervalue);
  }

  Future<void> gettingSpValue() async {
    print("getting fuction start");
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int counter = prefs.getInt("counter") ?? 0;
    setState(() {
      _counter = counter;
    });
  }

  @override
  Widget build(BuildContext context) {
    print("rendaring UI");
    // final counterProvider = Provider.of<CounterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            AppText(
              text: 'You have pushed the button this many times:',
              colorsPalatte: colorsPalatte.primaryColor,
              fontfamily: AppFont.primaryfont,
              fontSize: 26,
            ),
            Text(
              //? through setState
              '$_counter',
              //? 1 way not optimize because rebuild the whole screen every time
              // '${counterProvider.count}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            //? 2 way
            // Consumer<CounterProvider>(
            //   builder: (context, counterProvider, child) {
            //     return Text(
            //       // '$_counter',
            //       "${counterProvider.count}",
            //       style: Theme.of(context).textTheme.headlineMedium,
            //     );
            //   },
            // ),
            //? 3 way -- more optimize than Consumer<CounterProvider> widget
            Selector<CounterProvider, int>(
              selector: (_, provider) => provider.count,
              builder: (_, counter, __) {
                print("Selector rebuilt");
                return AppText(
                  text: "$counter",
                  colorsPalatte: colorsPalatte.secondaryColor,
                  fontfamily: null,
                );
              },
            ),
            ElevatedButton(
              onPressed: () => settingSpValue(_counter),
              child: AppText(text: "set counter in SP"),
            ),
            ElevatedButton(
              onPressed: gettingSpValue,
              child: AppText(text: "update counter in SP"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        // onPressed: () {
        //? 1 way
        // counterProvider.count++;
        //? optimize way
        // final counterProvider = context.read<CounterProvider>();
        // counterProvider.count++;
        // },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

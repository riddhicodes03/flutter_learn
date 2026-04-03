import 'package:flutter/material.dart';
import 'package:flutter_provider/list_map_provider.dart';
import 'package:flutter_provider/list_page.dart';
import 'package:flutter_provider/theme_data_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_provider/count_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ListMapProvider()),
        ChangeNotifierProvider(create: (_) => ThemeDataProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: context.watch<ThemeDataProvider>().getTheme
          ? ThemeMode.dark
          : ThemeMode.light,
      darkTheme: ThemeData.dark(),

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ListPage(),
    );
  }
}

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Provider')),
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (ctx, _, __) =>
              Text("${ctx.watch<CounterProvider>().getCount()}"),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<CounterProvider>().incrementCount();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

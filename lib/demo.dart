import 'package:firebase_database/firebase_database.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';

class Score {
  final String uuid;
  final String name;
  int score;
  final DateTime createdAt;

  Score({required this.name})
    : uuid = const Uuid().v7(),
      score = 0,
      createdAt = DateTime.now();

  Score.fromJson(Map<String, Object?> json)
    : uuid = json['uuid']! as String,
      name = json['name']! as String,
      score = json['score']! as int,
      createdAt = DateTime.parse(json['created_at']! as String);

  Map<String, Object?> toJson() {
    return {
      'uuid': uuid,
      'name': name,
      'score': score,
      'created_at': createdAt.toIso8601String(),
    };
  }

  setScore(int newScore) {
    score = newScore;
  }
}

DatabaseReference ref = FirebaseDatabase.instance.ref("scores");

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Front Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  Score demo = Score(name: "Demo");

  void _incrementCounter() {
    setState(() {
      _counter++;
      // demo.scoreを更新
      demo.setScore(_counter);
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    // buildメソッド内でTableを構築することで、setState()のたびにUIが更新される
    final table = Table(
      border: TableBorder.all(),
      columnWidths: const <int, TableColumnWidth>{
        0: IntrinsicColumnWidth(),
        1: FlexColumnWidth(),
      },
      children: [
        TableRow(
          children: [
            const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("uuid"))),
            TableCell(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(demo.uuid))),
          ],
        ),
        TableRow(
          children: [
            const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("name"))),
            TableCell(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(demo.name))),
          ],
        ),
        TableRow(
          children: [
            const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("score"))),
            TableCell(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(demo.score.toString()))),
          ],
        ),
        TableRow(
          children: [
            const TableCell(child: Padding(padding: EdgeInsets.all(8.0), child: Text("created_at"))),
            TableCell(child: Padding(padding: const EdgeInsets.all(8.0), child: Text(demo.createdAt.toIso8601String()))),
          ],
        ),
      ],
    );
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: table,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

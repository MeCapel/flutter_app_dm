import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Placar',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Placar de jogo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

int _counterA = 0;
int _counterB = 0;

String _whoWin()
{
  if (_counterA > _counterB) {
    return "Time A venceu";
  } 
  if (_counterA < _counterB)
  {
    return "Time B venceu";
  }
  else {
    return "Deu empate!";
  }
}

class _MyHomePageState extends State<MyHomePage> {

  void _incrementCounterA() {
    setState(() {
      _counterA++;
    });
  }

  void _incrementCounterB() {
    setState(() {
      _counterB++;
    });
  }

  void _resetCounters() {
    setState(() {
      _counterA = 0;
      _counterB = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Row(
              mainAxisAlignment: .center,
              children: [
                Column(
                  children: [
                    const Text('Time A:'),
                    Text(
                      '$_counterA',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    FloatingActionButton(
                      onPressed: _incrementCounterA,
                      tooltip: 'Increment A',
                      child: Text("+1 A"),
                    )
              ],
            ),
            SizedBox(width: 50),
            Column(
              children: [
                const Text('Time B:'),
                Text(
                  '$_counterB',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                FloatingActionButton(
                  onPressed: _incrementCounterB,
                  tooltip: 'Increment B',
                  child: Text("+1 B"),
                )
              ],
            ),
              ],
            ),
            SizedBox( height: 20),
            FloatingActionButton(
              onPressed: _resetCounters,
              tooltip: 'Reset conters',
              child: Text("Reset"),
            )
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MySecond()),
          );
          },
          tooltip: 'Resultados',
          child: const Icon(Icons.arrow_forward),
        ),
      );
  }
}


//TELA 2
class MySecond extends StatelessWidget {
  const MySecond({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Tela 2"),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context);
        }, 
        icon: Icon(Icons.arrow_back),
        label: Text(_whoWin()),
      ),
    ));
  }
}

import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:math_expressions/math_expressions.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  int _counter = 0;
  String _keyTrack = '';
  String _beforeKey = '';
  String _keyResult = '';

  void _incrementCounter() {
    setState(() {
      _counter++;
      print('setstate関数を呼び出しました！');
    });
  }

  void _keyPress(String value) {
    setState(() {
      // 計算結果がある場合、クリアまたは新しい入力でリセットする
      if (_keyResult != '' || _keyTrack == 'Error' || value == 'C') {
        _keyTrack = '';
        _keyResult = '';
        _beforeKey = '';
        return;
      }
      // 復号判断：最初に演算子が押された場合、状態をリセットする
      if (value.contains(RegExp(r'[+\-*/=]')) && _keyTrack.isEmpty) {
        // print('復号判断！');
        _keyTrack = '';
        _keyResult = '';
        _beforeKey = '';
        return;
      }

      // 連続して演算子が押された場合、直前の演算子を置き換える
      if (_beforeKey.contains(RegExp(r'[+\-*/]')) &&
          value.contains(RegExp(r'[+\-*/]'))) {
        _beforeKey = value;
        _keyTrack = _keyTrack.substring(0, _keyTrack.length - 1) + value;
        return;
      }
      // イコールが押された場合、計算を実行する
      if (value == '=') {
        // Simple evaluation logic (only handles +, -, *, / with two operands)
        try {
          // 文字列から数式を作る
          final exp = Parser().parse(_keyTrack);
          // コンテキスト（変数などをバインドするためのもの。今回は不要なら空でOK）
          final context = ContextModel();
          // 評価
          final double result = exp.evaluate(EvaluationType.REAL, context);
          _keyResult = result.toInt().toString();
        } catch (e) {
          _keyTrack = 'Error';
        }
        return;
      }
      // 通常のキー入力の場合、計算式に追加する
      _keyTrack = _keyTrack + value;
      _beforeKey = value;
      print('setstate関数を呼び出しました！');
      //計算結果がある場合、画面表示をクリア
    });
  }

  @override
  Widget build(BuildContext context) {
    print("ビルド関数を呼び出しました！");
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          textDirection: TextDirection.ltr,
          verticalDirection: VerticalDirection.down,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _keyPress('1'),
                      child: Text('1'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('2'),
                      child: Text('2'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('3'),
                      child: Text('3'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('+'),
                      child: Text('+'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _keyPress('4'),
                      child: Text('4'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('5'),
                      child: Text('5'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('6'),
                      child: Text('6'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('-'),
                      child: Text('-'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => _keyPress('7'),
                      child: Text('7'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('8'),
                      child: Text('8'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('9'),
                      child: Text('9'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('*'),
                      child: Text('*'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ElevatedButton(
                      onPressed: () => _keyPress('0'),
                      child: Text('0'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('C'),
                      child: Text('C'),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('='),
                      child: Text('='),
                    ),
                    ElevatedButton(
                      onPressed: () => _keyPress('/'),
                      child: Text('/'),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              '計算式：$_keyTrack',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              '計算結果：$_keyResult',
              style: Theme.of(context).textTheme.headlineMedium,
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

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //logica de contador
  int _counter = 0;
// operaciones matematicas a partir de _counter 
  void _sumar() => setState(() => _counter += 1);
  void _restar() => setState(() => _counter -= 1);
  void _multiplicar() => setState(() => _counter *= 2);
  void _dividir() => setState(() => _counter = _counter ~/ 2);
  void _reset() => setState(() => _counter = 0);

  ButtonStyle get _btnStyle => ElevatedButton.styleFrom(
        minimumSize: const Size(120, 90),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      );
//logica de contador

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('App contadora'),
        actions: [
          IconButton(
            tooltip: 'Resetear a 0',
            onPressed: _reset,
            icon: const Icon(Icons.restart_alt),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/info'),
        icon: const Icon(Icons.info_outline),
        label: const Text('Info'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '$_counter',
                style: const TextStyle(fontSize: 84, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24), //cuadricula 2x2
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  ElevatedButton(
                    style: _btnStyle,
                    onPressed: _sumar,
                    child: const Text('+1', style: TextStyle(fontSize: 24)),
                  ),
                  ElevatedButton(
                    style: _btnStyle,
                    onPressed: _restar,
                    child: const Text('-1', style: TextStyle(fontSize: 24)),
                  ),
                  ElevatedButton(
                    style: _btnStyle,
                    onPressed: _multiplicar,
                    child: const Text('×2', style: TextStyle(fontSize: 24)),
                  ),
                  ElevatedButton(
                    style: _btnStyle,
                    onPressed: _dividir,
                    child: const Text('÷2', style: TextStyle(fontSize: 24)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/calculator_provider.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  final List<String> buttons = const [
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    '-', '0', '+',
    '÷', '=', 'x',
  ];

  @override
  Widget build(BuildContext context) {
    final calc = Provider.of<CalculatorProvider>(context);

    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24),
                child: Text(
                  calc.display,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 64,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 1.3,
              ),
              itemBuilder: (context, index) {
                final btn = buttons[index];
                if (btn.isEmpty) return const SizedBox.shrink();

                return GestureDetector(
                  onTap: () => calc.onButtonPressed(btn),
                  child: Container(
                    margin: const EdgeInsets.all(1),
                    decoration: BoxDecoration(
                      color: _getButtonColor(btn),
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: Center(
                      child: Text(
                        btn,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Color _getButtonColor(String btn) {
    if (btn == 'C' || btn == '⌫') return Colors.redAccent;
    if (['+', '-', 'x', '÷', '='].contains(btn)) return Colors.purple;
    return Colors.grey[850]!;
  }
}

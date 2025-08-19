import 'package:flutter/material.dart';
import 'ui/products/products_screen.dart';
import 'ui/products/option_model.dart';

class OptionsController {
  final List<OptionModel> options = List.generate(
    15,
    (i) => OptionModel(number: i + 1),
  );

  void toggleChecked(int index) {
    options[index].checked = !options[index].checked;
  }

  void toggleEnabled(int index) {
    options[index].enabled = !options[index].enabled;
  }
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = OptionsController();
    return MaterialApp(
      home: ProductsScreen(controller: controller),
    );
  }
}
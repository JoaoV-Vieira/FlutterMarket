import 'package:flutter/material.dart';
import 'option_model.dart';
import '../../app.dart';

class ProductsScreen extends StatefulWidget {
  final OptionsController controller;
  const ProductsScreen({super.key, required this.controller});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://picsum.photos/40', // imagem aleatória
            ),
          ),
        ),
        title: const Text(
          'Listinh@',
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: widget.controller.options.length,
        itemBuilder: (context, index) {
          final option = widget.controller.options[index];
          return ListTile(
            title: Text('Opção ${option.number}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Checkbox(
                  value: option.checked,
                  onChanged: (value) {
                    setState(() {
                      widget.controller.toggleChecked(index);
                    });
                  },
                ),
                Switch(
                  value: option.enabled,
                  onChanged: (value) {
                    setState(() {
                      widget.controller.toggleEnabled(index);
                    });
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
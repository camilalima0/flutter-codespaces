// products_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'product_model.dart';
import 'cart_model.dart';

class ProductsScreen extends StatelessWidget {
  final String title;
  final List<Product> products;

  const ProductsScreen({Key? key, required this.title, required this.products}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            
            // 👇 ADICIONE ESTE BLOCO PARA EXIBIR A IMAGEM 👇
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                product.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
            // 👆 FIM DO BLOCO DA IMAGEM 👆

            title: Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('R\$ ${product.price.toStringAsFixed(2)}'),
            trailing: ElevatedButton(
              onPressed: () {
                Provider.of<CartModel>(context, listen: false).add(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${product.name} adicionado ao carrinho!'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              child: const Text('Adicionar'),
            ),
          ),
        );
      },
    );
  }
}
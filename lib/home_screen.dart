// home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart_model.dart';
import '../product_model.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> drinks;
  final List<Product> pizzas;
  final List<Product> sandwiches;

  const HomeScreen({
    Key? key,
    required this.drinks,
    required this.pizzas,
    required this.sandwiches,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Barra de Busca
          TextField(
            decoration: InputDecoration(
              hintText: 'Buscar lanches, bebidas...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.0),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey[200],
            ),
          ),
          const SizedBox(height: 24),

          // Card de Promoção
          const Text('Promoção do dia',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Card(
            clipBehavior: Clip.antiAlias,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: Column(
              children: [
                // --- MUDANÇA 1: IMAGEM DO PRODUTO AQUI ---
                Image.asset(
                  'assets/images/cheeseburger.png',
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Cheeseburger',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Bacon, queijo e alface',
                          style: TextStyle(color: Colors.grey[600])),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('R\$ 12,00',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red)),
                          ElevatedButton(
                            onPressed: () {
                              // Ação para adicionar o item da promoção
                            },
                            child: const Text('Adicionar'),
                            style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // --- MUDANÇA 2: LISTAS DE PRODUTOS AQUI ---
          _buildCategoryList('Bebidas', drinks, context),
          const SizedBox(height: 24),
          _buildCategoryList('Pizzas', pizzas, context),
          const SizedBox(height: 24),
          _buildCategoryList('Sanduíches', sandwiches, context),
        ],
      ),
    );
  }

  // Widget auxiliar para criar cada seção de categoria
  Widget _buildCategoryList(
      String title, List<Product> products, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 240, // Altura fixa para a lista horizontal
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return _buildProductCard(product, context);
            },
          ),
        ),
      ],
    );
  }

  // Widget auxiliar para criar o card de cada produto na lista
  Widget _buildProductCard(Product product, BuildContext context) {
    return SizedBox(
      width: 160, // Largura fixa para os cards na lista horizontal
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              product.imageUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text('R\$ ${product.price.toStringAsFixed(2)}',
                      style: TextStyle(color: Colors.grey[700])),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              child: ElevatedButton(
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
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity,
                      36), // Botão ocupa toda a largura do card
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

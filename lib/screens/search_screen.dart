import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model.dart';
import '../product_item.dart';
import '../utils/responsive.dart';
import '../providers/cart_provider.dart';
import '../colors.dart';
import 'product_details.dart';

class SearchScreen extends StatefulWidget {
  final List<ProductModel> allProducts;

  const SearchScreen({super.key, required this.allProducts});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<ProductModel> filteredProducts = [];
  List<String> recentSearches = [];

  @override
  void initState() {
    super.initState();
    filteredProducts = widget.allProducts;
  }

  void _filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = widget.allProducts;
      } else {
        filteredProducts =
            widget.allProducts
                .where(
                  (product) =>
                      product.name.toLowerCase().contains(query.toLowerCase()),
                )
                .toList();
      }
    });
  }

  void _addToRecentSearches(String query) {
    if (query.isNotEmpty && !recentSearches.contains(query)) {
      setState(() {
        recentSearches.insert(0, query);
        if (recentSearches.length > 5) {
          recentSearches.removeLast();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Container(
          height: 40,
          child: TextField(
            controller: _searchController,
            autofocus: true,
            decoration: InputDecoration(
              hintText: "ابحث عن المنتجات...",
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              suffixIcon:
                  _searchController.text.isNotEmpty
                      ? IconButton(
                        icon: Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          _filterProducts('');
                        },
                      )
                      : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: EdgeInsets.symmetric(horizontal: 20),
            ),
            onChanged: _filterProducts,
            onSubmitted: _addToRecentSearches,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_searchController.text.isEmpty && recentSearches.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                "عمليات بحث حديثة",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: recentSearches.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(right: 10),
                    child: ActionChip(
                      label: Text(recentSearches[index]),
                      onPressed: () {
                        _searchController.text = recentSearches[index];
                        _filterProducts(recentSearches[index]);
                      },
                      backgroundColor: Colors.grey.shade100,
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
          ],

          if (_searchController.text.isNotEmpty) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "نتائج البحث عن \"${_searchController.text}\"",
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
            ),
            SizedBox(height: 10),
          ],

          Expanded(
            child:
                filteredProducts.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 80, color: Colors.grey),
                          SizedBox(height: 20),
                          Text(
                            "لم يتم العثور على منتجات",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "جرب البحث بكلمات مختلفة",
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    )
                    : GridView.builder(
                      padding: EdgeInsets.all(20),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: Responsive.getCrossAxisCount(context),
                        childAspectRatio: 0.75,
                        crossAxisSpacing: Responsive.wp(context, 4),
                        mainAxisSpacing: Responsive.wp(context, 4),
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        ProductDetailsScreen(product: product),
                              ),
                            );
                          },
                          child: ProductItem(
                            image: product.image,
                            name: product.name,
                            rate: product.rate,
                            rateCount: product.rateCount,
                            price: product.price,
                            product: product,
                            onTap: () {
                              context.read<CartProvider>().addToCart(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    "تم إضافة ${product.name} إلى السلة",
                                  ),
                                  backgroundColor: AppColors.primary,
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            },
                            icon: Icon(Icons.add),
                          ),
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:myproject/App1/Screen/ProductDetailsScreen.dart';
import 'package:myproject/App1/Service/ProductService.dart';

class Productscreen extends StatefulWidget {

  const Productscreen({super.key});

  @override
  State<Productscreen> createState() =>
      _ProductScreenState();
}

class _ProductScreenState extends State<Productscreen> {

  final ProductService productService = ProductService();

  late Future<List<dynamic>> products;

  @override
  void initState() {
    super.initState();

    // طلب قائمة المنتجات عند فتح الشاشة
    products = productService.getproducts();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Products'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: FutureBuilder<List<dynamic>>(

        future: products,

        builder: (context, snapshot) {

          // حالة الانتظار
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // حالة الخطأ
          if (snapshot.hasError) {

            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                textAlign: TextAlign.center,
              ),
            );
          }

          final productslist = snapshot.data ?? [];

          // التأكد من وجود منتجات
          if (productslist.isEmpty) {

            return const Center(
              child: Text('No Products Found'),
            );
          }

          // عرض المنتجات
          return GridView.builder(

            padding: const EdgeInsets.all(12),

            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75,
            ),

            itemCount: productslist.length,

            itemBuilder: (context, index) {

              // الحصول على المنتج الحالي
              final product = productslist[index];

              return Card(

                elevation: 4,
                clipBehavior: Clip.antiAlias,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                // جعل البطاقة قابلة للضغط
                child: InkWell(

                  // عند الضغط على المنتج
                  onTap: () {

                    // الحصول على ID المنتج
                    final int id = product['id'] as int;

                    // الانتقال إلى صفحة التفاصيل
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            Productdetailsscreen(
                              productId: id,
                            ),
                      ),
                    );
                  },

                  child: Column(
                    children: [

                      // صورة المنتج
                      Expanded(
                        child: Image.network(
                          product['thumbnail']?.toString() ?? '',

                          width: double.infinity,
                          fit: BoxFit.cover,

                          errorBuilder:
                              (context, error, stackTrace) {

                            return const Center(
                              child: Icon(
                                Icons.image_not_supported,
                                size: 50,
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 10),

                      // اسم المنتج
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),

                        child: Text(
                          product['title']?.toString() ?? '',

                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),

                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),

                      const SizedBox(height: 5),

                      // سعر المنتج
                      Text(
                        "\$${product['price']}",

                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
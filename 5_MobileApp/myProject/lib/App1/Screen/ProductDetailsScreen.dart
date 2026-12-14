import 'package:flutter/material.dart';
import 'package:myproject/App1/Service/ProductService.dart';

class Productdetailsscreen extends StatefulWidget {

  final int productId;

  const Productdetailsscreen({super.key,required this.productId});

  @override
  State<Productdetailsscreen> createState() => _ProductdetailsscreenState();
}

class _ProductdetailsscreenState extends State<Productdetailsscreen> {

  final ProductService productService = ProductService();
  late Future<Map<String,dynamic>> product ;

  @override
  void initState() {
    super.initState();
    product = productService.getproductbyId(widget.productId);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      // انتظار استجابة API
      body: FutureBuilder<Map<String, dynamic>>(

        future: product,

        builder: (context, snapshot) {

          // 1- حالة تحميل البيانات

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // 2- حالة حدوث خطأ
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Error: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          // 3- التأكد من وجود بيانات المنتج
          if (!snapshot.hasData) {

            return const Center(
              child: Text('Product Not Found'),
            );
          }

          // 4- الحصول على بيانات المنتج
          final Dproduct = snapshot.data!;

          // 5- عرض تفاصيل المنتج
          return SingleChildScrollView(

            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                // =====================================
                // صورة المنتج
                // =====================================

                ClipRRect(
                  borderRadius: BorderRadius.circular(15),

                  child: Image.network(

                    Dproduct['thumbnail']?.toString() ?? '',

                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.contain,

                    errorBuilder:
                        (context, error, stackTrace) {

                      return const SizedBox(
                        height: 260,
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported,
                            size: 70,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // =====================================
                // اسم المنتج
                // =====================================

                Text(
                  Dproduct['title']?.toString() ?? '',

                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                // =====================================
                // سعر المنتج
                // =====================================

                Text(
                  "Price: \$${Dproduct['price']}",

                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(height: 20),

                // =====================================
                // وصف المنتج
                // =====================================

                const Text(
                  'Description',

                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  Dproduct['description']?.toString() ?? '',

                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 20),

                const Divider(),

                // =====================================
                // فئة المنتج
                // =====================================

                Text(
                  "Category: ${Dproduct['category'] ?? 'N/A'}",

                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 10),

                // =====================================
                // تقييم المنتج
                // =====================================

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      "Rating: ${Dproduct['rating'] ?? 'N/A'}",

                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // =====================================
                // الكمية المتاحة
                // =====================================

                Text(
                  "Stock: ${Dproduct['stock'] ?? 'N/A'}",

                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
    );
  }
}
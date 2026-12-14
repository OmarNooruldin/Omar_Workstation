import 'package:flutter/material.dart';
import 'package:myproject/App2/Services/ProductsScrvice.dart';

class Productsscreen extends StatefulWidget {
  const Productsscreen({super.key});

  @override
  State<Productsscreen> createState() => _ProductsscreenState();
}

class _ProductsscreenState extends State<Productsscreen> {

  final ProductsService productservice = ProductsService();

  late Future<List<dynamic>> products ;

  @override
  void initState() {
    super.initState();
    products = productservice.getproducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('All Products'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<dynamic>>(
          future: products,
          builder: (context,snapshot)
          {
            if(snapshot.connectionState== ConnectionState.waiting)
            {
              return Center(
                child: CircularProgressIndicator(),
              );
            }

            if(snapshot.hasError)
            {
              return Center(
                child: Padding(
                  padding: EdgeInsets.all(15),
                  child: Text('Error: ${snapshot.error}'),
                ),
              );
            }

            final productlist = snapshot.data ?? [] ;

            if(productlist.isEmpty)
            {
              return Center(
                child: Text('No Products '),
              );
            }
            return GridView.builder(
                padding: EdgeInsets.all(15),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount  : 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing : 10,
                    childAspectRatio: 0.75
                ),
                itemCount: productlist.length,
                itemBuilder: (context, index)
                {
                  final product = productlist[index];


                  return Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)
                    ),
                    child: Column(
                      children: [
                        Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                              child: Image.network(
                                product['thumbnail']?.toString() ?? '',
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context,error,StackTrace)
                                {
                                  return Center(child:Icon(Icons.image_not_supported));
                                },
                              ),
                            ),
                        ),
                        SizedBox(height: 10),
                        Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            product['title']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(height: 7),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            product['price']?.toString()??'',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
            );

          }
      ),
    );
  }
}

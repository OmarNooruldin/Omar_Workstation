class ConnectionString{

  static const String baseUrl='https://dummyjson.com';

  static const String Products = '$baseUrl/products';

  static String ProductById(int Id)
  {
    return '$Products/${Id}';
  }
}
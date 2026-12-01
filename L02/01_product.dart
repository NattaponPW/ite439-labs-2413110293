class Product {
  //fields
  final String id;
  final String name;
  final double price;
  final int stock;

  //Constructor
  Product({
    required this.id,
    required this.name,
    required this.price,
    this.stock = 0,
  });

  //shippingLabel methods
  String shippingLabel() {
    return price >= 1000 ? 'ส่งฟรี' : 'ค่าขนส่ง: 100 บาท';
  }

  //toString method
  @override
  // String toString() {
  //   return 'Product(id: $id, name: $name ${price.toStringAsFixed(2)}, stock: $stock)';
  // }
  String toString() =>
      'Product(id: $id, name: $name ${price.toStringAsFixed(2)}, stock: $stock)';

  //geter method
  bool get isInStock => stock > 0;
  String get priceWithVat => (price * 1.07).toStringAsFixed(2);
} //End of class Product

class Book extends Product {
  final String author;

  Book({
    required super.id,
    required super.name,
    required super.price,
    super.stock,
    required this.author,
  });


  @override
  String toString() => 'ส่งฟรี';
}

void main() {
  final mouse = Product(id: 'p1', name: 'Lenovo Mouse', price: 29.99);
  final laotop = Product(id: 'p2', name: 'Rog Laptop', price: 58000, stock: 5);


  print(mouse.name);
  print(laotop.price);
  print(mouse.stock);

  print(mouse);
  print(laotop.shippingLabel());

  print(mouse.isInStock);
  print(laotop.priceWithVat);



 final book = Book(
    id: 'b1',
    name: 'Flutter for Beginners',
    price: 500,
    stock: 10,
    author: 'Euge',
  );

  print(book.isInStock);

  final cart = <Product>[mouse, laotop, book];

  cart.forEach((product) => print('${product.name} - ${product.shippingLabel()}'));

}

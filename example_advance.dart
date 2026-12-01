void main() {
  final items = [
    {
      'name': 'Mouse',
      'price': 1000,
    },
    {
      'name': 'Keyboard',
      'price': 2000,
    },
    {
      'name': 'Monitor',
      'price': 3000,
    },
    {
      'name': 'CPU',
      'price': 4000,
    },
  ]; // List<Map<String, 

  final names = items.where((it) => (it['price'] as int) >= 2000).map((it) => it['name']).toList();
  
  
  print(names);
}
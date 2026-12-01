void main() {
  final scores = [90, 80, 70, 60, 50]; // List<int>
  final passed = scores.where((s) => s >= 80).toList(); // Iterable<int>


  //map function 

  final prices = [100, 200, 300, 400, 500]; // List<int>
  final sale = prices.map((p) => p * 0.9).toList(); // Iterable<double>


  //reduce function รวมทุกตัวให้เหลือ 1 ตัว
  final nums = [3, 5, 7, 9, 11]; // List<int>
  final total = nums.reduce((a, b) => a + b); // int

  //redue function หาค่ามากที่สุด
  final max = nums.reduce((a, b) => a > b ? a : b);

  print(sale);
  print(passed);
  print(total);
  print(max);

}


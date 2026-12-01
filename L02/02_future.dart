Future<List<String>> fetchData() async {
  
  await Future.delayed(Duration(seconds: 2));
  return ['Item 1', 'Item 2', 'Item 3'];
}

Future<String> safeFetch({required bool shouldFail}) async {
  try {
    if (shouldFail) {
      throw Exception('เครือข่ายล้มเหลว');
    }
    
    final items = await fetchData();
    return 'ข้อมูลที่ดึงมา: ${items.length} รายการ';
  } catch (e) {
    return 'Error: ${e.toString()}';
  }
}

void main() async {
  print('เริ่มต้นการดึงข้อมูล...');
  
  final names = await fetchData();
  print('ข้อมูลที่ดึงมา: $names');
  print('การดึงข้อมูลเสร็จสิ้น');


  // ทดสอบ safeFetch
  final result1 = await safeFetch(shouldFail: false);
  final result2 = await safeFetch(shouldFail: true);

  print(result1);
  print(result2);
}
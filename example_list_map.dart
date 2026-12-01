void main () {
  final scores = [90, 80, 70, 60, 50]; // List<int>
  final student = {
    'id': 'ite301', 'name': 'Eugeo', 'age': 20 // Map<String, dynamic>
  };
  print(scores[0]);
  print(scores.length);
  print(student['id']);
  print(student['name']);
  print(student['age']);
}
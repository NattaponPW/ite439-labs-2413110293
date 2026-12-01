String greet(String name, int age) {
  return 'Hi $name, age $age';
}

String tag({
  required String name,
  String grade='B'
}) => 'name: $name, grade: $grade';



void main () {
  print(greet('Eugeo', 20));
  print(tag(name:'Eugeo'));
  print(tag(name:'Nattapon', grade:'A'));
  print(tag(grade: 'A', name: 'Eugeo'));
}


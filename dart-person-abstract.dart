abstract class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void printInfo();
  void activity();
}

class Student extends Person {
  String grade;

  Student(String name, int age, this.grade) : super(name, age);

  @override
  void printInfo() {
    print("Student Name: $name");
    print("Age: $age");
    print("Grade: $grade");
  }

  @override
  void activity() {
    print("$name is studying.");
  }
}

class Teacher extends Person {
  String subject;

  Teacher(String name, int age, this.subject) : super(name, age);

  @override
  void printInfo() {
    print("Teacher Name: $name");
    print("Age: $age");
    print("Subject: $subject");
  }

  @override
  void activity() {
    print("$name is teaching $subject.");
  }
}

void main() {
  Student s = Student("Ali", 16, "10th");
  Teacher t = Teacher("Mr. Reza", 40, "Math");

  s.printInfo();
  s.activity();

  print("------------");

  t.printInfo();
  t.activity();
}

import 'dart:io';

// Enum for Performance
enum Performance { excellent, good, average, poor }

//class Employee
abstract class Employee {
  String name;
  String id;
  int basicSalary;

  // Constructor
  Employee(this.name, this.id, this.basicSalary);

  // Abstract method to calculate salary
  int calculateSalary();
}

// Interface BonusPolicy
abstract class BonusPolicy {
  int calculateBonus();
}

class PermanentEmployee extends Employee implements BonusPolicy {
  int hoursWorked;

  PermanentEmployee(super.name, super.id, super.basicSalary, this.hoursWorked);

  // here I derive performance from hours worked. 25+ Excellent, 20+ Good, 15+ Average, else Poor
  Performance get performance {
    if (hoursWorked >= 25) return Performance.excellent;
    if (hoursWorked >= 20) return Performance.good;
    if (hoursWorked >= 15) return Performance.average;
    return Performance.poor;
  }

  // Implement calculateBonus from BonusPolicy interface
  @override
  int calculateBonus() {
    switch (performance) {
      case Performance.excellent:
        return (basicSalary * 20) ~/ 100; 
      case Performance.good:
        return (basicSalary * 10) ~/ 100; 
      case Performance.average:
        return (basicSalary * 5) ~/ 100; 
      case Performance.poor:
        return 0; 
    }
  }

  // Override calculateSalary method
  @override
  int calculateSalary() {
    return basicSalary + calculateBonus();
  }

  // ternary operator to get performance status.
  String getStatus() {
    return performance == Performance.excellent
        ? "High Performer"
        : "Normal Performer";
  }
}

void main() {
  // List of employee objects
  List<PermanentEmployee> employees = [];
  // Ask user how many employees to enter
  stdout.write('How many employees do you want to enter? ');
  int numberOfEmployees = int.parse(stdin.readLineSync() ?? '0');

  // Loop to input employee data
  for (int i = 0; i < numberOfEmployees; i++) {
    print('\n--- Enter details for Employee ${i + 1} ---');
    // employee name
    stdout.write('Enter name: ');
    String name = stdin.readLineSync() ?? '';
    // employee ID
    stdout.write('Enter ID: ');
    String id = stdin.readLineSync() ?? '';
    // basic salary
    stdout.write('Enter basic salary: ');
    int basicSalary = int.parse(stdin.readLineSync() ?? '0');
    // hours worked (performance is derived from this)
    stdout.write('Enter hours worked: ');
    int hoursWorked = int.parse(stdin.readLineSync() ?? '0');

    // Create PermanentEmployee.
    PermanentEmployee employee = PermanentEmployee(
      name,
      id,
      basicSalary,
      hoursWorked,
    );
    
    employees.add(employee);
  }

  // Display employee information
  print('\n========== Employee Salary Report ==========');
  print('${'Name'.padRight(20)} ${'Final Salary'.padRight(15)} Status');
  print('-' * 50);
  
  // Loop to display each employee's information
  for (PermanentEmployee employee in employees) {
    int finalSalary = employee.calculateSalary();
    String status = employee.getStatus();
    
    print('${employee.name.padRight(20)} ${finalSalary.toString().padRight(15)} $status');
  }
  
  print('=' * 50);
}

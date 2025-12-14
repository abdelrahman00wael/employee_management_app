import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/employee.dart';

class EmployeeProvider extends ChangeNotifier {
  late Box<Employee> _box;
  List<Employee> _employees = [];

  List<Employee> get employees => _employees;

  EmployeeProvider() {
    _init();
  }

  Future<void> _init() async {
    if (!Hive.isBoxOpen('employees')) {
      await Hive.openBox<Employee>('employees');
    }
    _box = Hive.box<Employee>('employees');
    loadEmployees();

    if (_employees.isEmpty) {
      await _addInitialData();
    }
  }

  Future<void> _addInitialData() async {
    final initialEmployees = [
      Employee(
        id: '5',
        name: 'Karim Ibrahim',
        position: 'DevOps Engineer',
        age: 30,
        email: 'karim.ibrahim@gmail.com',
      ),
      Employee(
        id: '6',
        name: 'Laila Mahmoud',
        position: 'Data Analyst',
        age: 27,
        email: 'laila.mahmoud@gmail.com',
      ),
      Employee(
        id: '7',
        name: 'Youssef Ahmed',
        position: 'Marketing Specialist',
        age: 29,
        email: 'youssef.ahmed@gmail.com',
      ),
      Employee(
        id: '8',
        name: 'Nour Khaled',
        position: 'Sales Manager',
        age: 33,
        email: 'nour.khaled@gmail.com',
      ),
      Employee(
        id: '9',
        name: 'Amr Samir',
        position: 'Full Stack Developer',
        age: 31,
        email: 'amr.samir@gmail.com',
      ),
      Employee(
        id: '10',
        name: 'Hana Tarek',
        position: 'Finance Manager',
        age: 34,
        email: 'hana.tarek@gmail.com',
      ),
    ];

    for (var employee in initialEmployees) {
      await _box.put(employee.id, employee);
    }
    loadEmployees();
  }

  void loadEmployees() {
    _employees = _box.values.toList();
    notifyListeners();
  }

  Future<void> addEmployee(Employee employee) async {
    await _box.put(employee.id, employee);
    loadEmployees();
  }

  Future<void> updateEmployee(Employee employee) async {
    await _box.put(employee.id, employee);
    loadEmployees();
  }

  Future<void> deleteEmployee(String id) async {
    await _box.delete(id);
    loadEmployees();
  }
}

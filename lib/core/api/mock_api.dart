import 'dart:async';

class MockApi {
  static Future<Map<String, dynamic>> login(String studentId, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (studentId == "2024001" && password == "password") {
      return {
        'status': 'success',
        'student': {
          'name': 'Alex Johnson',
          'id': '2024001',
          'major': 'Computer Science',
          'gpa': '3.85',
        }
      };
    }
    throw Exception("Invalid credentials");
  }

  static Future<List<Map<String, dynamic>>> getTimetable() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return [
      {'code': 'CS301', 'name': 'Advanced Algorithms', 'time': '10:00 AM', 'venue': 'Hall B'},
      {'code': 'MA202', 'name': 'Discrete Mathematics', 'time': '01:00 PM', 'venue': 'Room 102'},
    ];
  }

  static Future<List<Map<String, dynamic>>> getResults() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      {'subject': 'Data Structures', 'grade': 'A', 'score': 92},
      {'subject': 'Database Systems', 'grade': 'A-', 'score': 88},
      {'subject': 'Operating Systems', 'grade': 'B+', 'score': 84},
    ];
  }
}

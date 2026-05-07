import 'package:flutter/material.dart';

class GradingPortalScreen extends StatefulWidget {
  const GradingPortalScreen({super.key});

  @override
  State<GradingPortalScreen> createState() => _GradingPortalScreenState();
}

class _GradingPortalScreenState extends State<GradingPortalScreen> {
  final List<Map<String, dynamic>> _students = [
    {"id": "S1001", "name": "John Doe", "mark": ""},
    {"id": "S1002", "name": "Jane Smith", "mark": ""},
    {"id": "S1003", "name": "Mike Ross", "mark": ""},
    {"id": "S1004", "name": "Rachel Zane", "mark": ""},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Enter Marks: CS101"),
        actions: [
          TextButton(
            onPressed: () => _submitMarks(),
            child: const Text("SUBMIT", style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade100,
            child: const Row(
              children: [
                Expanded(flex: 3, child: Text("STUDENT", style: TextStyle(fontWeight: FontWeight.bold))),
                Expanded(flex: 1, child: Text("MARK (100)", style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: _students.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_students[index]['name'], style: const TextStyle(fontWeight: FontWeight.w500)),
                            Text(_students[index]['id'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            isDense: true,
                            contentPadding: EdgeInsets.all(8),
                          ),
                          onChanged: (val) => _students[index]['mark'] = val,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _submitMarks() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Marks submitted successfully to System!")),
    );
  }
}

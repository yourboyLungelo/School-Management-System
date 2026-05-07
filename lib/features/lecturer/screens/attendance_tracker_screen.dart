import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AttendanceTrackerScreen extends StatefulWidget {
  const AttendanceTrackerScreen({super.key});

  @override
  State<AttendanceTrackerScreen> createState() => _AttendanceTrackerScreenState();
}

class _AttendanceTrackerScreenState extends State<AttendanceTrackerScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance Tracker"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "QR Scanner", icon: Icon(Icons.qr_code_scanner)),
            Tab(text: "Manual List", icon: Icon(Icons.list_alt)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildQRView(),
          _buildManualList(),
        ],
      ),
    );
  }

  Widget _buildQRView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Scan Student Exam Pass",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: QrImageView(
              data: "LECTURER_VERIFY_SESSION_ID_992",
              version: QrVersions.auto,
              size: 200.0,
            ),
          ),
          const SizedBox(height: 20),
          const Text("Position the QR code within the frame", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.camera_alt),
            label: const Text("Activate Scanner"),
          )
        ],
      ),
    );
  }

  Widget _buildManualList() {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) => CheckboxListTile(
        title: Text("Student ${index + 1}"),
        subtitle: Text("ID: 2024-00${index + 1}"),
        value: index % 3 == 0,
        onChanged: (bool? value) {},
      ),
    );
  }
}

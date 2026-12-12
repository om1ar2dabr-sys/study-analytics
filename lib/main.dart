import 'package:flutter/material.dart';

void main() {
  runApp(const StudyAnalyticsApp());
}

class StudyAnalyticsApp extends StatelessWidget {
  const StudyAnalyticsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study Analytics',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لوحة تحليلات الأداء الدراسي')),
      body: const Center(
        child: Text('تم ربط المشروع بنجاح'),
      ),
    );
  }
}

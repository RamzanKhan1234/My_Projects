import 'package:flutter/material.dart';

class CustomLinearProgressIndicatorProfileCreation extends StatelessWidget {
  final int totalPages;
  final int currentPage;

  const CustomLinearProgressIndicatorProfileCreation(
      {super.key, required this.totalPages, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    double progressValue = (currentPage) / totalPages;

    return LinearProgressIndicator(
      backgroundColor: Colors.grey[300],
      valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
      value: progressValue,
    );
  }
}

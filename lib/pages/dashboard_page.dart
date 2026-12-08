import 'package:flutter/material.dart';
import 'package:nestora/viewmodels/dashboard_view_model.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) =>
      Scaffold(body: Center(child: Text(DashboardViewModel().model.message)));
}

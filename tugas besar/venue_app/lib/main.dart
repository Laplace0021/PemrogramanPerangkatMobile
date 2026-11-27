import 'package:flutter/material.dart';
import 'app.dart';
import 'config/dependencies.dart';

void main() {
  runApp(
    buildAppWithDependencies(child: const ParkFlowApp()),
  );
}

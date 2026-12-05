import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:wonderpass/data/services/park_flow_service.dart';
import 'package:wonderpass/data/repositories/auth_repository.dart';
import 'package:wonderpass/data/repositories/park_zone_repository.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/data/repositories/park_insight_repository.dart';

Widget buildAppWithDependencies({
  required Widget child,
  ParkFlowService service = const ParkFlowService(),
}) {
  return MultiProvider(
    providers: [
      Provider<ParkFlowService>(create: (_) => service),
      ChangeNotifierProvider<AuthRepository>(
        create: (_) => AuthRepository(service),
      ),
      Provider<ParkZoneRepository>(
        create: (_) => ParkZoneRepository(service),
      ),
      ChangeNotifierProvider<ParkMissionRepository>(
        create: (_) => ParkMissionRepository(service),
      ),
      Provider<ParkInsightRepository>(
        create: (_) => ParkInsightRepository(service),
      ),
    ],
    child: child,
  );
}

import 'package:prode_backend/services/world_cup_service.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_cors_headers/shelf_cors_headers.dart';

import 'package:prode_backend/routes.dart';
import 'package:prode_backend/services/database_service.dart';
import 'package:prode_backend/services/match_service.dart';
import 'package:prode_backend/services/prediction_service.dart';

void main() async {
  // Inicializar base de datos
  final databaseService = DatabaseService();
  databaseService.init();

  // Pasar la conexión a los servicios
  final matchService = MatchService(databaseService.db);
  final predictionService = PredictionService(databaseService.db);
  final worldCupService = WorldCupService(databaseService.db);

  // Configurar servidor
  final handler = Pipeline()
      .addMiddleware(corsHeaders())
      .addMiddleware(logRequests())
      .addHandler(
        buildRouter(matchService, predictionService, worldCupService),
      );

  final server = await io.serve(handler, '0.0.0.0', 8080);

  print('🚀 Server running on port ${server.port}');
}

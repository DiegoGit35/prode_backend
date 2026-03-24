import 'dart:convert';
import 'package:prode_backend/models/world_cup.dart';
import 'package:prode_backend/services/jwt_service.dart';
import 'package:prode_backend/services/standings_service.dart';
import 'package:prode_backend/services/user_service.dart';
import 'package:prode_backend/services/world_cup_service.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';
import 'package:prode_backend/models/prediction.dart';
import 'package:prode_backend/services/match_service.dart';
import 'package:prode_backend/services/prediction_service.dart';

Router buildRouter(
  MatchService matchService,
  PredictionService predictionService,
  WorldCupService worldCupService,
) {
  final router = Router();
  final standingsService = StandingsService();

  router.get('/worldcups', (Request request) {
    final worldCups = worldCupService.getAll();

    return Response.ok(
      jsonEncode(worldCups.map((wc) => wc.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/worldcups/<id>', (Request request, String id) {
    final worldCup = worldCupService.getById(id);

    if (worldCup == null) {
      return Response.notFound('World Cup not found');
    }

    return Response.ok(
      jsonEncode(worldCup.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.post('/worldcups', (Request request) async {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    final worldCup = WorldCup(
      id: data['id'],
      name: data['name'],
      year: data['year'],
      hostCountry: data['hostCountry'],
    );

    try {
      worldCupService.addWorldCup(worldCup);
      return Response.ok(jsonEncode({'status': 'created'}));
    } catch (e) {
      return Response(
        400,
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  });

  router.post('/worldcups/<id>/matches', (Request request, String id) async {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    try {
      matchService.addMatch(
        id: data['id'],
        worldCupId: id,
        dateTime: data['dateTime'],
        homeTeam: data['homeTeam'],
        awayTeam: data['awayTeam'],
      );

      return Response.ok(
        jsonEncode({'status': 'match created'}),
        headers: {'Content-Type': 'application/json'},
      );
    } catch (e) {
      return Response(
        400,
        body: jsonEncode({'error': e.toString()}),
        headers: {'Content-Type': 'application/json'},
      );
    }
  });

  router.get('/worldcups/<id>/matches', (Request request, String id) {
    final matches = matchService.getMatchesByWorldCup(id);

    return Response.ok(
      jsonEncode(matches.map((m) => m.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/matches', (Request request) {
    final matches = matchService.getAll();
    return Response.ok(
      jsonEncode(matches.map((m) => m.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/results', (Request request) {
    final results = matchService.getResults();

    return Response.ok(
      jsonEncode(results.map((m) => m.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/predictions', (Request request) {
    final predictions = predictionService.getAll();

    return Response.ok(
      jsonEncode(
        predictions
            .map(
              (p) => {
                'id': p.id,
                'matchId': p.matchId,
                'userName': p.userName,
                'homeScore': p.homeScore,
                'awayScore': p.awayScore,
              },
            )
            .toList(),
      ),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/standings', (Request request) {
    final matches = matchService.getAll();
    final predictions = predictionService.getAll();

    final standings = standingsService.calculateStandings(matches, predictions);

    return Response.ok(
      jsonEncode(standings.map((s) => s.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.post('/results', (Request request) async {
    final body = await request.readAsString();
    final data = jsonDecode(body);

    final matchId = data['matchId'];
    final homeScore = data['homeScore'];
    final awayScore = data['awayScore'];

    matchService.updateResult(matchId, homeScore, awayScore);

    return Response.ok(
      jsonEncode({'status': 'result updated'}),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.post('/predictions', (Request request) async {
    final body = await request.readAsString();
    print("BODY: $body");

    final json = jsonDecode(body);
    print("JSON: $json");

    final prediction = Prediction.fromJson(json);
    predictionService.addPrediction(prediction);

    return Response.ok('Prediction saved');
  });

  router.get('/matches', (Request request) {
    final matches = matchService.getAll();
    return Response.ok(
      jsonEncode(matches.map((m) => m.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/matches/upcoming', (Request request) {
    final matches = matchService.getUpcoming();

    return Response.ok(
      jsonEncode(matches.map((m) => m.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.get('/matches/<id>/predictions', (Request request, String id) {
    final predictions = predictionService.getByMatch(id);

    return Response.ok(
      jsonEncode(predictions.map((p) => p.toJson()).toList()),
      headers: {'Content-Type': 'application/json'},
    );
  });

  router.post('/login', (Request request) async {
    final body = jsonDecode(await request.readAsString());
    final userService = UserService();
    final jwtService = JwtService();
    final username = body['username'];
    final password = body['password'];

    final user = userService.login(username, password);

    if (user == null) {
      return Response.forbidden('Invalid credentials');
    }

    final token = jwtService.generateToken(user);

    return Response.ok(
      jsonEncode({'token': token, 'userName': user.userName}),
      headers: {'Content-Type': 'application/json'},
    );
  });

  return router;
}

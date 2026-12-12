import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:tariftol/domain/services/toll_graph.dart';

const String remoteUrl =
    'https://monliev.github.io/cek-tarif-tol/data/toll_network.json';
const String siblingPath = '../cek-tarif-tol/data/toll_network.json';
const String destPath = 'assets/data/toll_network.json';

Future<void> main(List<String> args) async {
  final forceRemote = args.contains('--remote');
  String rawJson;
  String sourceLabel;

  final siblingFile = File(siblingPath);
  if (!forceRemote && siblingFile.existsSync()) {
    rawJson = siblingFile.readAsStringSync();
    sourceLabel = siblingPath;
  } else {
    final response = await http
        .get(Uri.parse(remoteUrl), headers: const {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      stderr.writeln('Failed to fetch remote data: HTTP ${response.statusCode}');
      exitCode = 1;
      return;
    }
    rawJson = response.body;
    sourceLabel = remoteUrl;
  }

  final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
  final graph = TollGraph.fromJson(decoded);
  final gates = graph.getPublicGates();

  final destFile = File(destPath);
  destFile.parent.createSync(recursive: true);
  destFile.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert(decoded)}\n');

  stdout.writeln('Synced $destPath from $sourceLabel');
  stdout.writeln(
    'Version: ${graph.metadata.version} (${graph.metadata.lastUpdated}) • Public gates: ${gates.length}',
  );
}

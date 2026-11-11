// ignore_for_file: avoid_dynamic_calls

import 'dart:io';

import 'package:yaml/yaml.dart';

/// Since `flutter pub upgrade` does not upgrade dependencies
/// inside project [pubspec.yaml] I create this script to do so.
///
/// Run it from the client project. This package must be a dependency,
/// and the command reads that project's `pubspec.yaml`:
///
/// dart run everything_i_need:upgrade_all_dependencies
///
/// Feel free to modify as you needed.
Future<void> main() async {
  try {
    final String content = await File('pubspec.yaml').readAsString();
    final dynamic yaml = loadYaml(content);
    final dynamic dependencies = yaml['dependencies'];
    final dynamic devDependencies = yaml['dev_dependencies'];
    final List<String> dependenciesToUpgrade = _getDependencies(dependencies);
    final List<String> devDependenciesToUpgrade = _getDependencies(
      devDependencies,
    );
    await _runUpgrade(dependenciesToUpgrade);
    await _runUpgrade(devDependenciesToUpgrade, true);
  } catch (exception) {
    stderr.write(exception);
  }
}

List<String> _getDependencies(dynamic dependencies) {
  try {
    if (dependencies is Map<dynamic, dynamic>) {
      final List<String> dependenciesToUpgrade = [];
      for (final MapEntry<dynamic, dynamic> entry in dependencies.entries) {
        if (entry.value.toString().startsWith('^')) {
          dependenciesToUpgrade.add(entry.key.toString());
        }
      }
      return dependenciesToUpgrade;
    }
    return [];
  } catch (exception) {
    stderr.write(exception);
    return [];
  }
}

Future<void> _runUpgrade(List<String> dependencies, [bool dev = false]) async {
  try {
    if (dependencies.isNotEmpty) {
      final executable = Platform.isWindows ? 'flutter.bat' : 'flutter';
      final ProcessResult result = await Process.run(executable, [
        'pub',
        'add',
        if (dev) '--dev',
        ...dependencies,
      ]);
      stdout.write(result.stdout);
      stderr.write(result.stderr);
    }
  } catch (exception) {
    stderr.write(exception);
  }
}

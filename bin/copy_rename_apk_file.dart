// ignore_for_file: avoid_dynamic_calls

import 'dart:io';

import 'package:yaml/yaml.dart';

/// I can't find a way to change the APK file's name that build with
/// {--release} command. Run this script to do so. Run the command below
/// and provide the env base on your project configuration.
///
/// This will not rename the original APK but will copy and rename it in
/// the project's {releases} directory. It accepts either
/// {app-arm64-v8a-release.apk} or {app-release.apk}.
///
/// Run it from the client project, after a release APK build.
/// This package must be a dependency:
///
/// dart run everything_i_need:copy_rename_apk_file
/// dart run everything_i_need:copy_rename_apk_file dev
/// dart run everything_i_need:copy_rename_apk_file stg
/// dart run everything_i_need:copy_rename_apk_file prod
///
/// Feel free to modify as you needed.
Future<void> main() async {
  try {
    const apkDirectory = 'build/app/outputs/flutter-apk';
    const apkNames = ['app-arm64-v8a-release.apk', 'app-release.apk'];
    File? file;
    for (final appName in apkNames) {
      final candidate = File('$apkDirectory/$appName');
      if (candidate.existsSync()) {
        file = candidate;
        break;
      }
    }
    if (file == null) {
      stderr.writeln(
        'No release APK found. Expected one of: ${apkNames.join(', ')} '
        'in $apkDirectory',
      );
      exitCode = 1;
      return;
    }

    final String content = await File('pubspec.yaml').readAsString();
    final dynamic yaml = loadYaml(content);
    final String name = yaml['name'].toString().replaceAll('_', '-');
    final String version = yaml['version'].toString().split('+').first;
    final newAppName = '$name-v$version.apk';
    final releasesDirectory = Directory('releases');
    await releasesDirectory.create(recursive: true);
    final newPath = '${releasesDirectory.path}/$newAppName';
    await file.copy(newPath);
  } catch (exception) {
    stderr.write(exception);
  }
}

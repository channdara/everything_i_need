# Add Dependency

Since the package is not available on [pub.dev](https://pub.dev/) yet, you have to add dependency directly from GitHub.
Note that the `ref` can be **branch name**, **commit hash** or **tag**.

```yaml
dependencies:
  everything_i_need:
    git:
      url: https://github.com/channdara/everything_i_need.git
      ref: main
```

# Initialize

Wrap your app initial screen (the `home` of `MaterialApp`) with `EinWrapperWidget` to ensure some functionality work
accordingly. Also `EinWrapperWidget` provide you some possibility to override some default widget and behavior too.

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const Application());
}
```

```dart
class Application extends StatefulWidget {
  const Application({super.key});

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> {
  @override
  void dispose() {
    disposeEin();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: EinWrapperWidget(
        context: context,
        loadingWidget: const CircularProgressIndicator.adaptive(),
        errorWidget: (param) => const SizedBox(),
        emptyWidget: (param) => const SizedBox(),
        child: const SplashScreen(),
      ),
    );
  }
}
```

# Tools

Run these from a project that depends on this package. They use that project's
`pubspec.yaml` and build output, so the script files stay here.

```bash
dart run everything_i_need:upgrade_all_dependencies
dart run everything_i_need:copy_rename_apk_file
```

`upgrade_all_dependencies` rewrites caret dependencies in the current project to
the latest versions `flutter pub add` allows.

`copy_rename_apk_file` copies `build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`
(or `app-release.apk`) to `releases/<name>-v<version>.apk`.

# Sub-Dependencies

We have use multiple dependencies inside this core package and also expose those packages to user too.

- auto_size_text
- cached_network_image
- carousel_slider
- collection
- connectivity_plus
- dio
- flutter_bloc
- flutter_localization
- flutter_secure_storage
- intl
- pretty_dio_logger
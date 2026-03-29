import 'package:capital_market_package/capital_market_package.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:global_module/capital_market_wrapper.dart';

Future<void> main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // // Initialize Global Module Service Locator
  // await ServiceLocator().setUpLocator();
  // DioConfig.setupDio();
  runApp(const MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MyHomePage(title: 'Khalti Test App'),
      routes: [
        GoRoute(
          path: 'capital-market',
          name: 'capital-market',
          builder: (context, state) => CapitalMarketWrapper(
            userCredentials: HostAppCredentialModel(
              csId: 'XXX-XX',
              deviceId: 'XXXX',
              email: 'XXXXX',
              environment: HostAppEnvironment.dev, //HostAppEnvironment.dev,
              theme: HostAppTheme.system, //HostAppTheme.dark,HostAppTheme.light
              fcmToken: 'XXX',
              name: 'XXX',
              phoneNumber: 'XXX',
              token: '',
              font: 'DM Sans',
            ),
          ),
        ),
      ],
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: _router,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final int _counter = 0;

  void _openGlobalModule() {
    context.go('/capital-market');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('This is Khalti app'),
            SizedBox(height: 50),
            ElevatedButton.icon(
              onPressed: _openGlobalModule,
              icon: const Icon(Icons.rocket_launch),
              label: const Text('Open Capital Market Section'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

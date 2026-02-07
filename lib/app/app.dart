import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/auth_service.dart';
import '../services/push_service.dart';
import 'shell_page.dart';

class AppColors {
  static const Color red = Color(0xFFF92F39);
  static const Color blue = Color(0xFF18206F);
  static const Color yellow = Color(0xFFD8B61C);
  static const Color dark = Color(0xFF01161E);
  static const Color cyan = Color(0xFF2AB7CA);
  static const Color light = Color(0xFFDCE0D9);
  static const Color lightYellow = Color(0xFFF3E37C);
}

class ECApp extends StatefulWidget {
  const ECApp({super.key});

  @override
  State<ECApp> createState() => _ECAppState();
}

class _ECAppState extends State<ECApp> {
  final _auth = AuthService();
  final _push = PushService();

  bool _ready = false;
  bool _askedNotificationsThisRun = false;

  // Se quiser exibir mensagem amigável no boot (sem travar):
  String? _startupWarn;

  @override
  void initState() {
    super.initState();
    _boot();
  }

  Future<void> _maybePromptEnableNotifications() async {
    if (_askedNotificationsThisRun) return;
    _askedNotificationsThisRun = true;

    // Só Android/iOS
    if (!(Platform.isAndroid || Platform.isIOS)) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final lastMillis = prefs.getInt('last_notification_prompt_at') ?? 0;

      final now = DateTime.now();
      if (lastMillis != 0) {
        final last = DateTime.fromMillisecondsSinceEpoch(lastMillis);
        if (now.difference(last).inDays < 7) return; // throttle 7 dias
      }

      final status = await Permission.notification.status;
      if (status.isGranted) return;
      if (!mounted) return;

      final enable = await showDialog<bool>(
        context: context,
        barrierDismissible: true,
        builder: (ctx) => AlertDialog(
          title: const Text('Ativar notificações?'),
          content: const Text(
            'Ative as notificações para receber avisos importantes e mensagens na Inbox.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Agora não'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Ativar'),
            ),
          ],
        ),
      );

      // Marca que já perguntou (mesmo se "Agora não")
      await prefs.setInt('last_notification_prompt_at', now.millisecondsSinceEpoch);

      if (enable != true) return;

      final result = await Permission.notification.request();

      if (!result.isGranted) {
        // Se negou/permanente, abre configurações do app
        await openAppSettings();
      }
    } catch (_) {
      // Falha silenciosa: não pode travar o app
    }
  }

  Future<void> _boot() async {
    String? warn;

    try {
      // 1) Auth: tenta, mas não pode travar o app offline
      await _auth.ensureSignedIn().timeout(const Duration(seconds: 6));
    } catch (e) {
      // Guarda aviso (opcional) e segue.
      warn = 'Inicialização offline (login/servidor indisponível).';
    }

    try {
      // 2) Push: tenta, mas não pode travar o app offline
      await _push
          .init(
        onTapUrl: (url) async {
          // A ação de abrir URL fica dentro do PushService
        },
      )
          .timeout(const Duration(seconds: 6));
    } catch (e) {
      // Se auth já falhou, mantém warn; se não, cria um
      warn ??= 'Notificações indisponíveis (sem internet).';
    }

    // 3) O app SEMPRE fica pronto
    if (!mounted) return;

    setState(() {
      _startupWarn = warn;
      _ready = true;
    });

    // Só depois do app estar pronto (melhor UX do que durante BootScreen)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _maybePromptEnableNotifications();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = const ColorScheme(
      brightness: Brightness.light, // se quiser tudo dark, ajustamos depois
      primary: AppColors.blue,
      onPrimary: Colors.white,
      secondary: AppColors.cyan,
      onSecondary: AppColors.dark,
      error: AppColors.red,
      onError: Colors.white,
      surface: AppColors.light,
      onSurface: AppColors.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Engenharia & Cia',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: AppColors.light,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: !_ready ? _BootScreen(warn: _startupWarn) : const ShellPage(),
    );
  }
}

class _BootScreen extends StatelessWidget {
  const _BootScreen({this.warn});

  final String? warn;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 14),
              Text(
                warn == null ? 'Inicializando…' : warn!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'Bem vindo(a), o aplicativo Calculadora Engenharia & Cia está carregando.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}






// import 'package:flutter/material.dart';
// import '../services/auth_service.dart';
// import '../services/push_service.dart';
// import 'shell_page.dart';
//
// import 'dart:async';
//
//
// class AppColors {
//   static const Color red = Color(0xFFF92F39);
//   static const Color blue = Color(0xFF18206F);
//   static const Color yellow = Color(0xFFD8B61C);
//   static const Color dark = Color(0xFF01161E);
//   static const Color cyan = Color(0xFF2AB7CA);
//   static const Color light = Color(0xFFDCE0D9);
//   static const Color lightYellow = Color(0xFFF3E37C);
// }
//
//
// class ECApp extends StatefulWidget {
//   const ECApp({super.key});
//
//   @override
//   State<ECApp> createState() => _ECAppState();
// }
//
// class _ECAppState extends State<ECApp> {
//   final _auth = AuthService();
//   final _push = PushService();
//
//   bool _ready = false;
//
//   // Se quiser exibir mensagem amigável no boot (sem travar):
//   String? _startupWarn;
//
//   @override
//   void initState() {
//     super.initState();
//     _boot();
//   }
//
//   Future<void> _boot() async {
//     String? warn;
//
//     try {
//       // 1) Auth: tenta, mas não pode travar o app offline
//       await _auth.ensureSignedIn().timeout(const Duration(seconds: 6));
//     } catch (e) {
//       // Guarda aviso (opcional) e segue.
//       warn = 'Inicialização offline (login/servidor indisponível).';
//     }
//
//     try {
//       // 2) Push: tenta, mas não pode travar o app offline
//       await _push
//           .init(
//         onTapUrl: (url) async {
//           // A ação de abrir URL fica dentro do PushService (como você comentou)
//         },
//       )
//           .timeout(const Duration(seconds: 6));
//     } catch (e) {
//       // Se auth já falhou, mantém warn; se não, cria um
//       warn ??= 'Notificações indisponíveis (sem internet).';
//     }
//
//     // 3) O app SEMPRE fica pronto
//     if (!mounted) return;
//     setState(() {
//       _startupWarn = warn;
//       _ready = true;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final scheme = const ColorScheme(
//       brightness: Brightness.light, // (se você quiser tudo dark, eu ajusto depois)
//       primary: AppColors.blue,
//       onPrimary: Colors.white,
//       secondary: AppColors.cyan,
//       onSecondary: AppColors.dark,
//       error: AppColors.red,
//       onError: Colors.white,
//       surface: AppColors.light,
//       onSurface: AppColors.dark,
//     );
//
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Engenharia & Cia',
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: scheme,
//         scaffoldBackgroundColor: AppColors.light,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: AppColors.blue,
//           foregroundColor: Colors.white,
//           centerTitle: true,
//         ),
//       ),
//       home: !_ready
//           ? _BootScreen(warn: _startupWarn)
//           : const ShellPage(),
//     );
//   }
// }
//
// class _BootScreen extends StatelessWidget {
//   const _BootScreen({this.warn});
//
//   final String? warn;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(18),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const CircularProgressIndicator(),
//               const SizedBox(height: 14),
//               Text(
//                 warn == null ? 'Inicializando…' : warn!,
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Bem vindo(a), o aplicativo Calculadora Engenharia & Cia está carregando.',
//                 textAlign: TextAlign.center,
//                 style: Theme.of(context).textTheme.bodySmall,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//

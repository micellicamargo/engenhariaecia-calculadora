import 'package:flutter/material.dart';

import '../features/flow_calculator/flow_calculator_page.dart';
import '../features/inbox/inbox_page.dart';
import '../features/aulas_gratis/aulas_gratis_page.dart';
import '../services/auth_service.dart';
import '../services/inbox_service.dart';
import '../services/inbox_badge_service.dart';
import 'app.dart';

class ShellPage extends StatefulWidget {
  const ShellPage({super.key});

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int _index = 0;

  final _pages = const [
    FlowCalculatorPage(),
    AulasGratisPage(),
    InboxPage(),
  ];

  final _auth = AuthService();
  late final InboxService _inbox;

  final _badge = InboxBadgeService();

  @override
  void initState() {
    super.initState();
    _inbox = InboxService(auth: _auth);
    _auth.ensureSignedIn(); // garante uid para reads
    _badge.init();          // inicializa badge no launcher (se suportado)
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _badgeIcon({
    required IconData icon,
    required int unreadCount,
    bool dotOnly = false,
  }) {
    if (unreadCount <= 0) return Icon(icon);

    final text = unreadCount > 99 ? '99+' : '$unreadCount';

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Icon(icon),
        Positioned(
          right: -6,
          top: -6,
          child: Container(
            padding: dotOnly
                ? const EdgeInsets.all(5)
                : const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.red,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: Colors.white, width: 1.5),
            ),
            constraints: dotOnly ? null : const BoxConstraints(minWidth: 18),
            child: dotOnly
                ? const SizedBox.shrink()
                : Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final titles = const ['Calculadora', 'Aulas Grátis', 'Mensagens'];

    return Scaffold(
      appBar: AppBar(title: Text('Engenharia & Cia • ${titles[_index]}')),
      body: SafeArea(child: _pages[_index]),
      bottomNavigationBar: StreamBuilder<int>(
        stream: _inbox.streamUnreadCount(),
        initialData: 0,
        builder: (context, snap) {
          final unread = snap.data ?? 0;

          // Atualiza a “bolinha”/badge do ícone do app (launcher), se suportado
          _badge.updateUnreadDot(unread);

          return NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            indicatorColor: AppColors.cyan.withValues(alpha: 0.25),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.calculate_outlined),
                selectedIcon: Icon(Icons.calculate),
                label: 'Cálculos',
              ),
              const NavigationDestination(
                icon: Icon(Icons.play_circle_outline),
                selectedIcon: Icon(Icons.play_circle),
                label: 'Cursos Online\nAulas Grátis',
              ),
              NavigationDestination(
                // Se quiser só a bolinha, troque dotOnly: true
                icon: _badgeIcon(
                  icon: Icons.inbox_outlined,
                  unreadCount: unread,
                  dotOnly: true,
                ),
                selectedIcon: _badgeIcon(
                  icon: Icons.inbox,
                  unreadCount: unread,
                  dotOnly: true,
                ),
                label: 'Mensagens',
              ),
            ],
          );
        },
      ),
    );
  }
}



// import 'package:flutter/material.dart';
//
// import '../features/flow_calculator/flow_calculator_page.dart';
// import '../features/inbox/inbox_page.dart';
// import '../features/aulas_gratis/aulas_gratis_page.dart'; // <-- crie/ajuste este import
// import '../services/auth_service.dart';
// import '../services/inbox_service.dart';
// import 'app.dart';
//
// class ShellPage extends StatefulWidget {
//   const ShellPage({super.key});
//
//   @override
//   State<ShellPage> createState() => _ShellPageState();
// }
//
// class _ShellPageState extends State<ShellPage> {
//   int _index = 0;
//
//   final _pages = const [
//     FlowCalculatorPage(),
//     AulasGratisPage(),
//     InboxPage(),
//   ];
//
//   // ✅ serviço para badge
//   final _auth = AuthService();
//   late final InboxService _inbox;
//
//   @override
//   void initState() {
//     super.initState();
//     _inbox = InboxService(auth: _auth);
//     _auth.ensureSignedIn(); // garante uid para reads
//   }
//
//   Widget _badgeIcon({
//     required IconData icon,
//     required int unreadCount,
//   }) {
//     if (unreadCount <= 0) return Icon(icon);
//
//     final text = unreadCount > 99 ? '99+' : '$unreadCount';
//
//     return Stack(
//       clipBehavior: Clip.none,
//       children: [
//         Icon(icon),
//         Positioned(
//           right: -8,
//           top: -6,
//           child: Container(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//             decoration: BoxDecoration(
//               color: AppColors.red,
//               borderRadius: BorderRadius.circular(999),
//               border: Border.all(color: Colors.white, width: 1.5),
//             ),
//             constraints: const BoxConstraints(minWidth: 18),
//             child: Text(
//               text,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 11,
//                 fontWeight: FontWeight.w900,
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final titles = const ['Calculadora', 'Aulas Grátis', 'Mensagens'];
//
//     return Scaffold(
//       appBar: AppBar(title: Text('Engenharia & Cia • ${titles[_index]}')),
//       body: SafeArea(child: _pages[_index]),
//       bottomNavigationBar: StreamBuilder<int>(
//         stream: _inbox.streamUnreadCount(),
//         initialData: 0,
//         builder: (context, snap) {
//           final unread = snap.data ?? 0;
//
//
//           return NavigationBar(
//             selectedIndex: _index,
//             onDestinationSelected: (i) => setState(() => _index = i),
//             indicatorColor: AppColors.cyan.withValues(alpha: 0.25),
//             destinations: [
//               const NavigationDestination(
//                 icon: Icon(Icons.calculate_outlined),
//                 selectedIcon: Icon(Icons.calculate),
//                 label: 'Cálculos',
//               ),
//               const NavigationDestination(
//                 icon: Icon(Icons.play_circle_outline),
//                 selectedIcon: Icon(Icons.play_circle),
//                 label: 'Aulas Grátis',
//               ),
//               NavigationDestination(
//                 icon: _badgeIcon(
//                   icon: Icons.inbox_outlined,
//                   unreadCount: unread,
//                 ),
//                 selectedIcon: _badgeIcon(
//                   icon: Icons.inbox,
//                   unreadCount: unread,
//                 ),
//                 label: 'Mensagens',
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

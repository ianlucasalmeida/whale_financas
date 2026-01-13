import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

// Importação das suas telas
import 'screens/dashboard_screen.dart';
import 'screens/investment_planner_screen.dart';
import 'screens/wallet_screen.dart';
import 'providers/app_provider.dart';

void main() {
  runApp(
    // O ChangeNotifierProvider permite que as telas acessem dados reais da API e do banco
    ChangeNotifierProvider(
      create: (_) => AppProvider(),
      child: const WhaleFinancasApp(),
    ),
  );
}

class WhaleFinancasApp extends StatelessWidget {
  const WhaleFinancasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whale Finanças',
      debugShowCheckedModeBanner: false,
      // Design de alta densidade estilo Terminal Bloomberg
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.amber,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.amber, 
            fontWeight: FontWeight.bold, 
            fontSize: 18,
            letterSpacing: 1.2
          ),
        ),
        textTheme: GoogleFonts.robotoMonoTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: Colors.amber,
          secondary: Colors.greenAccent,
        ),
      ),
      home: const MainRouter(),
    );
  }
}

class MainRouter extends StatefulWidget {
  const MainRouter({super.key});
  @override
  State<MainRouter> createState() => _MainRouterState();
}

class _MainRouterState extends State<MainRouter> {
  int _currentIndex = 0;

  // Lista de telas principais da Dock
  final List<Widget> _screens = [
    const DashboardScreen(),
    const InvestmentPlannerScreen(),
    const WalletScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Drawer (Sidebar) para Configurações e Favoritos conforme solicitado
      drawer: const WhaleSidebar(),
      
      body: _screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF0A0A0A),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white24,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
        unselectedLabelStyle: const TextStyle(fontSize: 10),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.barChart2), 
            label: "MERCADO"
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.trendingUp), 
            label: "EVOLUÇÃO"
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.wallet), 
            label: "CARTEIRA"
          ),
        ],
      ),
    );
  }
}

// --- Componente da Sidebar (Drawer) ---
class WhaleSidebar extends StatelessWidget {
  const WhaleSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF050505),
      child: Column(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.white10))),
            child: Center(
              child: Icon(LucideIcons.anchor, size: 50, color: Colors.amber),
            ),
          ),
          ListTile(
            leading: const Icon(LucideIcons.star, color: Colors.amber),
            title: const Text("FAVORITOS"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(LucideIcons.settings, color: Colors.white60),
            title: const Text("CONFIGURAÇÕES"),
            onTap: () {},
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text("WHALE TERMINAL v1.0", style: TextStyle(color: Colors.white24, fontSize: 10)),
          ),
        ],
      ),
    );
  }
}
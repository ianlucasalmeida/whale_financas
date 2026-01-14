import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

// Importação das suas telas e do motor do app
import 'screens/dashboard_screen.dart';
import 'screens/investment_planner_screen.dart';
import 'screens/wallet_screen.dart';
import 'screens/calculator_hub_screen.dart'; // Nova Tela de Hub de Calculadoras
import 'providers/app_provider.dart';

void main() {
  runApp(
    // Provedor global para gerenciar dados reais de Câmbio, Notícias e Carteira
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
      // Design Terminal Bloomberg: Alto contraste, Roboto Mono e tons de Âmbar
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
            fontSize: 16,
            letterSpacing: 1.5
          ),
        ),
        textTheme: GoogleFonts.robotoMonoTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: Colors.amber,
          secondary: Colors.greenAccent,
          surface: Color(0xFF0A0A0A),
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

  // Lista de telas principais da Dock (Bottom Navigation)
  final List<Widget> _screens = [
    const DashboardScreen(),         // MERCADO (Preços e Notícias)
    const InvestmentPlannerScreen(), // EVOLUÇÃO (Metas e Gráficos Reais)
    const CalculatorHubScreen(),     // CALC (Negociação, Tesouro e CDB)
    const WalletScreen(),            // CARTEIRA (Ativos Salvos)
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menu lateral para acesso a Favoritos e Configurações
      drawer: const WhaleSidebar(),
      
      body: _screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: const Color(0xFF080808),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white24,
        type: BottomNavigationBarType.fixed, // Necessário para 4+ itens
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
            icon: Icon(LucideIcons.calculator), 
            label: "CALC"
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.anchor, size: 50, color: Colors.amber),
                  SizedBox(height: 10),
                  Text("WHALE TERMINAL", style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          ListTile(
            leading: const Icon(LucideIcons.star, color: Colors.amber, size: 20),
            title: const Text("FAVORITOS", style: TextStyle(fontSize: 13)),
            onTap: () {
              // Navegar para tela de favoritos (opcional)
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(LucideIcons.settings, color: Colors.white60, size: 20),
            title: const Text("CONFIGURAÇÕES", style: TextStyle(fontSize: 13)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          const Spacer(),
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              children: [
                Divider(color: Colors.white10),
                SizedBox(height: 10),
                Text("v1.0.0 - FEDORA BUILD", style: TextStyle(color: Colors.white10, fontSize: 9)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
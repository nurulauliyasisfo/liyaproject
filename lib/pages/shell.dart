import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../theme/app_colors.dart';
import 'home_page.dart';
import 'cart_page.dart';
import 'about_page.dart';
import 'contact_page.dart';

// Kerangka halaman: app bar di atas, navbar SELALU di bawah
class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int idx = 0;

  static const labels = ['Home', 'Keranjang', 'About', 'Contact'];
  static const icons = [
    Icons.home_outlined,
    Icons.shopping_bag_outlined,
    Icons.info_outline,
    Icons.mail_outline,
  ];
  static const activeIcons = [
    Icons.home,
    Icons.shopping_bag,
    Icons.info,
    Icons.mail,
  ];

  Widget get page {
    switch (idx) {
      case 1:
        return const CartPage();
      case 2:
        return const AboutPage();
      case 3:
        return const ContactPage();
      default:
        return const HomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [kBgTop, kBgBottom],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Row(children: [
            Icon(Icons.terrain),
            SizedBox(width: 8),
            Text('GunungRent',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ]),
        ),
        body: page,
        bottomNavigationBar: ListenableBuilder(
          listenable: cart,
          builder: (_, __) => Container(
            color: kBar,
            child: SafeArea(
              top: false,
              // Di layar lebar, navbar dibatasi lebarnya supaya tidak terlalu melebar
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: NavigationBar(
                    selectedIndex: idx,
                    onDestinationSelected: (i) => setState(() => idx = i),
                    destinations: List.generate(4, (i) {
                      Widget icon = Icon(icons[i]);
                      Widget selected = Icon(activeIcons[i]);
                      if (i == 1 && cart.count > 0) {
                        icon = Badge(
                            label: Text('${cart.count}'), child: icon);
                        selected = Badge(
                            label: Text('${cart.count}'), child: selected);
                      }
                      return NavigationDestination(
                        icon: icon,
                        selectedIcon: selected,
                        label: labels[i],
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
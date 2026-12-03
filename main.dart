import 'package:flutter/material.dart';

void main() => runApp(const EmarqentoApp());

class EmarqentoApp extends StatelessWidget {
  const EmarqentoApp({super.key});
  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF081A35);
    const cyan = Color(0xFF63CAFF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-MARQENTO',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: cyan), useMaterial3: true),
      home: const MarketplaceHome(),
    );
  }
}

class MarketplaceHome extends StatelessWidget {
  const MarketplaceHome({super.key});
  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF081A35);
    return Scaffold(
      appBar: AppBar(backgroundColor: navy, foregroundColor: Colors.white,
        title: const Text('E-MARQENTO', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1))),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Container(padding: const EdgeInsets.all(24), decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [navy, Color(0xFF174477)]),
          borderRadius: BorderRadius.circular(20)),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('GLOBAL MARKETPLACE', style: TextStyle(color: Color(0xFF63CAFF), fontWeight: FontWeight.bold, letterSpacing: 2)),
            SizedBox(height: 15),
            Text('Your world.\\nOne marketplace.', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900)),
            SizedBox(height: 10),
            Text('Discover products and seller storefronts in one place.', style: TextStyle(color: Colors.white70)),
          ])),
        const SizedBox(height: 25),
        const Text('Explore categories', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Wrap(spacing: 10, runSpacing: 10, children: [
          _Category(icon: '🎧', name: 'Electronics'),
          _Category(icon: '👟', name: 'Fashion'),
          _Category(icon: '🏠', name: 'Home'),
          _Category(icon: '✨', name: 'More'),
        ]),
        const SizedBox(height: 25),
        const Card(child: ListTile(leading: Icon(Icons.storefront), title: Text('Become a seller'), subtitle: Text('Seller registration will be connected to the backend.'))),
        const Card(child: ListTile(leading: Icon(Icons.download), title: Text('App updates'), subtitle: Text('Official store download links will be added after publication.'))),
        const SizedBox(height: 12),
        const Text('Development preview only. No real checkout or payments are enabled.', style: TextStyle(color: Colors.grey, fontSize: 12)),
      ]),
    );
  }
}

class _Category extends StatelessWidget {
  final String icon;
  final String name;
  const _Category({required this.icon, required this.name});
  @override
  Widget build(BuildContext context) => Chip(avatar: Text(icon), label: Text(name), padding: const EdgeInsets.all(10));
}

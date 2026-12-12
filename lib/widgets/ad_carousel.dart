import 'dart:async';
import 'package:flutter/material.dart';
import '../models/ad.dart';
import '../utils/helpers.dart';

class AdCarousel extends StatefulWidget {
  final double height;
  const AdCarousel({super.key, required this.height});

  @override
  State<AdCarousel> createState() => _AdCarouselState();
}

class _AdCarouselState extends State<AdCarousel> {
  final _controller = PageController();
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    // Geser otomatis tiap 4 detik
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controller.hasClients) return;
      _controller.animateToPage((_index + 1) % ads.length,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOut);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return SizedBox(
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: ads.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                final ad = ads[i];
                return Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: ad.colors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white24,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text('IKLAN',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      letterSpacing: 1.5)),
                            ),
                            const SizedBox(height: 10),
                            Text(ad.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: wide ? 28 : 18)),
                            const SizedBox(height: 6),
                            Text(ad.subtitle,
                                style:
                                    const TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ),
                      Icon(ad.icon,
                          size: wide ? 120 : 64, color: Colors.white38),
                    ],
                  ),
                );
              },
            ),
            // Titik-titik indikator
            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  ads.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: _index == i ? 20 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _index == i ? Colors.white : Colors.white54,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
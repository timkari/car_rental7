// lib/features/cars/screens/cars_gallery_screen.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CarsGalleryScreen extends StatefulWidget {
  const CarsGalleryScreen({super.key});

  @override
  State<CarsGalleryScreen> createState() => _CarsGalleryScreenState();
}

class _CarsGalleryScreenState extends State<CarsGalleryScreen> {
  static const _locksBase = [11, 12, 13, 14, 15, 16, 17, 18, 19];
  static const _w = 320, _h = 240;

  static int _shift = 0;
  late List<String> _urls;

  @override
  void initState() {
    super.initState();
    _buildUrls();
  }

  void _buildUrls() {
    _urls = List.generate(
      _locksBase.length,
          (i) => 'https://loremflickr.com/$_w/$_h/car?lock=${_locksBase[i] + _shift}',
    );
  }

  void _reloadImages() {
    _shift = (_shift + 10) % 100;
    _buildUrls();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Галерея автомобилей')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: _reloadImages,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Обновить изображения'),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  itemCount: _urls.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) {
                    final url = _urls[index];
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: CachedNetworkImage(
                        imageUrl: url,
                        fit: BoxFit.cover,
                        placeholder: (c, _) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        errorWidget: (c, __, ___) => const ColoredBox(
                          color: Colors.black12,
                          child: Center(child: Icon(Icons.wifi_off, size: 28)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
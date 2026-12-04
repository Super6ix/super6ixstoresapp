import 'package:flutter/material.dart';
import 'widgets.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _thumb = 0;
  String _size = 'S';
  int _color = 0;
  bool _liked = false;

  final _sizes = const ['S', 'M', 'L', 'XL'];
  final _colors = const [Colors.grey, Colors.black, Color(0xFF1B1464)];

  Widget _circleButton(IconData icon, VoidCallback onTap, {Color? color}) =>
      GestureDetector(
        onTap: onTap,
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(icon, color: color ?? Colors.black87),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      const ImagePlaceholder(height: 380, radius: 0),
                      Positioned(
                        top: MediaQuery.of(context).padding.top + 8,
                        left: 16,
                        child: _circleButton(
                          Icons.chevron_left,
                          () => Navigator.maybePop(context),
                        ),
                      ),
                      Positioned(
                        top: MediaQuery.of(context).padding.top + 8,
                        right: 16,
                        child: _circleButton(
                          _liked ? Icons.favorite : Icons.favorite_border,
                          () => setState(() => _liked = !_liked),
                          color: _liked ? Colors.red : null,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  SizedBox(
                    height: 64,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: 5,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => GestureDetector(
                        onTap: () => setState(() => _thumb = i),
                        child: Container(
                          width: 56,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: i == _thumb ? kNavy : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: const ImagePlaceholder(radius: 6),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Super6ix Signature',
                          style: TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Modern Grey Slim-Fit Blazer',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: const [
                            Text(
                              '₦35,000',
                              style: TextStyle(
                                color: kOrange,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              '₦45,000',
                              style: TextStyle(
                                color: Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 18),
                            SizedBox(width: 4),
                            Text(
                              '4.8',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text('(120 reviews)'),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Size Selector',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: _sizes.map((s) {
                            final sel = s == _size;
                            return GestureDetector(
                              onTap: () => setState(() => _size = s),
                              child: Container(
                                width: 40,
                                height: 40,
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: sel ? kNavy : Colors.white,
                                  border: Border.all(color: kNavy),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  s,
                                  style: TextStyle(
                                    color: sel ? Colors.white : kNavy,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Color Selector',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(_colors.length, (i) {
                            return GestureDetector(
                              onTap: () => setState(() => _color = i),
                              child: Container(
                                width: 40,
                                height: 40,
                                margin: const EdgeInsets.only(right: 10),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _colors[i],
                                  border: Border.all(
                                    color: i == _color
                                        ? kOrange
                                        : Colors.transparent,
                                    width: 3,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Only 5 left!',
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(.1), blurRadius: 10),
              ],
            ),
            child: Row(
              children: [
                const Text(
                  '₦35,000',
                  style: TextStyle(
                    color: kNavy,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: PrimaryButton(
                    label: 'ADD TO CART',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added: size $_size')),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

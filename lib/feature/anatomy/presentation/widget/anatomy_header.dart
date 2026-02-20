import 'package:flutter/material.dart';

class AnatomyHeader extends StatelessWidget implements PreferredSizeWidget {
  const AnatomyHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A2E),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(
              Icons.health_and_safety_outlined,
              color: Color(0xFF4ECDC4),
              size: 28,
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'آناتومی بدن انسان',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textDirection: TextDirection.rtl,
                  ),
                  Text(
                    'Human Body Anatomy',
                    style: TextStyle(
                      color: Color(0xFF4ECDC4),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Reset zoom button
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.zoom_out_map, color: Colors.white70),
              tooltip: 'Reset zoom',
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  Size get preferredSize => Size(double.infinity, 80);
}

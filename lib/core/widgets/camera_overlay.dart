import 'package:flutter/material.dart';

class CameraOverlay extends StatelessWidget {
  final bool isScanning;
  final bool isFaceDetected;

  const CameraOverlay({
    Key? key,
    required this.isScanning,
    required this.isFaceDetected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Dashed border
        Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).primaryColor,
              width: 2,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        // Corner guides
        ..._buildCornerGuides(context),

        // Scanning animation
        if (isScanning && !isFaceDetected)
          _buildScanningAnimation(context),
      ],
    );
  }

  List<Widget> _buildCornerGuides(BuildContext context) {
    final color = Theme.of(context).primaryColor;
    const guideSize = 24.0;
    const thickness = 3.0;

    return [
      // Top left
      Positioned(
        top: 16,
        left: 16,
        child: _buildCornerGuide(color, thickness, isTopLeft: true),
      ),
      // Top right
      Positioned(
        top: 16,
        right: 16,
        child: _buildCornerGuide(color, thickness, isTopRight: true),
      ),
      // Bottom left
      Positioned(
        bottom: 16,
        left: 16,
        child: _buildCornerGuide(color, thickness, isBottomLeft: true),
      ),
      // Bottom right
      Positioned(
        bottom: 16,
        right: 16,
        child: _buildCornerGuide(color, thickness, isBottomRight: true),
      ),
    ];
  }

  Widget _buildCornerGuide(
    Color color,
    double thickness, {
    bool isTopLeft = false,
    bool isTopRight = false,
    bool isBottomLeft = false,
    bool isBottomRight = false,
  }) {
    return SizedBox(
      width: 24,
      height: 24,
      child: CustomPaint(
        painter: CornerGuidePainter(
          color: color,
          thickness: thickness,
          isTopLeft: isTopLeft,
          isTopRight: isTopRight,
          isBottomLeft: isBottomLeft,
          isBottomRight: isBottomRight,
        ),
      ),
    );
  }

  Widget _buildScanningAnimation(BuildContext context) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 1500),
      top: 0,
      left: 0,
      right: 0,
      height: 2,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.transparent,
              Theme.of(context).primaryColor.withOpacity(0.3),
              Colors.transparent,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
      ),
    );
  }
}

class CornerGuidePainter extends CustomPainter {
  final Color color;
  final double thickness;
  final bool isTopLeft;
  final bool isTopRight;
  final bool isBottomLeft;
  final bool isBottomRight;

  CornerGuidePainter({
    required this.color,
    required this.thickness,
    this.isTopLeft = false,
    this.isTopRight = false,
    this.isBottomLeft = false,
    this.isBottomRight = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness;

    if (isTopLeft) {
      canvas.drawPath(
        Path()
          ..moveTo(0, size.height / 3)
          ..lineTo(0, 0)
          ..lineTo(size.width / 3, 0),
        paint,
      );
    } else if (isTopRight) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * 2 / 3, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, size.height / 3),
        paint,
      );
    } else if (isBottomLeft) {
      canvas.drawPath(
        Path()
          ..moveTo(0, size.height * 2 / 3)
          ..lineTo(0, size.height)
          ..lineTo(size.width / 3, size.height),
        paint,
      );
    } else if (isBottomRight) {
      canvas.drawPath(
        Path()
          ..moveTo(size.width * 2 / 3, size.height)
          ..lineTo(size.width, size.height)
          ..lineTo(size.width, size.height * 2 / 3),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CornerGuidePainter oldDelegate) => false;
}

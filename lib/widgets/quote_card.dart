import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/quote.dart';

class QuoteCard extends StatelessWidget {
  final Quote quote;
  final bool isLoading;

  const QuoteCard({super.key, required this.quote, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1A1A2E).withOpacity(0.08),
            blurRadius: 40,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: isLoading
            ? _buildSkeleton()
            : _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Big opening quote mark
        Text(
          '\u201C',
          style: GoogleFonts.playfairDisplay(
            fontSize: 80,
            color: const Color(0xFF6C63FF),
            height: 0.8,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          quote.text,
          style: GoogleFonts.playfairDisplay(
            fontSize: 22,
            height: 1.6,
            color: const Color(0xFF1A1A2E),
            fontStyle: FontStyle.italic,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.05, end: 0),
        const SizedBox(height: 28),
        Row(
          children: [
            Container(
              width: 32,
              height: 2,
              color: const Color(0xFF6C63FF),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                quote.author,
                style: GoogleFonts.dmSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6C63FF),
                  letterSpacing: 0.5,
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 150.ms),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSkeleton() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _skeletonBox(height: 60, width: 60, radius: 8),
        const SizedBox(height: 16),
        _skeletonBox(height: 18),
        const SizedBox(height: 8),
        _skeletonBox(height: 18),
        const SizedBox(height: 8),
        _skeletonBox(height: 18, width: 200),
        const SizedBox(height: 32),
        Row(
          children: [
            _skeletonBox(height: 2, width: 32),
            const SizedBox(width: 12),
            _skeletonBox(height: 14, width: 120),
          ],
        ),
      ],
    );
  }

  Widget _skeletonBox({double height = 16, double? width, double radius = 6}) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(radius),
      ),
    )
        .animate(onPlay: (c) => c.repeat())
        .shimmer(duration: 1200.ms, color: Colors.grey.shade100);
  }
}

// lib/features/seller/presentation/pages/review_page.dart

import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class ReviewPage extends StatelessWidget {
  const ReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = [
      _Review(name: 'Mohamed Ahmed', text: 'Fast delivery, great service! Very professional.', rating: 5),
      _Review(name: 'Sara Ali', text: 'Good communication and delivered on time.', rating: 4),
      _Review(name: 'Khaled Samir', text: 'The package was handled with care, will use again.', rating: 5),
      _Review(name: 'Nour Hassan', text: 'Decent service, could be faster.', rating: 3),
      _Review(name: 'Adel Karim', text: 'Excellent work, arrived before schedule!', rating: 5),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Reviews',
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 24),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: reviews.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final review = reviews[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: AppColors.background,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: AppColors.primary, size: 30),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.name,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: List.generate(5, (i) => Icon(
                          Icons.star,
                          color: i < review.rating ? AppColors.gold : AppColors.white.withOpacity(0.3),
                          size: 16,
                        )),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        review.text,
                        style: TextStyle(color: AppColors.white.withOpacity(0.85), fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Review {
  final String name;
  final String text;
  final int rating;
  const _Review({required this.name, required this.text, required this.rating});
}

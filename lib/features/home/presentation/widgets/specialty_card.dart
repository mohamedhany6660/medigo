import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:medigo/features/home/data/models/specialty_model.dart';

class SpecialtyCard extends StatelessWidget {
  final SpecialtyModel specialty;

  const SpecialtyCard({super.key, required this.specialty});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Column(
      children: [
        Container(
          width: size.width * 0.16,
          height: size.width * 0.16,
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
          ),
          padding: const EdgeInsets.all(12),
          child:
              specialty.image.endsWith('.svg')
                  ? SvgPicture.asset(specialty.image)
                  : Image.asset(specialty.image),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: size.width * 0.18,
          child: Text(
            specialty.title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

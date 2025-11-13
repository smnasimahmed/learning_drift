import 'package:flutter/material.dart';

class PostLoader extends StatelessWidget {
  const PostLoader({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Post header (author name + label)
        Container(
          height: 18,
          width: 140,
          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
        ),
        const SizedBox(height: 8),
        Container(
          height: 14,
          width: 80,
          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
        ),
        const SizedBox(height: 25),

        // Post content block
        Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
        ),
        const SizedBox(height: 25),

        // Comment input box
        Container(
          height: 30,
          width: double.infinity,
          decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(8)),
        ),
        const SizedBox(height: 25),

        // Simulated comments list
        ...List.generate(3, (index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 14,
                  width: width * 0.7,
                  decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 12,
                  width: width * 0.5,
                  decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
                ),
                const SizedBox(height: 10),
                // Simulated reply
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    height: 12,
                    width: width * 0.4,
                    decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

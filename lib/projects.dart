import 'package:flutter/material.dart';

class ProjectsPage extends StatelessWidget {
  final List projects = [
    {
      "name": "Bridge Project",
      "desc": "A modern bridge connecting two main areas in the city with advanced engineering design.",
      "image": "assets/banner2.webp"
    },
    {
      "name": "Tower Construction",
      "desc": "A new tower with innovative architecture, combining sustainability and modern design.",
      "image": "assets/19.jpg"
    },
    {
      "name": "Road Expansion",
      "desc": "Expanding the main road to ease traffic congestion and improve infrastructure.",
      "image": "assets/10.jpeg"
    },
  ];

  ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: projects.length,
        itemBuilder: (context, index) {
          var item = projects[index];
          return Card(
            elevation: 6,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // صورة المشروع
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  child: Image.asset(
                    item["image"],
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // عنوان المشروع
                      Text(
                        item["name"],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // شرح مختصر (3 أسطر فقط)
                      Text(
                        item["desc"],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.justify,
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
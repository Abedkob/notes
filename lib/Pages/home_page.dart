import 'package:flutter/material.dart';
import '../models/category.dart';
import '../widgets/add_category_dialog.dart';
import '../widgets/change_cat_name.dart';
import 'agenda_manager_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Category> categories = [
    Category(
      name: 'Work',
      items: ['UI Audit Summary', 'Client Feedback Report'],
    ),
    Category(
      name: 'Personal',
      items: ['Trip Plan for August', 'Workout Routine'],
    ),
  ];

  final List<Color> categoryColors = [
    const Color(0xFF2DD4BF), // Teal
    const Color(0xFFDC2626), // Red
    const Color(0xFF7C3AED), // Purple
    const Color(0xFFEA580C), // Orange
    const Color(0xFF059669), // Green
  ];

  void _showAddCategoryDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddCategoryDialog(
          onCategoryAdded: (String categoryName) {
            setState(() {
              categories.add(Category(
                name: categoryName,
                items: [],
              ));
            });
          },
        );

      },

    );
  }

  void _showChangeCategoryNameDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return ChangeCatNameDialog(
          currentName: categories[index].name,
          onNameChanged: (String newName) {
            setState(() {
              categories[index] = Category(
                name: newName,
                items: categories[index].items,
                isExpanded: categories[index].isExpanded,
              );
            });
          },
        );
      },
    );
  }

  void _navigateToAgendaManager(Category category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AgendaManagerPage(category: category),
      ),
    );
  }

  void _openTwitter() {
    // Add your Twitter URL logic here
    print('Opening Twitter...');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const  Color(0xFF1F1F1F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Smart Agenda',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: _openTwitter,
                    icon: const Icon(
                      Icons.alternate_email,
                      color: Colors.white,
                      size: 36,
                    ),
                    padding: const EdgeInsets.all(12),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF374151),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  style: TextStyle(color: Colors.white, fontSize: 18),
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 18),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey, size: 24),
                    contentPadding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Categories Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _showAddCategoryDialog,
                    icon: const Icon(Icons.add, color: Colors.white, size: 24),
                    label: const Text(
                      'New',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF374151),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Categories List
              Expanded(
                child: ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final color = categoryColors[index % categoryColors.length];

                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Header
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                category.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () => _showChangeCategoryNameDialog(index),
                                icon: const Icon(
                                  Icons.more_horiz,
                                  color: Colors.white,
                                  size: 32,
                                ),
                                padding: const EdgeInsets.all(8),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Category Items
                          Text(
                            category.items.join(', '),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Bottom Row
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: ElevatedButton(
                                  onPressed: () {
                                    _navigateToAgendaManager(category);
                                    print('View Category: ${category.name}');
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black26,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    padding: const EdgeInsets.symmetric(vertical: 18),
                                  ),
                                  child: const Text(
                                    'View Category',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 16),

                              Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                  color: Colors.black26,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  onPressed: () {
                                    // Handle pin/unpin
                                    print('Pin/Unpin: ${category.name}');
                                  },
                                  icon: const Icon(
                                    Icons.push_pin_outlined,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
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
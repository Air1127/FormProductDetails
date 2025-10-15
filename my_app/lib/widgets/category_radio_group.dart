import 'package:flutter/material.dart';

class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onChanged;

  const CategoryRadioGroup({
    Key? key,
    required this.selectedCategory,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.category_rounded,
              size: 20,
              color: Colors.pink.shade600,
            ),
            const SizedBox(width: 8),
            Text(
              'Category',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.pink.shade700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.pink.shade200),
          ),
          child: Column(
            children: [
              _buildRadioOption(
                context,
                title: 'Electronics',
                value: 'Electronics',
                icon: Icons.electrical_services_rounded,
              ),
              Divider(
                height: 1,
                color: Colors.pink.shade100,
              ),
              _buildRadioOption(
                context,
                title: 'Furniture',
                value: 'Furniture',
                icon: Icons.chair_rounded,
              ),
              Divider(
                height: 1,
                color: Colors.pink.shade100,
              ),
              _buildRadioOption(
                context,
                title: 'Clothing',
                value: 'Clothing',
                icon: Icons.checkroom_rounded,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRadioOption(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
  }) {
    final isSelected = selectedCategory == value;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.pink.shade50 : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isSelected ? Colors.pink.shade200 : Colors.pink.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: isSelected ? Colors.pink.shade700 : Colors.pink.shade500,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.pink.shade700 : Colors.grey.shade700,
            ),
          ),
          const Spacer(),
          Radio<String>(
            value: value,
            groupValue: selectedCategory,
            onChanged: (value) => onChanged(value!),
            activeColor: Colors.pink.shade500,
          ),
        ],
      ),
    );
  }
}

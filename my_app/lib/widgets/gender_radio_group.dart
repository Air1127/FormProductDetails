import 'package:flutter/material.dart';

class GenderRadioGroup extends StatelessWidget {
  final String selectedGender;
  final Function(String) onChanged;

  const GenderRadioGroup({
    Key? key,
    required this.selectedGender,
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
              Icons.people_rounded,
              size: 20,
              color: Colors.pink.shade600,
            ),
            const SizedBox(width: 8),
            Text(
              'Gender',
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
                title: 'Male',
                value: 'Male',
                icon: Icons.male_rounded,
              ),
              Divider(
                height: 1,
                color: Colors.pink.shade100,
              ),
              _buildRadioOption(
                context,
                title: 'Female',
                value: 'Female',
                icon: Icons.female_rounded,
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
    final isSelected = selectedGender == value;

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
            groupValue: selectedGender,
            onChanged: (value) => onChanged(value!),
            activeColor: Colors.pink.shade500,
          ),
        ],
      ),
    );
  }
}

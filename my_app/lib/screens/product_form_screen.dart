import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';
import '../widgets/category_radio_group.dart';

class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _priceController = TextEditingController();
  String _selectedCategory = 'Electronics';

  @override
  void dispose() {
    _nameController.dispose();
    _serialController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final productData = ProductData.fromControllers(
        name: _nameController.text,
        serial: _serialController.text,
        price: _priceController.text,
        category: _selectedCategory,
      );
      ResultDialog.show(context, productData);
    }
  }

  String? _validateNotEmpty(String? value, String field) {
    if (value == null || value.isEmpty) return 'Please enter $field';
    return null;
  }

  String? _validatePrice(String? value) {
    if (value == null || value.isEmpty) return 'Please enter price';
    final num? price = num.tryParse(value);
    if (price == null || price <= 0) return 'Enter a valid positive price';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Registration'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFFF8F0F7),
              Colors.pink.shade50,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.shade200.withOpacity(0.3),
                      spreadRadius: 3,
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.pink.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.inventory_2_rounded,
                              color: Colors.pink.shade600,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Text(
                            'Product Details',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.pink.shade700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      CustomTextFormField(
                        controller: _nameController,
                        labelText: 'Product Name',
                        prefixIcon: Icons.shopping_bag,
                        validator: (v) => _validateNotEmpty(v, 'Product Name'),
                      ),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        controller: _serialController,
                        labelText: 'Serial Number',
                        prefixIcon: Icons.confirmation_number,
                        validator: (v) => _validateNotEmpty(v, 'Serial Number'),
                      ),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        controller: _priceController,
                        labelText: 'Price',
                        prefixIcon: Icons.price_check,
                        keyboardType: TextInputType.number,
                        validator: _validatePrice,
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.pink.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.pink.shade200),
                        ),
                        child: CategoryRadioGroup(
                          selectedCategory: _selectedCategory,
                          onChanged: (value) => setState(() {
                            _selectedCategory = value;
                          }),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.pink.shade300,
                              Colors.pink.shade400,
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.pink.shade200,
                              spreadRadius: 1,
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.inventory_rounded),
                              const SizedBox(width: 8),
                              const Text(
                                'Register Product',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

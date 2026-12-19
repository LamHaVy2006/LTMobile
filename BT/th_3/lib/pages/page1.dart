import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_controller.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final radiusController = TextEditingController(text: '50');
  String errorText = '';

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  void updateRadius() {
    double? value = double.tryParse(radiusController.text);

    if (value == null || value < 10 || value > 200) {
      setState(() {
        errorText = 'Bán kính phải từ 10 đến 200!';
      });
      return;
    }

    setState(() {
      errorText = '';
    });

    context.read<ContainerDimensionController>().updateRadius(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF5FA),
      appBar: AppBar(
        title: const Text('Quản lý kích thước'),
        backgroundColor: const Color(0xFF8E44AD),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Consumer<ContainerDimensionController>(
                builder: (context, controller, child) {
                  return Container(
                    width: controller.radius * 2,
                    height: controller.radius * 2,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE84393),
                      shape: BoxShape.circle,
                    ),
                  );
                },
              ),
              const SizedBox(height: 25),
              const Text(
                'Nhập bán kính hình tròn:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 250,
                child: TextField(
                  controller: radiusController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: const OutlineInputBorder(),
                    hintText: 'Từ 10 đến 200',
                    errorText: errorText.isEmpty ? null : errorText,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8E44AD),
                  foregroundColor: Colors.white,
                ),
                onPressed: updateRadius,
                child: const Text('Cập nhật kích thước'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE84393),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/second');
                },
                child: const Text('Đến trang 2'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

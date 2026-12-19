import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepOrange,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Ứng dụng của tôi'),
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
          bottom: const TabBar(
            labelColor: Colors.white,
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Ô tô'),
              Tab(icon: Icon(Icons.train), text: 'Tàu hỏa'),
              Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
            ],
          ),
        ),
        drawer: Drawer(
          child: ListView(
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: Colors.deepOrange),
                accountName: Text('Lâm Hà Vy'),
                accountEmail: Text('hvyy9120@gmail.com'),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/avatar.jpg'),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home),
                title: const Text('Trang chủ'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.mail),
                title: const Text('Hộp thư'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.people),
                title: const Text('Mạng xã hội'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Đăng ký'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const RegisterPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Center(child: Icon(Icons.directions_car, size: 120, color: Colors.deepOrange)),
            Center(child: Icon(Icons.train, size: 120, color: Colors.deepOrange)),
            Center(child: Icon(Icons.directions_bike, size: 120, color: Colors.deepOrange)),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          selectedItemColor: Colors.deepOrange,
          onTap: (value) => setState(() => index = value),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Camera'),
          ],
        ),
      ),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();
  final ho = TextEditingController();
  final ten = TextEditingController();
  final ngaySinh = TextEditingController();

  String gioiTinh = 'Nam';
  double tuoi = 18;

  Future<void> chonNgay() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime(2007),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (date != null) {
      setState(() {
        ngaySinh.text = '${date.day}/${date.month}/${date.year}';
      });
    }
  }

  void dangKy() {
    if (formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Đăng ký thành công'),
          content: Text(
            'Họ tên: ${ho.text} ${ten.text}\n'
                'Giới tính: $gioiTinh\n'
                'Tuổi: ${tuoi.round()}\n'
                'Ngày sinh: ${ngaySinh.text}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                formKey.currentState!.reset();
                ho.clear();
                ten.clear();
                ngaySinh.clear();
                setState(() {
                  gioiTinh = 'Nam';
                  tuoi = 18;
                });
              },
              child: const Text('Đóng'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    ho.dispose();
    ten.dispose();
    ngaySinh.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Đăng ký thông tin'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'THÔNG TIN CÁ NHÂN',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: ho,
                      decoration: const InputDecoration(
                        labelText: 'Họ',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                      v == null || v.trim().length <= 3
                          ? 'Nhập trên 3 ký tự'
                          : null,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: ten,
                      decoration: const InputDecoration(
                        labelText: 'Tên',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                      v == null || v.trim().length <= 3
                          ? 'Nhập trên 3 ký tự'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              const Text('Giới tính'),
              Row(
                children: [
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Nam'),
                      value: 'Nam',
                      groupValue: gioiTinh,
                      onChanged: (v) => setState(() => gioiTinh = v!),
                    ),
                  ),
                  Expanded(
                    child: RadioListTile<String>(
                      title: const Text('Nữ'),
                      value: 'Nữ',
                      groupValue: gioiTinh,
                      onChanged: (v) => setState(() => gioiTinh = v!),
                    ),
                  ),
                ],
              ),
              Text('Tuổi: ${tuoi.round()}'),
              Slider(
                value: tuoi,
                min: 0,
                max: 100,
                divisions: 100,
                onChanged: (v) => setState(() => tuoi = v),
              ),
              TextFormField(
                controller: ngaySinh,
                readOnly: true,
                onTap: chonNgay,
                decoration: const InputDecoration(
                  labelText: 'Ngày sinh',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_month),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? 'Chọn ngày sinh' : null,
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: dangKy,
                  child: const Text('ĐĂNG KÝ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

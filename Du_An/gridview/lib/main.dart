import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ImageGridPage(),
    );
  }
}

class ImageGridPage extends StatefulWidget {
  const ImageGridPage({super.key});

  @override
  State<ImageGridPage> createState() => _ImageGridPageState();
}

class _ImageGridPageState extends State<ImageGridPage> {
  // 1. Danh sách đường dẫn ảnh
  final List<String> imagePaths = [
    'assets/Mask Group-1.png',
    'assets/Mask Group-2.png',
    'assets/Mask Group-3.png',
    'assets/Mask Group-4.png',
    'assets/Mask Group-5.png',
    'assets/Mask Group-6.png',
  ];

  // 2. THÊM: Danh sách lưu trạng thái tick của từng ảnh
  // Ban đầu danh sách này rỗng
  late List<bool> _isChecked;

  @override
  void initState() {
    super.initState();
    // 3. Khởi tạo danh sách trạng thái:
    // Tạo một list có độ dài bằng số lượng ảnh, mặc định tất cả là false (chưa tick)
    _isChecked = List<bool>.filled(imagePaths.length, false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ST23C - GridView'),
        backgroundColor: Colors.purple[100],
      ),
      body: Padding(
        padding: const EdgeInsets.all(3.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 3,
          mainAxisSpacing: 3,
          children: [
            // Ô đầu tiên: Nút chụp ảnh (Không đổi)
            Container(
              color: Colors.white,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.camera_alt_rounded, color: Colors.green, size: 60),
                  Text(
                    "Take Photo",
                    style: TextStyle(
                        color: Colors.green,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ),

            // Các ô hình ảnh (Đã sửa logic để lấy index)
            // Dùng .asMap().entries để lấy được cả số thứ tự (index) của ảnh
            ...imagePaths.asMap().entries.map((entry) {
              int index = entry.key;       // Số thứ tự (0, 1, 2...)
              String path = entry.value;   // Đường dẫn ảnh

              return Stack(
                children: [
                  // Lớp nền: Hình ảnh
                  Positioned.fill(
                    child: Image.asset(
                      path,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(child: Text("Lỗi ảnh"));
                      },
                    ),
                  ),

                  // Lớp trên: Checkbox
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Transform.scale(
                      scale: 1.5,
                      child: Checkbox(
                        // 4. Liên kết giá trị của Checkbox với biến danh sách
                        value: _isChecked[index], 
                        
                        // 5. Xử lý khi bấm vào
                        onChanged: (bool? value) {
                          setState(() {
                            // Cập nhật trạng thái mới cho đúng ô ảnh đó
                            _isChecked[index] = value ?? false;
                          });
                        },
                        
                        // Màu sắc (Giữ nguyên)
                        activeColor: Colors.green,
                        checkColor: Colors.white,
                        side: const BorderSide(color: Colors.white, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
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
      theme: ThemeData(
        primaryColor: const Color(0xFFA50064),
        useMaterial3: true,
      ),
      home: const MoMoHomeScreen(),
    );
  }
}

class MoMoHomeScreen extends StatelessWidget {
  const MoMoHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- 1. LƯỚI DỊCH VỤ CHÍNH ---
                GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.8,
                  children: [
                    _buildServiceItem(Icons.sync_alt, 'Chuyến tiền', Colors.pink),
                    _buildServiceItem(Icons.receipt_long, 'Thanh toán\nhóa đơn', Colors.teal),
                    _buildServiceItem(Icons.phone_android, 'Nạp tiền điện\nthoại', Colors.blue),
                    _buildServiceItem(Icons.qr_code_scanner, 'Mua mã thẻ di\nđộng', Colors.orange),
                    _buildServiceItem(Icons.savings, 'Heo Đất MoMo', Colors.redAccent),
                    _buildServiceItem(Icons.directions_walk, 'Đi bộ cùng\nMoMo', Colors.green),
                    _buildServiceItem(Icons.water_drop, 'Thanh toán\nnước', Colors.lightBlue),
                    _buildServiceItem(Icons.account_balance_wallet, 'Quản lý chi\ntiêu', Colors.teal),
                    _buildServiceItem(Icons.groups, 'Quỹ nhóm', Colors.pinkAccent),
                    _buildServiceItem(Icons.show_chart, 'Chứng Khoán', Colors.blueAccent),
                    _buildServiceItem(Icons.sms, 'Vietlott SMS', Colors.red),
                    _buildServiceItem(Icons.grid_view, 'Xem thêm\ndịch vụ', Colors.grey),
                  ],
                ),
                const SizedBox(height: 24),

                // --- 2. SỰ KIỆN ĐANG DIỄN RA ---
                _buildSectionTitle('Sự kiện đang diễn ra'),
                const SizedBox(height: 12),
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFD54F), Color(0xFFF06292)],
                    ),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Banner Lắc Xì - Đến 50 Triệu',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
                const SizedBox(height: 24),

                // --- 3. MOMO ĐỀ XUẤT ---
                _buildSectionTitle('MoMo đề xuất'),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildServiceItem(Icons.money, 'Vay Nhanh', Colors.orange),
                    _buildServiceItem(Icons.movie, 'Mua vé xem ...', Colors.orangeAccent),
                    _buildServiceItem(Icons.wallet_giftcard, 'Túi Thần Tài', Colors.red),
                    _buildServiceItem(Icons.credit_card, 'Ví Trả Sau', Colors.purple),
                  ],
                ),
                const SizedBox(height: 24),

                // --- 4. BANNER NHỎ ---
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('2025 nhờ ai mà nở hoa?', style: TextStyle(fontWeight: FontWeight.bold)),
                            Text('Gieo quẻ với AI, tìm quý nhân của bạn', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.pink,
                        ),
                        child: const Text('Gieo ngay'),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // --- 5. CÓ THỂ BẠN QUAN TÂM ---
                _buildSectionTitle('Có thể bạn quan tâm'),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),

      // --- 6. NÚT NỔI "QUÉT MÃ QR" Ở GIỮA ---
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFA50064),
        shape: const CircleBorder(),
        child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 30),
      ),
      // Đưa nút nổi vào chính giữa cạnh dưới
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // --- 7. THANH ĐIỀU HƯỚNG DƯỚI CÙNG ---
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.white,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBottomNavItem(Icons.home, 'MoMo', isActive: true),
                  _buildBottomNavItem(Icons.local_offer, 'Ưu đãi'),
                ],
              ),
              const SizedBox(width: 40),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBottomNavItem(Icons.history, 'Lịch sử GD'),
                  _buildBottomNavItem(Icons.person_outline, 'Tôi'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- CÁC HÀM TIỆN ÍCH (HELPER WIDGETS) ---

  // Hàm tạo Tiêu đề in đậm
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
    );
  }

  // Hàm tạo một Item Dịch vụ (Icon + Text)
  Widget _buildServiceItem(IconData icon, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Colors.black87),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  // Hàm tạo Item cho thanh Bottom Navigation
  Widget _buildBottomNavItem(IconData icon, String label, {bool isActive = false}) {
    return MaterialButton(
      minWidth: 60,
      onPressed: () {},
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFFA50064) : Colors.grey,
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? const Color(0xFFA50064) : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}
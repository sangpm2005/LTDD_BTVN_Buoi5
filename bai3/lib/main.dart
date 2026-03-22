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
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const VoucherScreen(),
    );
  }
}

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. APP BAR
      appBar: AppBar(
        backgroundColor: Colors.pink.shade50,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black87),
        title: const Text(
          'Quà của Sang (7)',
          style: TextStyle(color: Colors.black87, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.support_agent, color: Colors.black87),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.cancel_outlined, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                // 2. THANH LỌC
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      _buildFilterChip(icon: Icons.filter_alt_outlined),
                      const SizedBox(width: 8),
                      _buildFilterChip(text: 'Sắp xếp', trailingIcon: Icons.menu),
                      const SizedBox(width: 8),
                      _buildFilterChip(text: 'Dịch vụ', trailingIcon: Icons.keyboard_arrow_down),
                      const SizedBox(width: 8),
                      _buildFilterChip(text: 'Gần tôi'),
                      const SizedBox(width: 8),
                      _buildFilterChip(text: 'Yêu thích'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // 3. BANNER XU & THẺ QUÀ
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      // Banner Xu
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.orange.shade200),
                          ),
                          child: Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: Colors.orange,
                                radius: 12,
                                child: Text('m', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Đang có', style: TextStyle(fontSize: 10, color: Colors.black54)),
                                  Text('1.955 Xu', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const Spacer(),
                              const Icon(Icons.chevron_right, color: Colors.orange, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Banner Thẻ quà
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade600,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.card_giftcard, color: Colors.redAccent, size: 24),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Bỏ túi ngay', style: TextStyle(fontSize: 10, color: Colors.white70)),
                                  Text('4 thẻ quà', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                                ],
                              ),
                              const Spacer(),
                              const Icon(Icons.chevron_right, color: Colors.white, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // 4. DANH SÁCH VOUCHER
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildVoucherItem(
                  logoIcon: Icons.movie_creation,
                  logoText: 'CGV',
                  logoColor: Colors.red,
                  title: 'Đồng giá 79K',
                  subtitle: 'Khi mua vé CGV 2D trên M...',
                  dateInfo: 'HSD: 28/02/2025',
                  isFavorite: false,
                  actionText: 'Dùng ngay',
                  actionColor: Colors.pink,
                ),
                _buildVoucherItem(
                  logoIcon: Icons.sim_card,
                  logoText: 'Mua Sim\nchính chủ',
                  logoColor: Colors.purple,
                  title: 'Giảm 100K',
                  subtitle: 'Cho đơn từ 0đ',
                  dateInfo: 'HSD: 28/02/2025',
                  isFavorite: true,
                  actionText: 'Dùng ngay',
                  actionColor: Colors.pink,
                ),
                _buildVoucherItem(
                  logoIcon: Icons.account_balance,
                  logoText: 'Ngân hàng\nQuốc Tế VIB',
                  logoColor: Colors.blue,
                  title: 'Tặng 100k',
                  subtitle: 'Khi mở thẻ VIB Online Plus 2in1 (*)',
                  dateInfo: 'HSD: 31/03/2025',
                  tagText: 'Quà hiện vật',
                  isFavorite: false,
                  actionText: 'Dùng ngay',
                  actionColor: Colors.pink,
                ),
                _buildVoucherItem(
                  logoIcon: Icons.umbrella,
                  logoText: 'Thanh toán\nBảo hiểm',
                  logoColor: Colors.lightBlue,
                  title: 'Hoàn 15K',
                  subtitle: 'Cho hóa đơn từ 3.000.000đ',
                  dateInfo: 'Hết hạn sau 5 ngày',
                  dateColor: Colors.orange,
                  isFavorite: false,
                  actionText: 'Dùng ngay',
                  actionColor: Colors.pink,
                ),
                _buildVoucherItem(
                  logoIcon: Icons.directions_car,
                  logoText: 'Phí không\ndừng',
                  logoColor: Colors.orange,
                  topTagText: 'KM đa tầng',
                  title: 'Giảm 10K',
                  subtitle: 'Cho đơn từ 100K',
                  isFavorite: false,
                  actionText: 'Thu thập',
                  actionColor: Colors.pink,
                  isOutlineAction: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- HÀM TIỆN ÍCH TẠO GIAO DIỆN ---

  // Hàm tạo Chip (Nút bấm tròn trịa) cho thanh Filter
  Widget _buildFilterChip({String? text, IconData? icon, IconData? trailingIcon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 16, color: Colors.black87),
          if (icon != null && text != null) const SizedBox(width: 4),
          if (text != null) Text(text, style: const TextStyle(fontSize: 13, color: Colors.black87)),
          if (trailingIcon != null) ...[
            const SizedBox(width: 4),
            Icon(trailingIcon, size: 16, color: Colors.black87),
          ]
        ],
      ),
    );
  }

  // Hàm tạo thẻ Voucher
  Widget _buildVoucherItem({
    required IconData logoIcon,
    required String logoText,
    required Color logoColor,
    String? topTagText,
    required String title,
    required String subtitle,
    String? dateInfo,
    Color dateColor = Colors.grey,
    String? tagText,
    required bool isFavorite,
    required String actionText,
    required Color actionColor,
    bool isOutlineAction = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 100,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(right: BorderSide(color: Colors.grey.shade200, style: BorderStyle.solid)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (topTagText != null)
                    Text(topTagText, style: const TextStyle(fontSize: 10, color: Colors.orange, fontWeight: FontWeight.bold)),
                  Icon(logoIcon, color: logoColor, size: 36),
                  const SizedBox(height: 8),
                  Text(
                    logoText,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: isFavorite ? Colors.pink : Colors.grey.shade400,
                          size: 20,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.black87),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    if (dateInfo != null)
                      Text(dateInfo, style: TextStyle(fontSize: 11, color: dateColor)),
                    if (tagText != null) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(tagText, style: const TextStyle(fontSize: 10, color: Colors.black54)),
                      ),
                    ],

                    const Spacer(),

                    Align(
                      alignment: Alignment.bottomRight,
                      child: isOutlineAction
                          ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: actionColor),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(actionText, style: TextStyle(color: actionColor, fontSize: 12, fontWeight: FontWeight.bold)),
                      )
                          : Text(
                        actionText,
                        style: TextStyle(color: actionColor, fontSize: 13, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
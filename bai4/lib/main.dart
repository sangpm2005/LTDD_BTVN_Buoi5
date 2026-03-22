import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;

  Product(this.id, this.name, this.description, this.price);
}

final List<Product> storeProducts = [
  Product('p1', 'Điện thoại 01', 'điện thoại mới của hãng SamSung với công nghệ hiện đại', 1200.0),
  Product('p2', 'Điện thoại 02', 'điện thoại mới của hãng Xiaomi với công nghệ hiện đại', 200.0),
  Product('p3', 'Điện thoại 04', 'điện thoại mới của hãng Oppo với công nghệ hiện đại', 602.2),
  Product('p4', 'Điện thoại 07', 'điện thoại mới của hãng Apple với công nghệ hiện đại', 2000.0),
];

List<Product> myCart = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFEEEEEE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFC107),
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      home: const IntroScreen(),
    );
  }
}

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.blue.shade700, width: 2),
                color: Colors.white,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school, size: 60, color: Colors.blue.shade700),
                  const Text('HUIT', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18)),
                ],
              ),
            ),
            const SizedBox(height: 50),
            const Text('Cửa hàng điện thoại', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('140 Lê Trọng Tấn, Tân Phú, TP.Hồ Chí Minh', style: TextStyle(fontSize: 14, color: Colors.black54)),
            const SizedBox(height: 60),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const StoreScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(20),
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 2,
              ),
              child: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  void _showAddToCartDialog(Product product) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Xác nhận', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        content: const Text('Bạn vừa thêm sản phẩm vào Giỏ hàng', style: TextStyle(fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Không', style: TextStyle(color: Colors.black87)),
          ),
          TextButton(
            onPressed: () {
              setState(() => myCart.add(product));
              Navigator.pop(ctx);
            },
            child: const Text('Đồng ý', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cửa hàng điện thoại', style: TextStyle(fontSize: 18)),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())).then((_) => setState(() {}));
            },
          ),
        ],
      ),

      drawer: Drawer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: const Color(0xFFF5F5F5),
              padding: const EdgeInsets.only(top: 60, left: 20, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 70, height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.blue.shade700, width: 1),
                      color: Colors.white,
                    ),
                    child: Icon(Icons.school, color: Colors.blue.shade700, size: 30),
                  ),
                  const SizedBox(height: 16),
                  const Text('Huỳnh Quang Sang', style: TextStyle(color: Colors.black, fontSize: 16)),
                  const SizedBox(height: 4),
                  const Text('sangpm@huit.edu.vn', style: TextStyle(color: Colors.black54, fontSize: 14)),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: const Color(0xFF2196F3),
                child: ListView(
                  padding: const EdgeInsets.only(top: 10),
                  children: [
                    _buildDrawerItem(Icons.shopping_bag, 'Cửa hàng', () => Navigator.pop(context)),
                    _buildDrawerItem(Icons.shopping_cart, 'Giỏ hàng', () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())).then((_) => setState(() {}));
                    }),
                    _buildDrawerItem(Icons.logout, 'Thoát', () {
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const IntroScreen()));
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('Chọn sản phẩm bạn muốn sử dụng', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),

          SizedBox(
            height: 360,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: storeProducts.length,
              itemBuilder: (context, index) {
                return _buildProductCard(storeProducts[index]);
              },
            ),
          ),

          const Spacer(),
          const Padding(
            padding: EdgeInsets.only(bottom: 30),
            child: Text('Sản phẩm được lựa chọn nhiều nhất', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(Product product) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Container(
              height: 160,
              width: double.infinity,
              color: const Color(0xFF2C2C2C),
              child: const Icon(Icons.smartphone, color: Colors.white54, size: 80),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                  product.description,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${product.price}', style: const TextStyle(fontSize: 14)),
                    InkWell(
                      onTap: () => _showAddToCartDialog(product),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5FF),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.add, color: Colors.black87, size: 20),
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title, style: const TextStyle(color: Colors.black87, fontSize: 15)),
      onTap: onTap,
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _showDeleteConfirmDialog(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Xác nhận', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        content: const Text('Bạn muốn loại bỏ sản phẩm này ra khỏi giỏ\nhàng', style: TextStyle(fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Không', style: TextStyle(color: Colors.black87)),
          ),
          TextButton(
            onPressed: () {
              setState(() => myCart.removeAt(index));
              Navigator.pop(ctx);
            },
            child: const Text('Đồng ý', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  void _showCheckoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text('Thanh toán', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        content: const Text('Bạn đã thanh toán xong giỏ hàng', style: TextStyle(fontSize: 14)),
        actions: [
          TextButton(
            onPressed: () {
              setState(() => myCart.clear());
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('OK', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Giỏ hàng của bạn', style: TextStyle(fontSize: 18)),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Text('Giỏ hàng của ban', style: TextStyle(fontSize: 14)),
          ),

          Expanded(
            child: myCart.isEmpty
                ? const Center(
              child: Text('Bạn chưa bỏ sản phẩm nào vô giỏ hàng!!!', style: TextStyle(fontSize: 14)),
            )
                : ListView.builder(
              itemCount: myCart.length,
              itemBuilder: (context, index) {
                final item = myCart[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name, style: const TextStyle(fontSize: 15, color: Colors.black87)),
                            const SizedBox(height: 4),
                            Text('${item.price}', style: const TextStyle(fontSize: 14, color: Colors.black54)),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () => _showDeleteConfirmDialog(index),
                        child: const Icon(Icons.delete, color: Colors.black87),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: ElevatedButton(
              onPressed: myCart.isEmpty ? null : _showCheckoutDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF00BFA5),
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                elevation: 0,
              ),
              child: const Text('Thanh toán', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            ),
          ),
        ],
      ),
    );
  }
}
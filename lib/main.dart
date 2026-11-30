import 'package:flutter/material.dart';

void main() => runApp(const MathaqApp());

const gold = Color(0xFFB68A45);
const brown = Color(0xFF493522);
const cream = Color(0xFFFFF8ED);

Map<String, String> accounts = {};
List<Food> cart = [];

class Food {
  final String name;
  final String emoji;
  final String description;
  final String category;
  final double price;

  const Food(
    this.name,
    this.emoji,
    this.description,
    this.price,
    this.category,
  );
}

final foods = [
  Food('برجر كلاسيك', '🍔', 'برجر لحم مع الجبن والخس', 28, 'برجر'),
  Food('بيتزا إيطالية', '🍕', 'بيتزا بالجبن والطماطم', 35, 'بيتزا'),
  Food('باستا ألفريدو', '🍝', 'باستا بصوص الكريمة', 32, 'باستا'),
  Food('دجاج مقرمش', '🍗', 'دجاج مقرمش مع البطاطس', 30, 'وجبات'),
  Food('بطاطس بالجبن', '🍟', 'بطاطس مع صوص الجبن', 15, 'مقبلات'),
  Food('عصير برتقال', '🍊', 'عصير برتقال طبيعي', 12, 'مشروبات'),
  Food('كيكة شوكولاتة', '🍰', 'كيكة شوكولاتة لذيذة', 18, 'حلويات'),
];

class MathaqApp extends StatelessWidget {
  const MathaqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مذاق | Mathaq Restaurant',
      theme: ThemeData(
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(seedColor: gold),
        appBarTheme: const AppBarTheme(
          backgroundColor: brown,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

// الصفحة الأولى: تسجيل الدخول

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final user = TextEditingController();
  final pass = TextEditingController();

  void login() {
    String username = user.text.trim();

    if (username.isEmpty || pass.text.isEmpty) {
      showMessage(context, 'أكملي جميع البيانات');
      return;
    }

    if (accounts[username] == pass.text) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
      );
    } else {
      showMessage(context, 'بيانات الدخول غير صحيحة');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                const Text('🍽️',
                    style: TextStyle(fontSize: 85)),
                const Text(
                  'مذاق',
                  style: TextStyle(
                    fontSize: 42,
                    color: gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Mathaq Restaurant',
                  style: TextStyle(
                    fontSize: 22,
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text('نكهة تستحق التجربة'),
                const SizedBox(height: 15),
                const Text('إعداد الطالبة'),
                const Text(
                  'ريـتاج هشبل محمد القرني',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Retaj Heshlbal Mohammed Alqarni',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 35),
                TextField(
                  controller: user,
                  decoration: const InputDecoration(
                    labelText: 'اسم المستخدم',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: pass,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'كلمة المرور',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login,
                    child: const Text('تسجيل الدخول'),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RegisterPage(),
                      ),
                    );
                  },
                  child: const Text('إنشاء حساب جديد'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// إنشاء حساب جديد

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final user = TextEditingController();
  final pass = TextEditingController();

  void register() {
    String username = user.text.trim();

    if (username.isEmpty || pass.text.isEmpty) {
      showMessage(context, 'أكملي جميع البيانات');
      return;
    }

    if (accounts.containsKey(username)) {
      showMessage(context, 'الحساب موجود مسبقاً');
      return;
    }

    accounts[username] = pass.text;

    showMessage(context, 'تم إنشاء الحساب بنجاح');

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('إنشاء حساب')),
        body: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Text(
                'إنشاء حساب جديد',
                style: TextStyle(
                  fontSize: 25,
                  color: brown,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: user,
                decoration: const InputDecoration(
                  labelText: 'اسم المستخدم',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: pass,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'كلمة المرور',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: register,
                  child: const Text('إنشاء الحساب'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// الصفحة الرئيسية

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('مذاق | Mathaq Restaurant'),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                  (route) => false,
                );
              },
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🍽️',
                  style: TextStyle(fontSize: 90)),
              const Text(
                'أهلاً بك في مذاق',
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: brown,
                ),
              ),
              const Text('ألذ الأطباق في مكان واحد'),
              const SizedBox(height: 10),
              const Text('إعداد الطالبة',
                  style: TextStyle(color: brown)),
              const Text(
                'ريـتاج هشبل محمد القرني',
                style: TextStyle(
                  fontSize: 18,
                  color: brown,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Retaj Heshlbal Mohammed Alqarni',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: brown,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MenuPage(),
                    ),
                  );
                },
                child: const Text('استعرض قائمة الطعام'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CartPage(),
                    ),
                  );
                },
                child: const Text('سلة المشتريات'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// قائمة الطعام

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String search = '';
  String category = 'الكل';

  @override
  Widget build(BuildContext context) {
    final filtered = foods.where((f) {
      return f.name.contains(search) &&
          (category == 'الكل' || f.category == category);
    }).toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('قائمة الطعام')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'ابحث عن وجبتك',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (v) {
                  setState(() => search = v);
                },
              ),
            ),
            DropdownButton<String>(
              value: category,
              items: [
                'الكل',
                'برجر',
                'بيتزا',
                'باستا',
                'وجبات',
                'مقبلات',
                'مشروبات',
                'حلويات',
              ].map((v) {
                return DropdownMenuItem(
                  value: v,
                  child: Text(v),
                );
              }).toList(),
              onChanged: (v) {
                setState(() => category = v!);
              },
            ),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, i) {
                  final f = filtered[i];

                  return Card(
                    margin: const EdgeInsets.all(9),
                    child: ListTile(
                      leading: Text(
                        f.emoji,
                        style: const TextStyle(fontSize: 38),
                      ),
                      title: Text(f.name),
                      subtitle: Text('${f.price} ريال'),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsPage(food: f),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// تفاصيل الوجبة

class DetailsPage extends StatelessWidget {
  final Food food;

  const DetailsPage({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تفاصيل الوجبة')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(food.emoji,
                  style: const TextStyle(fontSize: 100)),
              Text(
                food.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(food.description),
              Text(
                '${food.price} ريال',
                style: const TextStyle(
                  fontSize: 23,
                  color: gold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  cart.add(food);
                  showMessage(context, 'تمت الإضافة للسلة');
                },
                child: const Text('أضف إلى السلة'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// سلة المشتريات

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final total = cart.fold<double>(
      0,
      (sum, f) => sum + f.price,
    );

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('سلة المشتريات')),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, i) {
                  return ListTile(
                    title: Text(cart[i].name),
                    subtitle: Text('${cart[i].price} ريال'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          cart.removeAt(i);
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            Text(
              'الإجمالي: $total ريال',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: cart.isEmpty
                  ? null
                  : () {
                      cart.clear();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OrderPage(),
                        ),
                      );
                    },
              child: const Text('تأكيد الطلب'),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}

// تأكيد الطلب

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('تأكيد الطلب')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 90,
              ),
              const Text(
                'تم تأكيد طلبك بنجاح!',
                style: TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomePage(),
                    ),
                    (route) => false,
                  );
                },
                child: const Text('العودة للرئيسية'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}
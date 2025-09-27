
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() => runApp(LayoutApp());

// ============================================================== 
// 📱 Main Application
// ============================================================== 
class LayoutApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Layout Assignment',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ============================================================== 
// 🔧 Custom Widgets (As Required)
// ============================================================== 

// Custom Container Widget
class CustomContainer extends StatelessWidget {
  final Function? onTap;
  final Widget child;
  final double? height, width;
  final Color? color;
  final EdgeInsetsGeometry? margin;

  const CustomContainer({
    required this.child,
    this.height,
    this.width,
    this.onTap,
    this.color,
    this.margin,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap as void Function()?,
      child: Container(
        height: height,
        width: width,
        margin: margin ?? const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color ?? Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: child,
      ),
    );
  }
}

// Custom Button Widget
class CustomButton extends StatelessWidget {
  final Function onTap;
  final String text;
  final Color? color;
  final double? width;

  const CustomButton({
    required this.onTap,
    required this.text,
    this.color,
    this.width,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      onTap: onTap,
      color: color ?? Colors.indigo,
      width: width,
      height: 50,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// Custom Text Widget
class CustomText extends StatelessWidget {
  final String text;
  final double? size;
  final Color? color;
  final FontWeight? weight;

  const CustomText({
    required this.text,
    this.size,
    this.color,
    this.weight,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: size ?? 16,
        color: color ?? Colors.black87,
        fontWeight: weight ?? FontWeight.normal,
      ),
    );
  }
}

// ============================================================== 
// 🏠 Main Navigation Screen
// ============================================================== 
class MainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const CustomText(
          text: 'Flutter Layout Assignment',
          color: Colors.white,
          weight: FontWeight.bold,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade50, Colors.white],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomText(
              text: '📚 تطبيق تخطيطات Flutter',
              size: 24,
              weight: FontWeight.bold,
              color: Colors.indigo[800],
            ),
            const SizedBox(height: 10),
            CustomText(
              text: 'اختر نوع التخطيط لعرض المثال',
              color: Colors.grey[600],
            ),
            const SizedBox(height: 40),
            // Navigation Buttons
            CustomButton(
              text: '📐 Row Layout - الترتيب الأفقي',
              color: Colors.blue,
              width: double.infinity,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => RowDemo())),
            ),
            CustomButton(
              text: '📏 Column Layout - الترتيب العمودي',
              color: Colors.green,
              width: double.infinity,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ColumnDemo())),
            ),
            CustomButton(
              text: '🏗️ Stack Layout - التراكب',
              color: Colors.orange,
              width: double.infinity,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => StackDemo())),
            ),
            CustomButton(
              text: '📦 Container Layout - الحاوية',
              color: Colors.purple,
              width: double.infinity,
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ContainerDemo())),
            ),
            const SizedBox(height: 30),
            CustomText(
              text: '👨‍🎓 مشروع تخرج - تطوير التطبيقات المحمولة',
              size: 12,
              color: Colors.grey[500],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================== 
// 📐 Row Layout Demo
// ============================================================== 
class RowDemo extends StatefulWidget {
  @override
  _RowDemoState createState() => _RowDemoState();
}

class _RowDemoState extends State<RowDemo> {
  String selectedColor = 'اختر لون من الأزرار';
  Color displayColor = Colors.grey;

  void selectColor(String colorName, Color color) {
    setState(() {
      selectedColor = 'تم اختيار: $colorName';
      displayColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const CustomText(text: 'Row Layout Demo', color: Colors.white)),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(text: '📐 مثال على Row Layout', size: 22, weight: FontWeight.bold),
            const SizedBox(height: 20),
            // Display Area
            CustomContainer(
              color: displayColor.withOpacity(0.1),
              width: double.infinity,
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.palette, color: displayColor, size: 30),
                  const SizedBox(height: 5),
                  CustomText(text: selectedColor, color: displayColor, weight: FontWeight.bold),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const CustomText(text: 'الأزرار مرتبة أفقياً باستخدام Row:', weight: FontWeight.w600),
            const SizedBox(height: 20),
            // Row of Color Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButton(
                    text: '🔴 أحمر',
                    color: Colors.red,
                    onTap: () => selectColor('الأحمر', Colors.red),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomButton(
                    text: '🔵 أزرق',
                    color: Colors.blue,
                    onTap: () => selectColor('الأزرق', Colors.blue),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomButton(
                    text: '🟢 أخضر',
                    color: Colors.green,
                    onTap: () => selectColor('الأخضر', Colors.green),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================== 
// 📏 Column Layout Demo
// ============================================================== 
class ColumnDemo extends StatefulWidget {
  @override
  _ColumnDemoState createState() => _ColumnDemoState();
}

class _ColumnDemoState extends State<ColumnDemo> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const CustomText(text: 'Column Layout Demo', color: Colors.white)),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(text: '📏 مثال على Column Layout', size: 22, weight: FontWeight.bold),
            const SizedBox(height: 30),
            // Counter Display
            CustomContainer(
              color: Colors.green[50],
              width: 150,
              height: 150,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.calculate, color: Colors.green, size: 30),
                  const CustomText(text: 'العداد', color: Colors.green, weight: FontWeight.bold),
                  CustomText(
                    text: '$counter',
                    size: 48,
                    weight: FontWeight.bold,
                    color: Colors.green[700],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            const CustomText(text: 'الأزرار مرتبة عمودياً باستخدام Column:', weight: FontWeight.w600),
            const SizedBox(height: 20),
            // Column of Control Buttons
            Column(
              children: [
                CustomButton(
                  text: '⬆️ زيادة (+1)',
                  color: Colors.green,
                  width: double.infinity,
                  onTap: () => setState(() => counter++),
                ),
                CustomButton(
                  text: '⬇️ نقصان (-1)',
                  color: Colors.red,
                  width: double.infinity,
                  onTap: () => setState(() => counter > 0 ? counter-- : counter = 0),
                ),
                CustomButton(
                  text: '🔄 إعادة تعيين',
                  color: Colors.grey[600],
                  width: double.infinity,
                  onTap: () => setState(() => counter = 0),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================== 
// 🏗️ Stack Layout Demo
// ============================================================== 
class StackDemo extends StatefulWidget {
  @override
  _StackDemoState createState() => _StackDemoState();
}

class _StackDemoState extends State<StackDemo> {
  bool showModal = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const CustomText(text: 'Stack Layout Demo', color: Colors.white)),
      body: Stack(
        children: [
          // Background Layer
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.orange.shade50, Colors.orange.shade100],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomText(text: '🏗️ مثال على Stack Layout', size: 22, weight: FontWeight.bold),
                  const SizedBox(height: 20),
                  const Icon(Icons.layers, size: 80, color: Colors.orange),
                  const SizedBox(height: 20),
                  CustomText(
                    text: 'هذه هي الطبقة الأساسية\nيمكن وضع طبقات أخرى فوقها',
                    color: Colors.orange[800],
                  ),
                  const SizedBox(height: 40),
                  CustomButton(
                    text: showModal ? '❌ إخفاء النافذة' : '✨ إظهار نافذة منبثقة',
                    color: Colors.orange,
                    width: double.infinity,
                    onTap: () => setState(() => showModal = !showModal),
                  ),
                ],
              ),
            ),
          ),
          // Modal Overlay (Stacked on top)
          if (showModal)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black54,
              child: Center(
                child: CustomContainer(
                  color: Colors.white,
                  width: 300,
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 40),
                      const SizedBox(height: 10),
                      const CustomText(text: '🎉 نافذة منبثقة!', size: 20, weight: FontWeight.bold),
                      const SizedBox(height: 10),
                      const CustomText(text: 'هذه طبقة متراكبة فوق الخلفية\nباستخدام Stack Layout'),
                      const SizedBox(height: 20),
                      CustomButton(
                        text: 'إغلاق',
                        color: Colors.red,
                        width: 120,
                        onTap: () => setState(() => showModal = false),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ============================================================== 
// 📦 Container Layout Demo
// ============================================================== 
class ContainerDemo extends StatefulWidget {
  @override
  _ContainerDemoState createState() => _ContainerDemoState();
}

class _ContainerDemoState extends State<ContainerDemo> {
  Color containerColor = Colors.purple;
  String containerText = 'Container افتراضي';

  void changeContainer(Color color, String text) {
    setState(() {
      containerColor = color;
      containerText = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const CustomText(text: 'Container Layout Demo', color: Colors.white)),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CustomText(text: '📦 مثال على Container Layout', size: 22, weight: FontWeight.bold),
            const SizedBox(height: 30),
            // Dynamic Container
            CustomContainer(
              color: containerColor,
              width: 250,
              height: 180,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.dashboard, color: Colors.white, size: 40),
                  const SizedBox(height: 10),
                  CustomText(
                    text: containerText,
                    color: Colors.white,
                    weight: FontWeight.bold,
                    size: 18,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const CustomText(text: 'اختر لون وشكل Container:', weight: FontWeight.w600),
            const SizedBox(height: 20),
            // Color Selection Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomContainer(
                  color: Colors.purple,
                  width: 60,
                  height: 60,
                  onTap: () => changeContainer(Colors.purple, '💜 بنفسجي جميل'),
                  child: const Icon(Icons.favorite, color: Colors.white),
                ),
                CustomContainer(
                  color: Colors.blue,
                  width: 60,
                  height: 60,
                  onTap: () => changeContainer(Colors.blue, '💙 أزرق هادئ'),
                  child: const Icon(Icons.water_drop, color: Colors.white),
                ),
                CustomContainer(
                  color: Colors.green,
                  width: 60,
                  height: 60,
                  onTap: () => changeContainer(Colors.green, '💚 أخضر طبيعي'),
                  child: const Icon(Icons.eco, color: Colors.white),
                ),
                CustomContainer(
                  color: Colors.orange,
                  width: 60,
                  height: 60,
                  onTap: () => changeContainer(Colors.orange, '🧡 برتقالي مشرق'),
                  child: const Icon(Icons.sunny, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),
            CustomText(
              text: 'Container يمكن تخصيصه بالألوان والمحتوى والأشكال',
              size: 14,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }
}

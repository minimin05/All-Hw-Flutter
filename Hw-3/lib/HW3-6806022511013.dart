import 'package:flutter/material.dart';
import 'foodmenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 54, 39, 4)),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Foodmenu> menu = [
    Foodmenu("กะเพราไก่", "100"),
    Foodmenu("กะเพรากบ", "200"),
    Foodmenu("กะเพราเก้ง", "300"),
    Foodmenu("ไข่เจียวหมู", "400"),
    Foodmenu("ข้าวผัดกุ้ง", "500"),
    Foodmenu("แกงเขียวหวาน", "600"),
    Foodmenu("คอหมูย่าง", "700"),
    Foodmenu("ต้มยำกุ้ง", "800"),
    Foodmenu("ปลาทอดน้ำปลา", "900"),
    Foodmenu("ผัดซีอิ้ว", "100"),
    Foodmenu("ผัดไทย", "110"),
    Foodmenu("หมูกระเทียม", "120"),
    Foodmenu("ข้าวเหนียงมะม่วง", "130"),
    Foodmenu("มัสมั่นไก่", "140"),
    Foodmenu("ผัดวุ้นเส้น", "150"),
    Foodmenu("ส้มตำ", "160"),
    Foodmenu("หมึกย่าง", "170"),
    Foodmenu("ผัดผักบุ้งไฟแดง", "180"),
    Foodmenu("ข้าวผัด", "190"),
    Foodmenu("ข้าวต้ม", "202"),
    Foodmenu("ข้าวเหนียว", "202"),
  ];

  @override
  Widget build(BuildContext context) {
    int totalPrice = 0;
    for (var item in menu) {
      totalPrice += int.parse(item.price);
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text("Select menu"),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "ร้านนี้ มี ${menu.length} เมนู , รวมราคาทุกเมนู เท่ากับ $totalPrice บาท",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (BuildContext context, int index) {
                Foodmenu food = menu[index];
                return ListTile(
                  title: Text("Menu ${index + 1}"),
                  subtitle: Text("${food.name} ราคา ${food.price} บาท"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
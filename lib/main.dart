import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CartScreen(),
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int selectedBottomIndex = 2;
  int hoveredIndex = -1;

  final List<String> menuItems = [
    "Carrito",
    "Listas",
    "Comprar de nuevo"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      /// 🔎 BARRA SUPERIOR
      appBar: AppBar(
        backgroundColor: const Color(0xFF131921),
        toolbarHeight: 80,
        title: Container(
          height: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              const SizedBox(width: 10),
              const Icon(Icons.search, color: Colors.grey),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  "Buscar en Amazon",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.camera_alt_outlined,
                    color: Colors.grey),
                onPressed: () {},
              ),
            ],
          ),
        ),
        centerTitle: true,
      ),

      /// 📱 CUERPO
      body: Column(
        children: [

          /// 📑 BARRA HORIZONTAL
          Container(
  height: 50,
  color: Colors.white,
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(menuItems.length, (index) {
      return MouseRegion(
        onEnter: (_) => setState(() => hoveredIndex = index),
        onExit: (_) => setState(() => hoveredIndex = -1),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                menuItems[index],
                style: TextStyle(
                  color: hoveredIndex == index
                      ? Colors.black
                      : Colors.grey,
                ),
              ),
              const SizedBox(height: 5),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: 60,
                color: hoveredIndex == index
                    ? Colors.orange
                    : Colors.transparent,
              ),
            ],
          ),
        ),
      );
    }),
  ),
),


          /// CONTENIDO PRINCIPAL
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [

                  const SizedBox(height: 30),

                  /// 🛒 CONTENEDOR CARRITO VACÍO
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        Expanded(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Image.network(
        "https://cdn-icons-png.flaticon.com/512/263/263142.png",
        height: 90,
      ),
    ],
  ),
),

                        const Expanded(
                          child: Text(
                            "Tu carrito de Amazon está vacío.",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// ➖ LINEA DIVISORA
                  const Divider(
                    thickness: 1,
                    indent: 20,
                    endIndent: 20,
                  ),

                  const SizedBox(height: 20),

                  /// 🟡 BOTÓN CONTINUAR COMPRANDO
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: StatefulBuilder(
                      builder: (context, setInnerState) {
                        bool pressed = false;
                        return GestureDetector(
                          onTapDown: (_) {
                            setInnerState(() => pressed = true);
                          },
                          onTapUp: (_) {
                            setInnerState(() => pressed = false);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                              color: pressed
                                  ? Colors.orange[700]
                                  : Colors.orange,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Center(
                              child: Text(
                                "Continuar comprando",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      /// 🔻 BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedBottomIndex,
        onTap: (index) {
          setState(() {
            selectedBottomIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          buildNavItem(Icons.home, 0),
          buildNavItem(Icons.person, 1),
          buildNavItem(Icons.shopping_cart, 2),
          buildNavItem(Icons.menu, 3),
        ],
      ),
    );
  }

  BottomNavigationBarItem buildNavItem(IconData icon, int index) {
    return BottomNavigationBarItem(
      label: "",
      icon: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 3,
            width: 25,
            color: selectedBottomIndex == index
                ? Colors.orange
                : Colors.transparent,
          ),
          const SizedBox(height: 5),
          Icon(
            icon,
            color: selectedBottomIndex == index
                ? Colors.orange
                : Colors.grey,
          ),
        ],
      ),
    );
  }
}

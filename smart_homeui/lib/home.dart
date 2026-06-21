import 'package:flutter/material.dart';
import 'package:smart_homeui/smart_device_box.dart';
import 'package:google_fonts/google_fonts.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final EdgeInsets pding = const EdgeInsets.symmetric(
    horizontal: 40,
    vertical: 8,
  );

  List mySmartDevices = [
    ['Smart Light', 'lib/icons/light-bulb.png', true],
    ['Smart Fan', 'lib/icons/fan.png', false],
    ['Smart AC', 'lib/icons/smart-tv.png', false],
    ['Smart TV', 'lib/icons/air-conditioner.png', false],
  ];

  void powerSwitchChanged(bool value, int index) {
    setState(() {
      mySmartDevices[index][2] = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: pding,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'lib/icons/menu.png',
                    height: 45,
                    color: Colors.grey[800],
                  ),
                  Icon(Icons.person, size: 45, color: Colors.grey[800]),
                ],
              ),
            ),

            Padding(
              padding: pding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome HOme',
                    style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                  ),
                  Text('Md Alif', style: GoogleFonts.bebasNeue(fontSize: 70)),
                ],
              ),
            ),
            Padding(
              padding: pding,
              child: const Divider(color: Colors.red, thickness: 2),
            ),
            Padding(
              padding: pding,
              child: const Text(
                'Smart Devices',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ),

            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: mySmartDevices.length,
                padding: const EdgeInsets.all(25),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                ),

                itemBuilder: (context, index) {
                  return SmartDeviceBox(
                    smartDevice: mySmartDevices[index][0],
                    path: mySmartDevices[index][1],
                    powerON: mySmartDevices[index][2],
                    onChanged: (value) => powerSwitchChanged(value, index),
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

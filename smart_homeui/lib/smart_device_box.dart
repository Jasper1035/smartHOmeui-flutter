import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SmartDeviceBox extends StatelessWidget {
  const SmartDeviceBox({
    super.key,
    required this.smartDevice,
    required this.path,
    required this.powerON,
    required this.onChanged,
  });

  final String smartDevice;
  final String path;
  final bool powerON;
  final void Function(bool)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Container(
        decoration: BoxDecoration(
          color: powerON ? Colors.grey[800] : Colors.grey[200],
          // borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(vertical: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(
              path,
              height: 65,
              color: powerON ? Colors.white : Colors.black,
            ),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(
                      smartDevice,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: powerON ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),

                Transform.rotate(
                  angle: pi / 2,
                  child: CupertinoSwitch(value: powerON, onChanged: onChanged),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

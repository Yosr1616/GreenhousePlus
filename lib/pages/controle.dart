import 'package:flutter/material.dart';

class ControlePage extends StatefulWidget {
  const ControlePage({super.key});

  @override
  State<ControlePage> createState() => _ControlPageState();
}

class _ControlPageState extends State<ControlePage> {
  bool _irrigationOn = false;
  bool _ventilationOn = false;
  bool _lightOn = false;
  bool _roofOn = false;
  bool _isAutoMode = true;

  void _toggleDevice(String device) {
    if (!_isAutoMode) {
      setState(() {
        switch (device) {
          case 'irrigation':
            _irrigationOn = !_irrigationOn;
            break;
          case 'ventilation':
            _ventilationOn = !_ventilationOn;
            break;
          case 'light':
            _lightOn = !_lightOn;
            break;
          case 'roof':
            _roofOn = !_roofOn;
            break;
        }
      });
    }
  }

  void _toggleMode() => setState(() => _isAutoMode = !_isAutoMode);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          // Mode Switcher
          Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFEFEFE), Color(0xFFCDDAC0)],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                    color: Colors.black26, blurRadius: 4, spreadRadius: 1),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Mode:', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 8),
                Switch.adaptive(
                  value: _isAutoMode,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  onChanged: (_) => _toggleMode(),
                ),
                const SizedBox(width: 8),
                Text(
                  _isAutoMode ? 'Auto' : 'Manual',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: _isAutoMode ? const Color(0xFF79C141) : Colors.black,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Control Grid
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              childAspectRatio: 1,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              padding: const EdgeInsets.all(8),
              children: [
                _buildControlCard(
                  icon: Icons.water_drop,
                  title: 'Irrigation',
                  isOn: _irrigationOn,
                  device: 'irrigation',
                ),
                _buildControlCard(
                  icon: Icons.ac_unit,
                  title: 'Ventilation',
                  isOn: _ventilationOn,
                  device: 'ventilation',
                ),
                _buildControlCard(
                  icon: Icons.lightbulb,
                  title: 'Light',
                  isOn: _lightOn,
                  device: 'light',
                ),
                _buildControlCard(
                  icon: Icons.roofing,
                  title: 'Roof',
                  isOn: _roofOn,
                  device: 'roof',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlCard({
    required IconData icon,
    required String title,
    required bool isOn,
    required String device,
  }) {
    final bool enabled = !_isAutoMode;
    final Color iconColor =
        enabled ? const Color(0xFF79C141) : Colors.grey[600]!;
    final Color textColor = enabled ? Colors.black : Colors.grey[600]!;

    return GestureDetector(
      onTap: enabled ? () => _toggleDevice(device) : null,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: enabled
                ? [const Color(0xFFFEFEFE), const Color(0xFFCDDAC0)]
                : [Colors.grey[300]!, Colors.grey[400]!],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4, spreadRadius: 1),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: iconColor),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 6),

            // Animated Toggle Button
            SizedBox(
              height: 28,
              width: 70,
              child: GestureDetector(
                onTap: enabled ? () => _toggleDevice(device) : null,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  decoration: BoxDecoration(
                    color: enabled
                        ? (isOn
                            ? const Color(0xFF79C141)
                            : const Color(0xFF013A20))
                        : Colors.grey,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: enabled
                        ? [
                            const BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(1, 2),
                            ),
                          ]
                        : [],
                  ),
                  alignment: Alignment.center,
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    child: Text(isOn ? 'ON' : 'OFF'),
                  ),
                ),
              ),
            ),

            if (!enabled) ...[
              const SizedBox(height: 4),
              Text(
                'Auto',
                style: TextStyle(
                  fontSize: 10,
                  color: iconColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CalendarioWidget extends StatefulWidget {
  final int diaSeleccionado;
  final Function(int) onDiaCambiado;
  const CalendarioWidget({super.key, required this.diaSeleccionado, required this.onDiaCambiado});

  @override
  State<CalendarioWidget> createState() => _CalendarioWidgetState();
}

class _CalendarioWidgetState extends State<CalendarioWidget> {
  final List<String> _diasSemana = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE', 'SÁB'];
  final List<int> _diasMes = [2, 3, 4, 5, 6, 7];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Octubre 2023', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFE31B23))),
            Row(children: [
              Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.chevron_left)),
              const SizedBox(width: 8),
              Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.chevron_right)),
            ]),
          ],
        ),
        const SizedBox(height: 20),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: _diasSemana.map((d) => Text(d, style: const TextStyle(fontSize: 14))).toList()),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: _diasMes.map((dia) {
          return GestureDetector(
            onTap: () => widget.onDiaCambiado(dia),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(shape: BoxShape.circle, color: dia == widget.diaSeleccionado ? const Color(0xFFE31B23) : Colors.transparent),
              child: Center(child: Text(dia.toString(), style: TextStyle(color: dia == widget.diaSeleccionado ? Colors.white : Colors.black, fontWeight: dia == widget.diaSeleccionado ? FontWeight.bold : FontWeight.normal))),
            ),
          );
        }).toList()),
      ],
    );
  }
}
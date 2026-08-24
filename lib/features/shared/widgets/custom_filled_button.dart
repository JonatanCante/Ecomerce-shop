import 'package:flutter/material.dart';

class CustomFilledButton extends StatelessWidget {
  final void Function()? onPressed;
  final String text;
  final Color? buttonColor;
  final Color textColor; // Nueva propiedad para el color del texto

  const CustomFilledButton({
    Key? key,
    required this.onPressed,
    required this.text,
    this.buttonColor,
    required this.textColor, // Asegúrate de incluir el color del texto aquí
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const radius = Radius.circular(10);

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: radius,
            bottomRight: radius,
            topLeft: radius,
          ),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: textColor, // Establece el color del texto aquí
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../theme.dart';

/// Mostra un caricamento sopra tutta l'app e restituisce la funzione che lo
/// chiude. Chiude esattamente questo dialogo, non "la pagina in cima": le
/// schede hanno un navigatore proprio, e un pop() dal loro contesto non
/// toccherebbe il dialogo. Chiamarla più volte non ha effetto.
VoidCallback showLoadingDialog(BuildContext context, String message) {
  final navigator = Navigator.of(context, rootNavigator: true);
  final route = DialogRoute<void>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      content: Row(
        children: [
          const CircularProgressIndicator(color: AppColors.terraCotta),
          const SizedBox(width: 20),
          Expanded(child: Text(message)),
        ],
      ),
    ),
  );
  navigator.push(route);
  return () {
    if (route.isActive) navigator.removeRoute(route);
  };
}

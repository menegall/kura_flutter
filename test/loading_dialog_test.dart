import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kura_flutter/core/widgets/loading_dialog.dart';

void main() {
  testWidgets('chiude solo il dialogo, anche da un navigatore annidato e più volte', (tester) async {
    late BuildContext pageContext;
    await tester.pumpWidget(
      MaterialApp(
        home: Navigator(
          onGenerateRoute: (_) => MaterialPageRoute(
            builder: (context) {
              pageContext = context;
              return const Text('pagina');
            },
          ),
        ),
      ),
    );

    final close = showLoadingDialog(pageContext, 'Attendi');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Attendi'), findsOneWidget);

    // "Indietro" di Android chiude il dialogo: la chiusura successiva non
    // deve togliere la pagina sottostante.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Attendi'), findsNothing);
    close();
    close();
    await tester.pumpAndSettle();
    expect(find.text('pagina'), findsOneWidget);
  });
}

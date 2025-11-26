import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/main.dart';

void main() {
  testWidgets("Carga de App Perfil", (WidgetTester tester) async {

    // Cargar widget principal
    await tester.pumpWidget(const PerfilApp());

    // Verificar que el título existe
    expect(find.text("Perfil de Juan Pérez"), findsOneWidget);

    // Verificar que la imagen de perfil se cargó (1 Image widget mínimo)
    expect(find.byType(Image), findsWidgets);

    // Verificar que existe al menos 1 botón (ElevatedButton)
    expect(find.byType(ElevatedButton), findsWidgets);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:actividad_01/main.dart';

void main() {
  testWidgets('Formulario de login renderiza correctamente', (WidgetTester tester) async {
    // Construye nuestra aplicación
    await tester.pumpWidget(MyApp());

    // Verifica que los elementos del formulario estén presentes
    expect(find.text('Iniciar Sesión'), findsOneWidget);
    expect(find.text('Usuario (eMail)'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
    expect(find.text('Acceso'), findsOneWidget);
  });

  testWidgets('Validación de campos vacíos muestra errores', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Presiona el botón sin llenar los campos
    await tester.tap(find.text('Acceso'));
    await tester.pump();

    // Verifica que se muestren los mensajes de error
    expect(find.text('Introduce nombre de usuario'), findsOneWidget);
    expect(find.text('La contraseña debe tener al menos 6 caracteres'), findsOneWidget);
  });

  testWidgets('Validación de email incorrecto muestra error', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Ingresa un email inválido
    await tester.enterText(find.byType(TextFormField).at(0), 'emailinvalido');
    await tester.tap(find.text('Acceso'));
    await tester.pump();

    // Verifica el mensaje de error para email
    expect(find.text('Introduce un email válido'), findsOneWidget);
  });

  testWidgets('Login exitoso con credenciales válidas', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    // Ingresa credenciales válidas
    await tester.enterText(find.byType(TextFormField).at(0), 'usuario@ejemplo.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');
    
    // Presiona el botón de acceso
    await tester.tap(find.text('Acceso'));
    await tester.pump();

    // Verifica que no hay errores de validación
    expect(find.text('Introduce nombre de usuario'), findsNothing);
    expect(find.text('La contraseña debe tener al menos 6 caracteres'), findsNothing);
    
    // El SnackBar de éxito debería mostrarse
    expect(find.text('Inicio de sesión exitoso'), findsOneWidget);
  });
}
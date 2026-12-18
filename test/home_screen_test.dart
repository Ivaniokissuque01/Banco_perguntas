import 'package:banco_perguntas/providers/banco_provider.dart';
import 'package:banco_perguntas/screens/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('abre o formulario pela tela principal', (tester) async {
    SharedPreferences.setMockInitialValues({
      'banco_categorias': '[{"id":"geral","nome":"Geral"}]',
      'banco_perguntas': '[]',
    });

    final banco = BancoProvider();
    await banco.carregar();

    await tester.pumpWidget(MaterialApp(home: HomeScreen(banco: banco)));

    expect(find.text('Banco de Perguntas'), findsOneWidget);
    expect(find.text('Nova pergunta'), findsOneWidget);

    await tester.tap(find.text('Nova pergunta'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Nova pergunta'), findsWidgets);
    expect(find.text('Enunciado da pergunta'), findsOneWidget);
    expect(find.text('Alternativa A'), findsOneWidget);
  });
}

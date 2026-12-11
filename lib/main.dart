import 'package:banco_perguntas/providers/banco_provider.dart';
import 'package:banco_perguntas/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final banco = BancoProvider();
  await banco.carregar();
  runApp(BancoPerguntasApp(banco: banco));
}

class BancoPerguntasApp extends StatelessWidget {
  const BancoPerguntasApp({super.key, required this.banco});
  final BancoProvider banco;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Banco de Perguntas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: HomeScreen(banco: banco),
    );
  }
}

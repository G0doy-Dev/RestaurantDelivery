import 'package:testefluttergodoy/banco/database_helper.dart';
import '../usuario.dart';

class UsuarioDAO {
  static Usuario usuarioLogado = Usuario();

  static Future<bool> autenticar(String usuario, String senha) async {
    final db = await DatabaseHelper.getDatabase();

    final resultado = await db.query(
      'tb_usuario',
      where: 'nm_login = ? AND ds_senha = ?',
      whereArgs: [usuario, senha],
    );

    // Se não encontrou, retorna false
    if (resultado.isEmpty) return false;

    var linha = resultado.first;

    usuarioLogado.codigo = linha['cd_usuario'] as int;
    usuarioLogado.nome = linha['nm_usuario'] as String;

    return true;
  }
}

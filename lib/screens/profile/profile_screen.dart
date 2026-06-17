import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Meu Perfil"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Header com Foto/Avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppTheme.primary,
              child: Text(
                "GF",
                style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Gabriel França",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text(
              "BTI @ UFRN | Founder Forja 3D",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Card de Negócios (Forja 3D)
            _buildProfileCard(
              context,
              title: "Forja 3D",
              subtitle: "Gestão de Impressão e Projetos",
              icon: Icons.precision_manufacturing,
              color: Colors.orange,
            ),
            
            const SizedBox(height: 15),

            // Configurações do App
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Configurações", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            const SizedBox(height: 10),
            
            ListTile(
              leading: const Icon(Icons.dark_mode_outlined),
              title: const Text("Modo Escuro"),
              subtitle: Text(isDark ? "Ativado" : "Desativado"),
              trailing: Switch(
                value: isDark,
                onChanged: (val) {
                  // Aqui futuramente podemos colocar a troca manual de tema
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("O app segue o tema do seu sistema Android.")),
                  );
                },
              ),
            ),
            
            const Divider(),
            
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("Sobre o FlowWallet"),
              subtitle: const Text("Versão 0.1.0 (BETA)"),
              onTap: () {},
            ),

            const SizedBox(height: 40),

            // Botão de Exportação (Útil para seu controle)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Relatório gerado com sucesso!")),
                  );
                },
                icon: const Icon(Icons.description_outlined),
                label: const Text("Exportar Dados (CSV)"),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: AppTheme.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context, {required String title, required String subtitle, required IconData icon, required Color color}) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
# FlowWallet 💜

**FlowWallet** é um aplicativo moderno de controle financeiro pessoal e empresarial desenvolvido em **Flutter**. Ele adota as melhores práticas de design da especificação **Material 3**, persistência de dados local segura e gerenciamento de estado reativo e eficiente.

Idealizado e desenvolvido com foco em prover clareza no orçamento mensal e no suporte ao controle financeiro de negócios (como a **Forja 3D**), o aplicativo apresenta uma interface limpa, fluida e repleta de recursos visuais.

---

## 📱 Telas do Aplicativo

<p align="center">
  <img src="assets/dashboard.png" width="30%" alt="Dashboard" />
  <img src="assets/transactions.png" width="30%" alt="Extrato" />
  <img src="assets/reports.png" width="30%" alt="Análise Mensal" />
</p>

---

## 🚀 Funcionalidades Principais

* **💳 Painel de Controle (Dashboard)**:
  * Exibição elegante do **Saldo Geral**, **Receitas (Incomes)** e **Despesas (Expenses)**.
  * Barra de filtros horizontais rápidos baseada nas categorias das transações.
  * Listagem dinâmica apresentando de forma ágil as últimas 5 transações realizadas.
  
* **🔍 Extrato Detalhado (Transações)**:
  * Histórico completo de movimentações agrupado de forma cronológica (**Hoje**, **Ontem** e datas anteriores).
  * Barra de busca em tempo real que filtra os registros instantaneamente por título ou categoria.

* **📊 Análise Mensal (Relatórios)**:
  * Gráfico de Rosca (*Donut Chart*) elegante e interativo para visualização de despesas utilizando o pacote `fl_chart`.
  * Seletor de mês/ano simplificado para navegação em históricos passados.
  * Barras de progresso com cores customizadas indicando a representatividade em porcentagem de cada categoria sobre o total gasto no mês.

* **👤 Perfil do Usuário**:
  * Detalhes sobre o desenvolvedor (Gabriel França - BTI @ UFRN).
  * Cartão de atalho integrado para a **Forja 3D** (Gestão de Impressão e Projetos).
  * Funcionalidade para **exportação de dados em formato CSV**, facilitando integrações externas com planilhas.
  * Seletor rápido de Modo Escuro integrado à preferência do sistema operacional.

* **➕ Cadastro Simplificado de Transações**:
  * Modal deslizante (*BottomSheet*) acessível via botão central flutuante (FAB).
  * Permite definir título, valor numérico, data personalizada, tipo (receita ou despesa), categoria e um ícone associado.

---

## 🛠️ Tecnologias Utilizadas

* **Framework:** [Flutter](https://flutter.dev) (SDK compatível com Dart `^3.11.0`)
* **Gerenciamento de Estado:** [Provider](https://pub.dev/packages/provider) (State management centralizado e desacoplado via `ChangeNotifier`)
* **Persistência Local:** [SharedPreferences](https://pub.dev/packages/shared_preferences) (Armazenamento em disco em formato JSON)
* **Gráficos Dinâmicos:** [fl_chart](https://pub.dev/packages/fl_chart) (Utilizado para renderização do gráfico de rosca na tela de relatórios)
* **Internacionalização:** [intl](https://pub.dev/packages/intl) (Formatadores de moeda em Real `R$` e datas para o padrão `pt_BR`)
* **Estilo Visual:** Material 3 com paleta de cores customizada em `AppTheme` (Indigo `#6366F1` como cor primária, Emerald `#10B981` para receitas e Red `#EF4444` para despesas).

---

## 📁 Estrutura de Pastas do Projeto

A arquitetura do projeto segue uma divisão modular organizada da seguinte forma:

```text
lib/
├── core/
│   └── app_theme.dart          # Definições de temas claros/escuros, cores e tipografia (Roboto)
├── models/
│   └── transaction_model.dart  # Modelo de dados da Transação e métodos de serialização JSON
├── provider/
│   └── transaction_provider.dart # Gerenciador de estado global, computações de saldo e escrita/leitura em disco
├── screens/
│   ├── dashboard/
│   │   └── dashboard_screen.dart # Visão principal (cards de resumo financeiro e filtros rápidos)
│   ├── profile/
│   │   └── profile_screen.dart   # Visão do perfil, atalhos de negócios, switch de tema e exportação de CSV
│   ├── reports/
│   │   └── reports_screen.dart   # Visão analítica mensal (gráfico donut e porcentagens por categoria)
│   └── transactions/
│   │   └── transactions_screen.dart # Extrato completo com agrupador por data e barra de pesquisa
└── widgets/
    ├── add_transaction_modal.dart # BottomSheet de cadastro de nova movimentação
    ├── balance_card.dart          # Widget que exibe o saldo de forma destacada
    └── transaction_item.dart      # Item de linha para exibição estilizada de cada transação
```

---

## ⚙️ Como Instalar e Executar

### Pré-requisitos
Certifique-se de possuir o ambiente de desenvolvimento Flutter configurado na sua máquina:
* **Flutter SDK** configurado no path.
* Um emulador Android/iOS ou dispositivo móvel conectado via USB com depuração ativa.

### Executando a Aplicação
1. **Clone este repositório:**
   ```bash
   git clone <URL_DO_REPOSITORIO>
   cd flowallet
   ```

2. **Obtenha as dependências do projeto:**
   ```bash
   flutter pub get
   ```

3. **Execute o aplicativo no dispositivo configurado:**
   ```bash
   flutter run
   ```

---

## ✏️ Autoria e Licença

Este aplicativo foi idealizado para auxiliar no gerenciamento financeiro de forma flexível e integrada.

* **Desenvolvedor:** Gabriel França
* **Instituição:** Bacharelado em Tecnologia da Informação (BTI) – UFRN (Universidade Federal do Rio Grande do Norte)
* **Negócio Relacionado:** Forja 3D (Gestão de Impressão e Projetos)

Sinta-se livre para enviar Pull Requests ou abrir Issues com sugestões de melhorias!

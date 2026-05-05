
# Documentação de Requisitos: FitLife

## 1. Introdução

### 1.1 Escopo do Produto
O aplicativo visa auxiliar usuários na manutenção de hábitos saudáveis através de uma interface responsiva, permitindo a gestão de atividades físicas (pendentes e concluídas) e visualização de um dashboard de progresso em tempo real.

---

## 2. Descrição Geral
### 2.1 Funções do Produto
* **Gestão de Atividades:** Listagem, conclusão e histórico de exercícios.
* **Dashboard de Métricas:** Visualização de indicadores como calorias, tempo de treino e progresso de metas.
* **Configurações Personalizadas:** Ajustes de perfil, metas e preferências de interface.

### 2.2 Características dos Usuários
Indivíduos interessados em fitness e bem-estar que buscam uma ferramenta simples e funcional para organizar sua rotina de treinos.

---

## 3. Requisitos do Sistema 

### 3.1 Requisitos Funcionais (RF)
* **RF01 - Tela de Boas-vindas:** O sistema deve apresentar uma tela inicial com nome do app, slogan, ilustração e botão de início.
* **RF02 - Gerenciamento de Estado (Provider):** O sistema deve utilizar o `Provider` para sincronizar as listas de atividades e métricas do dashboard globalmente.
* **RF03 - Navegação Multimodal:** Deve permitir navegação via `Drawer`, `BottomNavigationBar` e `TabBarView`.
* **RF04 - Registro de Exercícios:** O usuário deve poder marcar atividades como "concluídas", movendo-as automaticamente de lista via `ChangeNotifier`.
* **RF05 - Dashboard Dinâmico:** Exibição de métricas calculadas automaticamente com base nas atividades concluídas.

### 3.2 Requisitos Não Funcionais (RNF)
* **RNF01 - Responsividade:** A interface deve se adaptar a diferentes tamanhos de tela (Layout Responsivo).
* **RNF02 - Organização de Código:** O projeto deve seguir o padrão de separação de responsabilidades (Models, Providers, Screens, Widgets).
* **RNF03 - Usabilidade:** Uso de `ListView` para listas longas e `GridView` para painéis de indicadores para melhor experiência visual.

---

## 4. Arquitetura do Protótipo (Flutter)

### 4.1 Estrutura de Telas
1.  **Welcome Screen:** `Scaffold` com `Image` e `ElevatedButton`.
2.  **Activities Screen:** `TabBarView` contendo:
    * *Aba Pendentes:* `ListView.builder` com itens acionáveis.
    * *Aba Concluídas:* `ListView` de histórico.
3.  **Dashboard Screen:** `GridView.count` para exibição de cards de métricas (Calorias, % de Meta, Tempo).
4.  **Settings Screen:** Interface de ajustes com persistência de estado via `Provider`.

### 4.2 Fluxo de Dados (Provider)
O `ActivityProvider` será o coração da aplicação, contendo:
* `List<Activity> _pending;`
* `List<Activity> _completed;`
* Método `completeActivity(index)` que dispara `notifyListeners()`.

---

## 5. Capacidades e Conhecimentos (Avaliação)

### 5.1 Técnica
* Domínio do ciclo de vida do estado com `Provider`.
* Implementação de widgets estruturais avançados (`Drawer`, `TabBar`).

### 5.2 Socioemocional
* **Organização:** Refletida na arquitetura de pastas limpa.
* **Disciplina e Foco:** Entrega de um protótipo que atende rigorosamente aos critérios de saúde e funcionalidade solicitados.

---

# FastLocation

App de consulta de endereços via CEP para os entregadores da FastDelivery.

## 📋 Sobre o Projeto

O FastLocation é um aplicativo móvel desenvolvido para otimizar o serviço de entregas da empresa FastDelivery. O app permite que entregadores consultem endereços através do CEP de forma rápida e eficiente, evitando atrasos nas entregas devido a divergências nos endereços informados.

## ✨ Funcionalidades

- **Consulta de CEP**: Busca endereços completos através do CEP
- **Histórico de consultas**: Armazena localmente as consultas realizadas
- **Último endereço consultado**: Acesso rápido ao último endereço pesquisado
- **Integração com mapas**: Abertura do endereço no aplicativo de mapa padrão
- **Interface intuitiva**: Design focado na facilidade de uso durante entregas

## 🛠️ Tecnologias Utilizadas

- **Flutter**: Framework para desenvolvimento multiplataforma
- **MobX**: Gerenciamento de estado reativo
- **Hive**: Banco de dados local para armazenamento offline
- **Dio**: Cliente HTTP para comunicação com APIs
- **ViaCEP**: API pública para consulta de CEPs
- **Map Launcher**: Integração com aplicativos de mapa
- **Geocoding**: Conversão de endereços em coordenadas

## 📱 Estrutura do Projeto

```
lib/
├── main.dart
└── src/
    ├── http/                    # Configuração HTTP
    ├── routes/                  # Rotas do aplicativo
    ├── shared/                  # Componentes compartilhados
    │   ├── colors/              # Paleta de cores
    │   ├── components/          # Widgets reutilizáveis
    │   ├── metrics/             # Constantes de espaçamento
    │   └── storage/             # Configuração de armazenamento
    └── modules/
        ├── initial/             # Tela de inicialização
        ├── home/                # Módulo principal
        │   ├── components/      # Componentes específicos
        │   ├── controller/      # Controladores MobX
        │   ├── model/           # Modelos de dados
        │   ├── page/            # Páginas do módulo
        │   ├── repositories/    # Repositórios de dados
        │   └── service/         # Serviços de negócio
        └── history/             # Módulo de histórico
            ├── controller/      # Controladores MobX
            └── page/            # Páginas do módulo
```

## 🚀 Como Executar

### Pré-requisitos

- Flutter SDK (3.9.2 ou superior)
- Android Studio / VS Code
- Dispositivo Android ou iOS / Emulador

### Instalação

1. Clone o repositório:
```bash
git clone <url-do-repositorio>
cd Fast_Location
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Gere os arquivos necessários:
```bash
flutter packages pub run build_runner build
```

4. Execute o aplicativo:
```bash
flutter run
```

## 📦 Dependências Principais

- `dio: ^4.0.6` - Cliente HTTP
- `flutter_mobx: ^2.0.4` - Integração MobX com Flutter
- `mobx: ^2.0.6+1` - Gerenciamento de estado
- `hive: ^2.1.0` - Banco de dados local
- `hive_flutter: ^1.1.0` - Integração Hive com Flutter
- `path_provider: ^2.0.2` - Acesso aos diretórios do sistema
- `map_launcher: ^3.3.0` - Abertura de mapas
- `geocoding: ^2.1.1` - Geocodificação

## 🏗️ Dependências de Desenvolvimento

- `mobx_codegen: ^2.0.1+3` - Geração de código MobX
- `build_runner: ^2.0.5` - Executor de builds
- `hive_generator: ^2.0.0` - Gerador de adaptadores Hive

## 📖 Como Usar

1. **Tela Inicial**: O app abre com uma animação de carregamento
2. **Consulta de CEP**: Digite um CEP válido e toque em "Consultar"
3. **Visualização**: O endereço encontrado será exibido na tela
4. **Histórico**: Acesse o histórico através do ícone no canto superior direito
5. **Mapa**: Toque em "Abrir no mapa" para visualizar a localização

## 🔧 Configurações Adicionais

### Android
- Permissão de internet já configurada
- Suporte a partir do Android API 21 (Android 5.0)

### iOS
- Permissão de internet já configurada
- Suporte a partir do iOS 11.0

## 🧪 Testes

Execute os testes com:
```bash
flutter test
```

## 📄 Licença

Este projeto foi desenvolvido como parte de um sistema acadêmico para a disciplina de Desenvolvimento de Sistemas Móveis e Distribuídos.

## 👥 Contribuindo

Para contribuir com o projeto:

1. Faça um fork do repositório
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📞 Suporte

Para questões relacionadas ao projeto, entre em contato através dos canais acadêmicos apropriados.

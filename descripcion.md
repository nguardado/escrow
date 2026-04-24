Proyecto Escrow DApp - Guía para Estudiantes

Objetivo del Proyecto

Crear una aplicación descentralizada (DApp) completa para realizar intercambios seguros de tokens ERC20 utilizando un contrato inteligente de escrow. El proyecto incluye:


Smart Contract: Contrato Escrow en Solidity que gestiona operaciones de intercambio de tokens
Frontend Web: Aplicación Next.js que permite interactuar con el contrato
Integración Web3: Conexión con MetaMask usando ethers.js
Funcionalidades Principales


Agregar Tokens: El owner puede autorizar qué tokens ERC20 se pueden intercambiar
Crear Operación: Usuario 1 deposita Token A y solicita Token B a cambio
Completar Operación: Usuario 2 proporciona Token B y recibe Token A
Cancelar Operación: Usuario 1 puede cancelar y recuperar sus tokens
Visualizar Estado: Panel de debug para ver balances y operaciones activas

Arquitectura del Proyecto

90_escrow/
├── sc/                          # Smart Contracts (Foundry)
│   ├── src/
│   │   └── Escrow.sol          # Contrato principal
│   ├── script/
│   │   └── Deploy.s.sol        # Script de deployment
│   └── test/
│       └── Escrow.t.sol        # Tests del contrato
│
├── web/                         # Frontend (Next.js 14)
│   ├── app/
│   │   └── page.tsx            # Página principal
│   ├── components/
│   │   ├── ConnectButton.tsx   # Conectar wallet
│   │   ├── AddToken.tsx        # Agregar tokens permitidos
│   │   ├── CreateOperation.tsx # Crear operación de swap
│   │   ├── OperationsList.tsx  # Lista de operaciones
│   │   └── BalanceDebug.tsx    # Debug de balances
│   └── lib/
│       ├── ethereum.tsx        # Context provider de Ethereum
│       └── contracts.ts        # ABIs y direcciones
│
├── deploy.sh                    # Script de deployment automático
└── README_ESTUDIANTE.md        # Este archivo

Flujo de Uso Típico

1. Setup del Entorno


# Terminal 1: Iniciar Anvil (blockchain local)
anvil

# Terminal 2: Desplegar contratos
cd /path/to/90_escrow
./deploy.sh

# Terminal 3: Iniciar frontend
cd web
npm install
npm run dev


2. Configurar MetaMask


Agregar red local: http://localhost:8545, Chain ID: 31337
Importar las 3 cuentas de test usando sus private keys (mostradas por Anvil)

3. Usar la DApp

Como Owner (Cuenta 0):

Conectar wallet
Agregar tokens permitidos (TokenA y TokenB ya están desplegados)
Ver que aparecen en la lista

Como Usuario 1 (Cuenta 0):

Crear operación: Ofrecer 100 TKA por 50 TKB
Aprobar y confirmar en MetaMask (2 transacciones)
Ver la operación en la lista como "Active"

Como Usuario 2 (Cuenta 1 o 2):

Cambiar de cuenta en MetaMask
Ver la operación creada por Usuario 1
Click en "Complete Operation"
Aprobar y confirmar en MetaMask (2 transacciones)
Ver que la operación cambia a "Closed"
Verificar en BalanceDebug que los tokens se intercambiaron

Cancelación (Usuario 1):

Si no se completó, Usuario 1 puede cancelar
Click en "Cancel Operation"
Los tokens regresan al creador

Tecnologías Utilizadas

Solidity 0.8.13: Lenguaje de smart contracts
Foundry: Framework para desarrollo y testing de contratos
OpenZeppelin: Librerías estándar (Ownable, ReentrancyGuard, IERC20)
Next.js 14: Framework de React con App Router
TypeScript: Tipado estático
Ethers.js v6: Librería para interactuar con Ethereum
Tailwind CSS v4: Estilos
MetaMask: Wallet de navegador
Conceptos Clave Aprendidos

Smart Contracts

Patrón Escrow para intercambios seguros
Control de acceso con Ownable
Protección contra reentrancy
Gestión de tokens ERC20
Eventos para tracking
Modifiers personalizados

Frontend Web3

Conexión con wallet (MetaMask)
Firma de transacciones
Lectura de estado del contrato (view functions)
Escritura en blockchain (transacciones)
Manejo de aprobaciones ERC20
Auto-refresh de datos

Flujo de Trabajo

Deployment automatizado
Testing de contratos
Gestión de direcciones de contratos
Debugging con balance tracking
Manejo de múltiples cuentas

Troubleshooting Común

Error: "could not decode result data"

Causa: Intentar llamar getAllowedTokens() o getAllOperations() cuando el array está vacío.
Solución: Agregar try-catch y usar array vacío como fallback.
Error: "Cannot complete your own operation"

Causa: Intentar completar una operación que tu mismo creaste.
Solución: Cambiar de cuenta en MetaMask antes de completar.
Error: "Insufficient allowance"

Causa: No se aprobó el token antes de crear/completar la operación.
Solución: Los componentes ya manejan approve automáticamente.
Error: "Operation is not active"

Causa: Intentar completar/cancelar una operación ya cerrada.
Solución: Refrescar la lista de operaciones.
MetaMask no se conecta

Causa: Red incorrecta o cuentas no importadas.
Solución: Verificar que MetaMask está en localhost:8545 con Chain ID 31337.
Siguientes Pasos / Mejoras Posibles

Agregar fees: Cobrar una comisión por cada swap
Expiración temporal: Operaciones que expiren después de X tiempo
Ofertas parciales: Permitir completar solo parte de una operación
Sistema de reputación: Rating de usuarios
Notificaciones: Alertas cuando se completa una operación
Filtros y búsqueda: Buscar operaciones por token
Historial: Ver operaciones completadas/canceladas
Multi-chain: Desplegar en múltiples redes
Tests E2E: Usar Playwright o Cypress
Subgraph: Indexar eventos con The Graph
Recursos Adicionales

Foundry Book: https://book.getfoundry.sh/
Ethers.js Docs: https://docs.ethers.org/v6/
OpenZeppelin: https://docs.openzeppelin.com/
Next.js: https://nextjs.org/docs
Solidity by Example: https://solidity-by-example.org/
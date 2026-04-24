# Escrow DApp

Este es un proyecto completo de una aplicación descentralizada (DApp) para realizar intercambios seguros de tokens ERC20 utilizando un contrato inteligente de escrow.

## Estructura del Proyecto

El proyecto está dividido en dos partes principales:
- `sc/`: Smart Contracts desarrollados con Foundry. Contiene el contrato principal `Escrow.sol`.
- `web/`: Frontend desarrollado con Next.js 14, Tailwind CSS y Ethers.js v6.

## Funcionalidades
- **Agregar Tokens:** El propietario puede autorizar qué tokens ERC20 se pueden intercambiar.
- **Crear Operación:** Un usuario puede depositar un Token A y solicitar un Token B a cambio.
- **Completar Operación:** Otro usuario puede proporcionar el Token B y recibir el Token A, cerrando el trato.
- **Cancelar Operación:** El creador de la operación puede cancelarla y recuperar sus tokens si aún no ha sido completada.
- **Panel de Debug:** Para visualizar estados, balances y operaciones activas.

## Requisitos Previos
- [Node.js](https://nodejs.org/) (v18 o superior)
- [Foundry](https://book.getfoundry.sh/getting-started/installation) (Forge, Anvil, Cast)
- [MetaMask](https://metamask.io/) u otra wallet compatible instalada en el navegador.

## Configuración Inicial

1. **Iniciar la blockchain local:**
   ```bash
   anvil
   ```

2. **Desplegar contratos:**
   ```bash
   cd sc
   forge install
   forge build
   # Ejecutar script de deployment
   ```

3. **Iniciar Frontend:**
   ```bash
   cd web
   npm install
   npm run dev
   ```

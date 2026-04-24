## ⚠️ Errores Comunes a Evitar
- ❌ Hardcodear claves privadas o URLs de RPC en código público o commits.
- ❌ Subir carpetas como `lib/`, `cache/`, `out/`, `broadcast/`, `.next/` o `node_modules/` a git (asegurar un buen `.gitignore`).
- ❌ No validar información en todos los niveles (Frontend y Smart Contract).
- ❌ Ignorar vulnerabilidades comunes en Solidity como ataques de Reentrancy, especialmente al interactuar con tokens ERC20 externos. Usar siempre `ReentrancyGuard`.
- ❌ No verificar el allowance (aprobación) de tokens antes de intentar transferirlos en el contrato Escrow.
- ❌ No probar casos límite (edge cases) como operaciones parcialmente completadas, cancelaciones y expiraciones de operaciones en los tests.
- ❌ Crear una UI no responsiva (debe ser adaptable a móviles y PC).
- ❌ Hacer commits sin mensaje descriptivo.
- ❌ Dejar código no comentado; usar especialmente NatSpec para las funciones clave del Smart Contract.
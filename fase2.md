Fase 2: Smart Contract

Prompt sugerido:

Crea el contrato Escrow.sol con estas funcionalidades:
- Heredar de Ownable y ReentrancyGuard de OpenZeppelin
- addToken(address): solo owner puede agregar tokens permitidos
- createOperation(tokenA, tokenB, amountA, amountB): crear operación de swap
  * Transferir tokenA del usuario al contrato
  * Guardar la operación como activa
- completeOperation(operationId): completar swap
  * Transferir tokenB del usuario2 al usuario1
  * Transferir tokenA del contrato al usuario2
  * Solo puede completarla alguien diferente al creador
- cancelOperation(operationId): cancelar operación
  * Devolver tokenA al creador
  * Solo el creador puede cancelar
- getAllowedTokens(): retornar lista de tokens permitidos
- getAllOperations(): retornar todas las operaciones

Incluye eventos para TokenAdded, OperationCreated, OperationCompleted, OperationCancelled
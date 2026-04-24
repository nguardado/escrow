// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "openzeppelin-contracts/contracts/access/Ownable.sol";
import "openzeppelin-contracts/contracts/utils/ReentrancyGuard.sol";
import "openzeppelin-contracts/contracts/token/ERC20/IERC20.sol";

/**
 * @title Escrow
 * @dev Contrato para el intercambio seguro de tokens ERC20 entre dos partes.
 */
contract Escrow is Ownable, ReentrancyGuard {
    
    enum OperationState { Active, Completed, Cancelled }

    struct Operation {
        uint256 id;
        address creator;
        address tokenA;
        address tokenB;
        uint256 amountA;
        uint256 amountB;
        OperationState state;
    }

    // State Variables
    mapping(address => bool) public isAllowedToken;
    address[] public allowedTokens;
    
    Operation[] public operations;

    // Events
    event TokenAdded(address indexed token);
    event OperationCreated(uint256 indexed id, address indexed creator, address tokenA, address tokenB, uint256 amountA, uint256 amountB);
    event OperationCompleted(uint256 indexed id, address indexed completer);
    event OperationCancelled(uint256 indexed id);

    constructor() Ownable(msg.sender) {}

    // Modifiers
    modifier onlyAllowedToken(address token) {
        require(isAllowedToken[token], "Token not allowed");
        _;
    }

    /**
     * @dev Permite al owner agregar un token a la lista de permitidos
     * @param token Dirección del token ERC20
     */
    function addToken(address token) external onlyOwner {
        require(token != address(0), "Invalid token address");
        require(!isAllowedToken[token], "Token already allowed");
        
        isAllowedToken[token] = true;
        allowedTokens.push(token);
        
        emit TokenAdded(token);
    }

    /**
     * @dev Crea una operación de swap donde el creador deposita tokenA y pide tokenB a cambio
     */
    function createOperation(address tokenA, address tokenB, uint256 amountA, uint256 amountB) 
        external 
        nonReentrant 
        onlyAllowedToken(tokenA) 
        onlyAllowedToken(tokenB) 
    {
        require(amountA > 0 && amountB > 0, "Amounts must be > 0");
        require(tokenA != tokenB, "Tokens must be different");

        // Regla: Verificar allowance antes de transferir
        require(IERC20(tokenA).allowance(msg.sender, address(this)) >= amountA, "Insufficient allowance for TokenA");

        uint256 operationId = operations.length;
        
        operations.push(Operation({
            id: operationId,
            creator: msg.sender,
            tokenA: tokenA,
            tokenB: tokenB,
            amountA: amountA,
            amountB: amountB,
            state: OperationState.Active
        }));

        // Transferir tokenA del creador al contrato Escrow
        bool success = IERC20(tokenA).transferFrom(msg.sender, address(this), amountA);
        require(success, "Transfer of TokenA failed");

        emit OperationCreated(operationId, msg.sender, tokenA, tokenB, amountA, amountB);
    }

    /**
     * @dev Un usuario diferente al creador completa la operación pagando el tokenB solicitado
     */
    function completeOperation(uint256 operationId) external nonReentrant {
        require(operationId < operations.length, "Invalid operation id");
        Operation storage op = operations[operationId];
        
        require(op.state == OperationState.Active, "Operation not active");
        require(msg.sender != op.creator, "Cannot complete your own operation");

        // Regla: Verificar allowance del tokenB que el usuario2 va a pagar
        require(IERC20(op.tokenB).allowance(msg.sender, address(this)) >= op.amountB, "Insufficient allowance for TokenB");

        op.state = OperationState.Completed;

        // 1. Transferir tokenB del usuario2 (msg.sender) al usuario1 (creador)
        bool successB = IERC20(op.tokenB).transferFrom(msg.sender, op.creator, op.amountB);
        require(successB, "Transfer of TokenB failed");

        // 2. Transferir tokenA del contrato al usuario2 (msg.sender)
        bool successA = IERC20(op.tokenA).transfer(msg.sender, op.amountA);
        require(successA, "Transfer of TokenA failed");

        emit OperationCompleted(operationId, msg.sender);
    }

    /**
     * @dev El creador cancela su operación y recupera sus tokens
     */
    function cancelOperation(uint256 operationId) external nonReentrant {
        require(operationId < operations.length, "Invalid operation id");
        Operation storage op = operations[operationId];
        
        require(op.state == OperationState.Active, "Operation not active");
        require(msg.sender == op.creator, "Only creator can cancel");

        op.state = OperationState.Cancelled;

        // Devolver tokenA del contrato al creador
        bool success = IERC20(op.tokenA).transfer(op.creator, op.amountA);
        require(success, "Transfer of TokenA failed");

        emit OperationCancelled(operationId);
    }

    /**
     * @dev Retorna la lista de todos los tokens permitidos
     */
    function getAllowedTokens() external view returns (address[] memory) {
        return allowedTokens;
    }

    /**
     * @dev Retorna todas las operaciones creadas
     */
    function getAllOperations() external view returns (Operation[] memory) {
        return operations;
    }
}

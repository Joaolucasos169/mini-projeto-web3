// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MeuTokenSimples {
    string public name = "Meu Primeiro Token";
    string public symbol = "MPT";
    
    // Guarda o saldo de cada carteira
    mapping(address => uint256) public balances;

    // Quando o contrato nasce, quem criou ganha 1000 tokens
    constructor() {
        balances[msg.sender] = 1000;
    }

    // Função para enviar tokens para outra carteira
    function transfer(address _para, uint256 _quantidade) public {
        require(balances[msg.sender] >= _quantidade, "Saldo insuficiente para enviar");
        
        balances[msg.sender] -= _quantidade;
        balances[_para] += _quantidade;
    }
}
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ResponseTrap {
    
    address public owner;
    
    event TrapTriggered(bool suspicious, bytes response);
    
    modifier onlyOwner() {
        require(msg.sender == owner);
        _;
    }
    
    constructor() {
        owner = msg.sender;
    }
    
    function handleTrapResponse(bool shouldRespond, bytes memory response) external onlyOwner {
        if (shouldRespond) {
            emit TrapTriggered(true, response);
            
        } else {
            emit TrapTriggered(false, response);
        }
    }
}
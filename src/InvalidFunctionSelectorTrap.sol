// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

contract InvalidFunctionSelectorTrap is ITrap {
    
    constructor() {}
    
    function collect() external view returns (bytes memory) {
        bytes4[] memory validSelectors = new bytes4[](10);
        
        validSelectors[0] = 0xa9059cbb; // transfer(address,uint256)
        validSelectors[1] = 0x095ea7b3; // approve(address,uint256)
        validSelectors[2] = 0x23b872dd; // transferFrom(address,address,uint256)
        validSelectors[3] = 0x70a08231; // balanceOf(address)
        validSelectors[4] = 0xdd62ed3e; // allowance(address,address)
        validSelectors[5] = 0xd505accf; // permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
        validSelectors[6] = 0x18160ddd; // totalSupply()
        validSelectors[7] = 0x06fdde03; // name()
        validSelectors[8] = 0x95d89b41; // symbol()
        validSelectors[9] = 0x313ce567; // decimals()
        
        return abi.encode(validSelectors);
    }
    
    function shouldRespond(bytes[] calldata data) external pure returns (bool, bytes memory) {
        if (data.length == 0) {
            return (false, abi.encode("No data provided"));
        }
        
        bytes calldata callData = data[0];
        
        if (callData.length < 4) {
            return (true, abi.encode("SUSPICIOUS: Calldata too short for valid function selector"));
        }
        
        bytes4 selector = bytes4(callData[0]) | (bytes4(callData[1]) >> 8) | (bytes4(callData[2]) >> 16) | (bytes4(callData[3]) >> 24);
        
        bytes4[10] memory validSelectors = [
            bytes4(0xa9059cbb), // transfer(address,uint256)
            bytes4(0x095ea7b3), // approve(address,uint256)
            bytes4(0x23b872dd), // transferFrom(address,address,uint256)
            bytes4(0x70a08231), // balanceOf(address)
            bytes4(0xdd62ed3e), // allowance(address,address)
            bytes4(0xd505accf), // permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
            bytes4(0x18160ddd), // totalSupply()
            bytes4(0x06fdde03), // name()
            bytes4(0x95d89b41), // symbol()
            bytes4(0x313ce567)  // decimals()
        ];
        
        for (uint i = 0; i < validSelectors.length; i++) {
            if (selector == validSelectors[i]) {
                return (false, abi.encode("Valid function selector detected"));
            }
        }
        
        return (true, abi.encode(
            "SUSPICIOUS: Invalid function selector detected",
            selector,
            "This may be an attempt to exploit fallback functions or use fake selectors"
        ));
    }
}
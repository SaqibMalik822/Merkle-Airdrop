// SPDX-License-Identifier:MIT
import {ERC20} from "lib/openzepplin-contracts/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "lib/openzepplin-contracts/contracts/access/Ownable.sol";

pragma solidity ^0.8.30;

contract BegalToken is ERC20, Ownable{

    constructor() ERC20("Begal", "BL") Ownable(){
    }

    function mint(address to, uint256 ammount) external onlyOwner() {
        _mint(to, ammount);
    }
    
}
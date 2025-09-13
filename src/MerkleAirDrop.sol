// SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;
import {IERC20, SafeERC20} from "lib/openzepplin-contracts/contracts/token/ERC20/utils/SafeERC20.sol";
import {MerkleProof} from "lib/openzepplin-contracts/contracts/utils/cryptography/MerkleProof.sol";
contract MerkleAirdrop{
    // some list of addresses. 
    // allow someone in the list to claim the tokens.
    using SafeERC20 for IERC20;
    error MerkleAirdrop_invalidProof();
    error MerkleAirdrop_hasAlreadyClamed();

    event clam(address account, uint256 ammount);

    address[] clamers;
    bytes32 private immutable i_merkleRoot;
    IERC20 private immutable i_AirdropToken;
    mapping (address clamer => bool clamed) private s_hasClamed;
    // merkle proof

    constructor(bytes32 merkleRoot, IERC20 AirdropToken){

    }

    function calim(address account, uint256 ammount, bytes32[] calldata merkleProof) external{
       if(s_hasClamed[account]){
        revert MerkleAirdrop_hasAlreadyClamed();
       }
       bytes32 leaf = keccak256(bytes.concat(keccak256(abi.encode(account, ammount))));
       if(!MerkleProof.verify(merkleProof, i_merkleRoot, leaf)){
            revert MerkleAirdrop_invalidProof();
        }
        s_hasClamed[account] = true;
        emit clam(account, ammount);
        i_AirdropToken.safeTransfer(account, ammount);
    }

}
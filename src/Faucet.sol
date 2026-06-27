// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract Faucet is Ownable{
    IERC20 public immutable  TOKEN;
     mapping(address => uint256) public lastClaimTime;
        uint256  public cooldownTime=24 hours;
        uint256 public claimAmount=1_000 * 10 **18;
    constructor(address tokenaddress)Ownable(msg.sender){
        TOKEN = IERC20(tokenaddress);
    }

    function claim() public {
    
        require(TOKEN.balanceOf(address(this)) >=claimAmount,"Faucet is Empty");
        //checks
        require( block.timestamp - lastClaimTime[msg.sender] >= cooldownTime," come back later");
        // EFFECTS
        lastClaimTime[msg.sender]=block.timestamp;
// not += you want to set it not add it
        //Interactions]
        require(TOKEN.transfer(msg.sender,claimAmount),"Transfer Failed");
        
         }

    function drain() public onlyOwner{
        uint256 balance=TOKEN.balanceOf(address(this));
        require(TOKEN.transfer(msg.sender,balance),"Transfer Failed");
        }

}
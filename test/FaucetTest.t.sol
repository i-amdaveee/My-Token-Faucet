// SPDX-License-Identifier:MIT
pragma solidity ^0.8.20;


import {Test} from "forge-std/Test.sol";

import {Token} from "../src/Token.sol";
import { Faucet} from "../src/Faucet.sol";

contract FaucetTest is Test{

    Token token;
    Faucet faucet;
    address owner=makeAddr("owner");
    address user=makeAddr("user");

    function setUp() public{
    vm.startPrank(owner);
    token=new Token("TestToken","TST", 1_000_000);

    
    faucet=new Faucet(address(token));

    
    token.transfer(address(faucet), 1_000_000 *10**18);

    vm.warp(1 days);

    vm.stopPrank();
    }
   function test_userCanClaim() public{
    vm.prank(user);
    faucet.claim();
    assertEq(token.balanceOf(user),faucet.claimAmount());
   }
  function test_Userclaimtwice() public {

    vm.prank(user);
    faucet.claim();
    vm.expectRevert();// if i warp time it will work tho
    vm.prank(user);
    faucet.claim();
    
  }


  function test_Ownercandrain() public{
     uint256 faucetbalance=token.balanceOf(address(faucet));
    vm.prank(owner);
    faucet.drain();
    assertEq(token.balanceOf(owner),faucetbalance);

    //this will always rwult in 1000000 uless i prank a claim call 
    }
   function test_RevertswhenNonOwnerdrains() public{
    vm.prank(user);
    vm.expectRevert();
    faucet.drain();

   }

  function test_Usercanclaim_againafterCooldown() public{

    vm.prank(user);
    faucet.claim();
    vm.warp(block.timestamp+ 24 hours);
    vm.prank(user);
    faucet.claim();
    assertEq(token.balanceOf(user), 2*faucet.claimAmount());
  }
}
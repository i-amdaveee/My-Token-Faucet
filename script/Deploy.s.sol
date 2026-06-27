// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20 ;

import {Script} from "forge-std/Script.sol";
import {Token} from "../src/Token.sol";
import {Faucet} from "../src/Faucet.sol";

contract Deploy is Script{

   function run() external {
      uint256 deployerkey = vm.envUint("PRIVATE_KEY");

      vm.startBroadcast(deployerkey);
      Token token=new Token( "TestToken" ,"TST" , 1_000_000);
      Faucet faucet=new Faucet(address(token));

      token.transfer(address(faucet), 1_000_000 * 10 **18);


      vm.stopBroadcast();     
   }
}


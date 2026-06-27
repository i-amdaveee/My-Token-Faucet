// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Token} from "../src/Token.sol";

contract TSTtoken is Test {
    Token token;
    address deployer=makeAddr("deployer");

    function setUp() public{
        vm.prank(deployer);
        token = new Token("TestToken","TST",1_000_000);
    }

    function test_deployerReceivesInitialSupply() public view {
        assertEq(token.balanceOf(deployer),token.totalSupply());
    }
}

// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {ThunderCatNft} from "../src/ThunderCatNft.sol";

contract ThunderCatNftScript is Script {
    function setUp() public {}

    function run() public {
        uint256 mintPrice = 500 ether;
        address owner = 0xb79Bf553821FDd407284377397D680C271c62b16;
        string
            memory baseUri = "ipfs://bafybeibi5qt57nn7wdgspr3eiveo7zw5dsppixlc6voa33p4xtqjlc35vm/";
        vm.startBroadcast();
        new ThunderCatNft(mintPrice, owner, baseUri);
        vm.stopBroadcast();
    }
}

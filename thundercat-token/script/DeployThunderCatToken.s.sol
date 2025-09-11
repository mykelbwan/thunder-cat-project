// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

import {Script} from "forge-std/Script.sol";
import {ThunderCatToken} from "../src/ThunderCatToken.sol";

contract DeployThunderCatToken is Script {
    function run() public returns (ThunderCatToken) {
        address initialOwner = msg.sender;
        string memory name = "THUNDER CAT";
        string memory symbol = "THC";
        uint256 mintAmount = 0;
        vm.startBroadcast();
        ThunderCatToken thunderCatToken = new ThunderCatToken(
            initialOwner,
            name,
            symbol,
            mintAmount
        );
        vm.stopBroadcast();
        return thunderCatToken;
    }
}
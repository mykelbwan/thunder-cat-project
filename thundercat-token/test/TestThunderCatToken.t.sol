// SPDX-License-Identifier: MIT
pragma solidity ^0.8.4;

import {Test} from "forge-std/Test.sol";
import {console2} from "forge-std/console2.sol";
import {ThunderCatToken} from "../src/ThunderCatToken.sol";
import {DeployThunderCatToken} from "../script/DeployThunderCatToken.s.sol";

contract TestThunderCatToken is Test {
    ThunderCatToken public thunderCatToken;

    address tester1 = makeAddr("tester1");
    address tester2 = makeAddr("tester2");

    function setUp() public {
        DeployThunderCatToken deployThunderCatToken = new DeployThunderCatToken();

        thunderCatToken = deployThunderCatToken.run();
    }

    function testTransferFromNonWlAddressToNonWlAddress_expectRevert() public {
        thunderCatToken.mint(tester1, 2);

        thunderCatToken.pause();

        vm.prank(tester1);

        vm.expectRevert();
        thunderCatToken.transfer(tester2, 2);
    }

    function testTransferFromWlAddress_success() public {
        thunderCatToken.setWhitelist(tester1, true);

        thunderCatToken.pause();

        thunderCatToken.mint(tester1, 2);

        vm.prank(tester1);

        thunderCatToken.transfer(tester2, 2);

        assertEq(thunderCatToken.balanceOf(tester2), 2);
    }

    function testTransferToWlAddress_success() public {
        thunderCatToken.setWhitelist(tester1, true);

        thunderCatToken.pause();

        thunderCatToken.mint(tester2, 2);

        vm.prank(tester2);

        thunderCatToken.transfer(tester1, 2);

        assertEq(thunderCatToken.balanceOf(tester1), 2);
    }

    function testMintOverMaxSupply_expectRevert() public {
        uint256 initialSupply = thunderCatToken.totalSupply();
        uint256 maxSupply = thunderCatToken.maxSupply();

        // Mint up to max supply (minus initial supply if any)
        if (maxSupply > initialSupply) {
            thunderCatToken.mint(tester1, maxSupply - initialSupply);
        }

        // Attempt to mint one more token, expecting revert
        vm.expectRevert();
        thunderCatToken.mint(tester1, 1);
    }
}

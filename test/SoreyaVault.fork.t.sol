// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

import {Test} from "forge-std/Test.sol";
import {SoreyaVault, IToken} from "../src/SoreyaVault.sol";

/// Against the real $SORE on a fork: forge test --match-contract SoreyaVaultFork --fork-url https://rpc.xlayer.tech
contract SoreyaVaultForkTest is Test {
    address constant SORE = 0xBE8BD43cF1258C0Eb0fFB162c68c2De209434d9f;
    address constant CREATOR = 0x001Ded8c50a864eB4ec9B8C45715505d42B37103;
    SoreyaVault v;
    address user = makeAddr("user");

    function setUp() public {
        if (block.chainid != 196) vm.skip(true);
        v = new SoreyaVault(SORE, CREATOR);
        deal(SORE, user, 1_000e18);
        vm.prank(user);
        IToken(SORE).transfer(address(v), 600e18);
    }

    function test_creatorBurnsEverything() public {
        uint256 dead = IToken(SORE).balanceOf(v.DEAD());
        vm.expectEmit(address(v));
        emit SoreyaVault.Burned(600e18);
        vm.prank(CREATOR);
        v.burn();
        assertEq(IToken(SORE).balanceOf(address(v)), 0);
        assertEq(IToken(SORE).balanceOf(v.DEAD()), dead + 600e18);
        vm.prank(CREATOR);
        vm.expectRevert(SoreyaVault.NothingToBurn.selector);
        v.burn();
    }

    function testFuzz_nobodyElseCan(address who) public {
        vm.assume(who != CREATOR);
        vm.prank(who);
        vm.expectRevert(SoreyaVault.NotCreator.selector);
        v.burn();
    }

    function test_badAddresses() public {
        vm.expectRevert(SoreyaVault.BadAddress.selector);
        new SoreyaVault(user, CREATOR);
        vm.expectRevert(SoreyaVault.BadAddress.selector);
        new SoreyaVault(SORE, address(0));
    }
}

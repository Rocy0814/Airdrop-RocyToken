// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {MerkleAirdrop, IERC20} from "src/MerkleAirdrop.sol";
import {Script} from "forge-std/Script.sol";
import {RocyToken} from "src/RocyToken.sol";
import {console} from "forge-std/console.sol";

contract DeployMerkleAirdrop is Script {
    bytes32 public ROOT = 0xaa5d581231e596618465a56aa0f5870ba6e20785fe436d5bfb82b08662ccc7c4;

    uint256 public AMOUNT_TO_TRANSFER = 4 * 25 * 1e18;

    function deployMerkleAirdrop() public returns (MerkleAirdrop, RocyToken) {
        vm.startBroadcast();
        RocyToken token = new RocyToken();
        MerkleAirdrop airdrop = new MerkleAirdrop(IERC20(token), ROOT);
        token.mint(token.owner(), AMOUNT_TO_TRANSFER);
        IERC20(token).transfer(address(airdrop), AMOUNT_TO_TRANSFER);
        vm.stopBroadcast();
        return (airdrop, token);
    }

    function run() external returns (MerkleAirdrop, RocyToken) {
        return deployMerkleAirdrop();
    }
}

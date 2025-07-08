// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "forge-std/Script.sol";
import {TokenLauncher} from "../src/TokenLauncher.sol";
 
contract TokenLaunchScript is Script {
    function setUp() public {}

    function run() public {
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        address account = vm.addr(privateKey);

        console.log("Account: ", account);

        vm.startBroadcast();
        // deploy token
        TokenLauncher tokenLauncher = new TokenLauncher(0x7acE33D4B3Ea0833c4722998756caf319eB983ee);

        console.log("TokenLauncher deployed at: ", address(tokenLauncher));
        
        vm.stopBroadcast();
    }
}
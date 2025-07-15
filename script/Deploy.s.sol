// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {LpLockerv2} from "../src/LpLockerv2.sol";
import {TokenLauncher} from "../src/TokenLauncher.sol";
import {TokenLauncherDeployer} from "../src/TokenLauncherDeployer.sol";
import {TokenLauncherVault} from "../src/TokenLauncherVault.sol";
import "forge-std/Script.sol";

contract TokenLaunchScript is Script {
    function setUp() public {}

    function run() public {
        address _owner = vm.envAddress("OWNER_ADDRESS");
        uint256 privateKey = vm.envUint("PRIVATE_KEY");
        uint256 tenDaysInSec = 864_000;
        address account = vm.addr(privateKey);

        console.log("Account: ", account);

        vm.startBroadcast(privateKey);

        TokenLauncher tokenLauncherFactory = new TokenLauncher(_owner);
        console.log("TokenLauncher Factory deployed at: ", address(tokenLauncherFactory));

        LpLockerv2 lpLockV2 = new LpLockerv2(_owner, address(tokenLauncherFactory), _owner, _owner);
        console.log("lpLockV2 deployed at: ", address(lpLockV2));

        TokenLauncherVault tokenLauncherVault =
            new TokenLauncherVault(_owner, address(tokenLauncherFactory), tenDaysInSec);
        console.log("TokenLauncher Vault deployed at: ", address(tokenLauncherVault));

        vm.stopBroadcast();
    }
}

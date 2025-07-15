// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {TokenLauncherToken} from "./TokenLauncherToken.sol";
import {ITokenLauncher} from "./interfaces/ITokenLauncher.sol";

/// @notice TokenLauncher Token Launcher
library TokenLauncherDeployer {
    function deployToken(
        ITokenLauncher.TokenConfig memory tokenConfig,
        address admin,
        uint256 supply
    ) external returns (address tokenAddress) {
        TokenLauncherToken token = new TokenLauncherToken{
            salt: keccak256(abi.encode(admin, tokenConfig.salt))
        }(
            tokenConfig.name,
            tokenConfig.symbol,
            supply,
            admin,
            tokenConfig.image,
            tokenConfig.metadata,
            tokenConfig.context,
            tokenConfig.originatingChainId
        );
        tokenAddress = address(token);
    }
}

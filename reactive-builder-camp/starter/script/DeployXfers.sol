// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import { Script, console } from "forge-std/Script.sol";
import { Xfers } from "../src/Xfers.sol";

/// 部署 Xfers（监听 USDC Sepolia 的 Transfer）。签名者由 CLI 传入：
///   forge script script/DeployXfers.sol:DeployXfers --rpc-url $LASNA_RPC_URL --account <keystore名> --broadcast
contract DeployXfers is Script {
    function run() external {
        uint256 limit     = vm.envOr("LIMIT", uint256(10));
        uint256 threshold = vm.envOr("THRESHOLD", uint256(1)); // 只有 data 里解码出的数值 >= threshold 才回调
        uint256 fund      = vm.envOr("REACTIVE_FUND", uint256(0.5 ether)); // lREACT

        vm.startBroadcast(); // 签名者来自 --account / --keystore / --private-key
        Xfers x = new Xfers{ value: fund }(limit, threshold); // 带 value 预付 gas
        vm.stopBroadcast();
        console.log("XFERS_ADDR=", address(x));
    }
}

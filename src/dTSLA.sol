// SPDX-License-Identifier: MIT 
pragma solidity 0.8.25;

import {ConfirmedOwner} from "@chainlink/contracts/src/v0.8/shared/access/ConfirmedOwner.sol";

contract dTSLA is ConfirmedOwner{
    constructor() ConfirmedOwner(msg.sender){}
    // it sends a http request to:
    // 1. how mach tsla is bought
    // 2. if enough tsla is in the alpaca acc,
    // mint dtsla  
    // 2 transaction function(request and recive)
    function sendMintRequest(uint256 amount) external onlyOwner{}

    function _mintFulFillRequest() internal{}

    // @notice User sends a request to sell tsla for USDC
    // This will, have the chainlink function call our alpaca(bank)
    // and do the following:
    // 1. Sell tsla on the brokerage
    // 2. Buy USDC on the brokerage
    // 3. Send USDC to this contract for the user to withdraw
    function sendRedeemRequest() external{}

    function _redeemFulFillRequest() internal{}
}

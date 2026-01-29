// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

error InsufficientBalance(uint256 available, uint256 required);
error InsufficientAllowance(uint256 current, uint256 required);
error InvalidAddress();
error TransferFailed();
error ZeroAmount();

contract SawerBase is Ownable {
    using SafeERC20 for IERC20;

    uint256 public constant FEE_PERCENT = 10;

    // --- Events ---
    event DonationSuccess(
        uint256 amount,
        uint256 netAmount,
        address indexed tokenAddress, 
        address indexed streamer,
        address indexed donor
    );

    constructor() Ownable(msg.sender) {}


    function donate(address token, uint256 amount, address streamerAddr) external payable {
       
        if (streamerAddr == address(0)) revert InvalidAddress();
        
        uint256 feeAmount;
        uint256 netAmount;

        if (token == address(0)) {
         
            if (msg.value == 0) revert ZeroAmount();

            feeAmount = (msg.value * FEE_PERCENT) / 100;
            netAmount = msg.value - feeAmount;

            (bool f, ) = payable(owner()).call{value: feeAmount}("");
            (bool s, ) = payable(streamerAddr).call{value: netAmount}("");
            
            if (!f || !s) revert TransferFailed();

            emit DonationSuccess(msg.value, netAmount, address(0), streamerAddr, msg.sender);

        } else {
            if (amount == 0) revert ZeroAmount();

            uint256 currentAllowance = IERC20(token).allowance(msg.sender, address(this));
            uint256 currentBalance = IERC20(token).balanceOf(msg.sender);

            if (currentBalance < amount) {
                revert InsufficientBalance(currentBalance, amount);
            }
            if (currentAllowance < amount) {
                revert InsufficientAllowance(currentAllowance, amount);
            }

            feeAmount = (amount * FEE_PERCENT) / 100;
            netAmount = amount - feeAmount;

            IERC20(token).safeTransferFrom(msg.sender, owner(), feeAmount);
            IERC20(token).safeTransferFrom(msg.sender, streamerAddr, netAmount);

            emit DonationSuccess(amount, netAmount, token, streamerAddr, msg.sender);
        }
    }
}
// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

interface IToken {
    function balanceOf(address) external view returns (uint256);
    function transfer(address, uint256) external returns (bool);
}

/// @title SoreyaVault
/// @notice Holds the $SORE people deposit, by plain transfer. It has one function: the creator can burn everything in it.
/// Nobody can withdraw, change the creator, pause or upgrade it. $SORE has no burn function, so burning sends it to the
/// dead address, which no one holds the key to. Any other token sent here is stuck for good.
contract SoreyaVault {
    address public constant DEAD = 0x000000000000000000000000000000000000dEaD;
    IToken public immutable token;
    address public immutable creator;

    event Burned(uint256 amount);

    error NotCreator();
    error NothingToBurn();
    error BadAddress();
    error TransferFailed();

    constructor(address token_, address creator_) {
        if (token_.code.length == 0 || creator_ == address(0)) revert BadAddress();
        token = IToken(token_);
        creator = creator_;
    }

    function burn() external {
        if (msg.sender != creator) revert NotCreator();
        uint256 amount = token.balanceOf(address(this));
        if (amount == 0) revert NothingToBurn();
        if (!token.transfer(DEAD, amount)) revert TransferFailed();
        emit Burned(amount);
    }
}

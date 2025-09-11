// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {Pausable} from "@openzeppelin/contracts/utils/Pausable.sol";

error ThunderCatToken__ErrorTransfersArePaused();
error ThunderCatToken__MaxSupplyExceeded();

contract ThunderCatToken is Ownable, Pausable, ERC20 {
    using SafeERC20 for IERC20;

    mapping(address => bool) public whitelisted;

    /// @notice The maximum total supply of ThunderCat tokens.
    uint256 private maxSupply;

    event EthWithdrawalFromContract(address to, uint256 value);
    event Erc20TokenWithdrawalFromContract(
        address token,
        address to,
        uint256 value
    );
    event WhitelistUpdated(address indexed account, bool allowed);
    event ContractReceivedEth(address sender, uint256 value);

    constructor(
        address _initialOwner,
        string memory _name,
        string memory _symbol,
        uint256 supply
    ) ERC20(_name, _symbol) Ownable(_initialOwner) {
        whitelisted[_initialOwner] = true;
        _mint(_initialOwner, toTokenUnits(supply));
        maxSupply = toTokenUnits(1_000_000_000); // 1 billion tokens
    }

    /// @notice Pause all transfers
    function pause() external onlyOwner {
        _pause();
    }

    /// @notice Resume normal transfers
    function unpause() external onlyOwner {
        _unpause();
    }

    /// @notice Add/remove from whitelist
    function setWhitelist(address account, bool allowed) external onlyOwner {
        whitelisted[account] = allowed;
        emit WhitelistUpdated(account, allowed);
    }

    /// @notice Mints `amount` tokens to `to`.
    /// @param to The address to mint tokens to.
    /// @param amount The amount of tokens to mint (in token units, not including decimals).
    /// @dev Can only be called by the owner. Reverts if the total supply would exceed `maxSupply`.
    function mint(address to, uint256 amount) external onlyOwner {
        if (totalSupply() + amount > maxSupply) {
            revert ThunderCatToken__MaxSupplyExceeded();
        }
        _mint(to, amount);
    }

    /// @dev Override ERC20 hook
    function _update(
        address from,
        address to,
        uint256 value
    ) internal override {
        if (paused()) {
            if (
                from != address(0) &&
                to != address(0) &&
                !whitelisted[from] &&
                !whitelisted[to]
            ) {
                revert ThunderCatToken__ErrorTransfersArePaused();
            }
        }

        super._update(from, to, value);
    }

    function withdrawEth(address to, uint256 value) external onlyOwner {
        (bool ok, ) = payable(to).call{value: value}("");
        if (ok) emit EthWithdrawalFromContract(to, value);
    }

    function withdrawErc20Tokens(
        address token,
        address to,
        uint256 value
    ) external onlyOwner {
        IERC20(token).safeTransfer(to, value);
        emit Erc20TokenWithdrawalFromContract(token, to, toTokenUnits(value));
    }

    receive() external payable {
        emit ContractReceivedEth(msg.sender, msg.value);
    }

    function toTokenUnits(uint256 value) internal view returns (uint256) {
        return value * 10 ** decimals();
    }
}

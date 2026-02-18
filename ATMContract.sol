// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

/**
 * @title ATMContract
 * @dev Implements basic ATM features with owner-controlled pause functionality.
 */
contract ATMContract {
    address public owner;
    bool public paused;
    mapping(address => uint256) private balances;

    event Deposited(address indexed user, uint256 amount);
    event Withdrawn(address indexed user, uint256 amount);
    event PauseToggled(bool isPaused);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action");
        _;
    }

    modifier whenNotPaused() {
        require(!paused, "ATM is currently paused");
        _;
    }

    constructor() {
        owner = msg.sender;
        paused = false;
    }

    // Deposit funds into the ATM
    function deposit() public payable whenNotPaused {
        require(msg.value > 0, "Deposit amount must be greater than 0");
        balances[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    // Withdraw funds from the user's balance
    function withdraw(uint256 _amount) public whenNotPaused {
        require(balances[msg.sender] >= _amount, "Insufficient balance");
        
        balances[msg.sender] -= _amount;
        (bool success, ) = payable(msg.sender).call{value: _amount}("");
        require(success, "Transfer failed");
        
        emit Withdrawn(msg.sender, _amount);
    }

    // Check personal balance
    function checkBalance() public view returns (uint256) {
        return balances[msg.sender];
    }

    // Toggle ATM status (Owner only)
    function togglePause() public onlyOwner {
        paused = !paused;
        emit PauseToggled(paused);
    }

    // Check total ATM liquidity
    function getAtmLiquidity() public view returns (uint256) {
        return address(this).balance;
    }
}
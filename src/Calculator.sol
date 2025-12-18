// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

contract Calculator {

    // Variables
    uint256 public result;
    address public admin;

    // Events
    event Addition(uint256 firstNumber_, uint256 secondNumber_, uint256 result_);
    event Substration(uint256 firstNumber_, uint256 secondNumber_, uint256 result_);
    event Multiplier(uint256 firstNumber_, uint256 secondNumber_, uint256 result_);
    event Division(uint256 firstNumber_, uint256 secondNumber_, uint256 result_);

    // Modifiers
    modifier onlyAdmin() {
        require(msg.sender == admin, "Not allowed");
        _;
    }

    constructor(uint256 firstResult_, address admin_) {
        result = firstResult_;
        admin = admin_;
    }

    // Functions

    // 1. Addition
    function addition(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 result_) {
        result_ = firstNumber_ + secondNumber_;
        result = result_;

        emit Addition(firstNumber_, secondNumber_, result_);
    }

    // 2. Substration
    function susbtration(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 result_) {
        result_ = firstNumber_ - secondNumber_;
        result = result_;

        emit Substration(firstNumber_, secondNumber_, result_);        
    }

    // 3. Multiplier
    function multiplier(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 result_) {
        result_ = firstNumber_ * secondNumber_;
        result = result_;

        emit Multiplier(firstNumber_, secondNumber_, result_);        
    }

    // 4. Division
    function division(uint256 firstNumber_, uint256 secondNumber_) external onlyAdmin returns(uint256 result_) {
        result_ = firstNumber_ / secondNumber_;
        result = result_;

        emit Division(firstNumber_, secondNumber_, result_);        
    }    
}
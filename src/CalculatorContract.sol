// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

contract CalculatorContract {
    // Variables.
    address public adminAddress;
    uint public result;

    // Events.
    event additionEvent(uint number1_, uint number2_);
    event subtractionEvent(uint number1_, uint number2_);
    event multiplierEvent(uint number1_, uint number2_); 
    event divisionEvent(uint number1_, uint number2_); 

    // Modifiers.
    modifier onlyAdmin() {
        require(msg.sender == adminAddress, "Not allowed");
        _;
    }

    // Construct.
    constructor(address adminAddress_, uint result_) {
        result = result_;
        adminAddress = adminAddress_;
    }
    
    // Functions.
    
    // Externals.
    function add(uint number1_, uint number2_) external returns(uint) {
        result = number1_ + number2_;
        emit additionEvent(number1_, number2_);
        return result;
    }

    function substract(uint number1_, uint number2_) external returns(uint) {
        result = number1_ - number2_;
        emit subtractionEvent(number1_, number2_);
        return result;
    }

    function multiply(uint number1_, uint number2_) external returns(uint) {
        result = number1_ * number2_;
        emit multiplierEvent(number1_, number2_);
        return result;
    }

    function divide(uint number1_, uint number2_) external onlyAdmin returns(uint result_) {
        result = number1_ / number2_;
        result_ = result;
        emit divisionEvent(number1_, number2_);
    }
}

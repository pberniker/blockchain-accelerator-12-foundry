// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "forge-std/Test.sol";
import "../src/CalculatorContract.sol";

contract CalculatorContractTest is Test {
    CalculatorContract calculatorContract;

    address adminAddress = vm.addr(1);
    address randomUserAddress = vm.addr(2);
    uint result = 10;

    function setUp() public {
        calculatorContract = new CalculatorContract(adminAddress, result);
    }

    function testResult() public view {
        uint result_ = calculatorContract.result();
 
        assert(result_ == result);
    }

    function testAddition() public {
        uint number1_ = 3;
        uint number2_ = 2;

        calculatorContract.add(number1_, number2_);

        uint result_ = calculatorContract.result(); 

        assert(result_ == number1_ + number2_);
    }

    function testSubstraction() public {
        uint number1_ = 8;
        uint number2_ = 5;

        calculatorContract.substract(number1_, number2_);

        uint result_ = calculatorContract.result();

        assert(result_ == number1_ - number2_);
    }

    function testMultiplier() public {
        uint number1_ = 10;
        uint number2_ = 4;

        calculatorContract.multiply(number1_, number2_);

        uint result_ = calculatorContract.result(); 

        assert(result_ == number1_ * number2_);
    }

    function testNotAllowedDivision() public {
        uint number1_ = 6;
        uint number2_ = 2;

        vm.startPrank(randomUserAddress);

        vm.expectRevert("Not allowed");

        calculatorContract.divide(number1_, number2_);

        vm.stopPrank();
    }

    function testZeroDivision() public {
        uint number1_ = 3;
        uint number2_ = 0;

        vm.startPrank(adminAddress);

        vm.expectRevert("panic: division or modulo by zero (0x12)");

        calculatorContract.divide(number1_, number2_);

        vm.stopPrank();
    }

    function testSuccessfullyDivision() public {
        uint number1_ = 6;
        uint number2_ = 2;

        vm.startPrank(adminAddress);

        calculatorContract.divide(number1_, number2_);

        uint result_ = calculatorContract.result(); 

        assert(result_ == number1_ / number2_);

        vm.stopPrank();
    }

    function testFuzzingAddition(uint number1_, uint number2_) public {
        calculatorContract.add(number1_, number2_);

        uint result_ = calculatorContract.result(); 

        assert(result_ == number1_ + number2_);
    }    
}
